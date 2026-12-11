package com.javaweb.repository.custom.impl;

import com.javaweb.builder.BuildingSearchBuilder;
import com.javaweb.constant.SystemConstant;
import com.javaweb.entity.BuildingEntity;
import com.javaweb.repository.custom.BuildingRepositoryCustom;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.Query;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Repository;

import java.lang.reflect.Field;
import java.util.List;
import java.util.stream.Collectors;

@Repository
public class BuildingRepositoryImpl implements BuildingRepositoryCustom {
    @PersistenceContext
    private EntityManager entityManager;

    @Override
    public List<BuildingEntity> searchBuildings(BuildingSearchBuilder buildingSearchBuilder) {
        StringBuilder sql = new StringBuilder("SELECT b.* FROM building AS b");

        multitableJoin(buildingSearchBuilder,sql);

        sql.append(SystemConstant.ONE_EQUAL_ONE);

        simpleQuery(buildingSearchBuilder,sql);
        specialQuery(buildingSearchBuilder,sql);

        sql.append(" GROUP BY b.id; ");

        Query query = entityManager.createNativeQuery(sql.toString(), BuildingEntity.class);

        return query.getResultList();
    }

    @Override
    public int countTotalItem() {
        StringBuilder sql = new StringBuilder(" SELECT b.* FROM building AS b ");

        Query query = entityManager.createNativeQuery(sql.toString(), BuildingEntity.class);

        return query.getResultList().size();
    }

    @Override
    public Page<BuildingEntity> getPageBuildings(BuildingSearchBuilder builder, Pageable pageable) {
        StringBuilder sql = new StringBuilder("SELECT b.* FROM building AS b");

        multitableJoin(builder,sql);

        sql.append(SystemConstant.ONE_EQUAL_ONE);

        simpleQuery(builder,sql);
        specialQuery(builder,sql);

        sql.append(" GROUP BY b.id");

        Query query = entityManager.createNativeQuery(sql.toString(), BuildingEntity.class);

        List<BuildingEntity> list = query.setFirstResult((int) pageable.getOffset())
                                        .setMaxResults(pageable.getPageSize())
                                        .getResultList();

        StringBuilder countSql = new StringBuilder("SELECT COUNT(*) FROM (" + sql + ") AS filtered_buildings");
        Number total = (Number) entityManager.createNativeQuery(countSql.toString()).getSingleResult();

        return new PageImpl<>(list, pageable, total.longValue());
    }

    public void multitableJoin(BuildingSearchBuilder builder, StringBuilder sql){
        Long staffId = builder.getStaffId();

        if (staffId != null){
            sql.append(" INNER JOIN assignmentbuilding AS ab ON b.id = ab.buildingid ");
        }
    }

    public void simpleQuery(BuildingSearchBuilder builder, StringBuilder where) {
        try {
            Field[] fields = BuildingSearchBuilder.class.getDeclaredFields();

            for (Field item : fields) {
                item.setAccessible(true);
                String fieldName = item.getName();

                if (!fieldName.equals("staffId")
                        && !fieldName.startsWith("rentArea")
                        && !fieldName.startsWith("rentPrice")
                        && !fieldName.equals("typeCode")) {
                    Object value = item.get(builder);

                    if (value != null) {
                        if (item.getType().getName().equals("java.lang.Integer")
                                || item.getType().getName().equals("java.lang.Long")
                                || item.getType().getName().equals("java.lang.Float")) {
                            where.append(" AND b." + fieldName + " = " + value + " ");
                        } else if (item.getType().getName().equals("java.lang.String")) {
                            String text = value.toString().trim();

                            if (!text.isEmpty()) {
                                where.append(" AND b." + fieldName + " LIKE '%" + text + "%' ");
                            }
                        }
                    }
                }
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }

    public void specialQuery(BuildingSearchBuilder builder,StringBuilder where){
        Long rentAreaFrom = builder.getRentAreaFrom();
        Long rentAreaTo = builder.getRentAreaTo();
        Long rentPriceFrom = builder.getRentPriceFrom();
        Long rentPriceTo = builder.getRentPriceTo();
        Long staffId = builder.getStaffId();

        List<String> typeCode = builder.getTypeCode();

        if (rentPriceFrom != null) {
            where.append(" AND b.rentprice >= " + rentPriceFrom + " ");
        }

        if (rentPriceTo != null) {
            where.append(" AND b.rentprice <= " + rentPriceTo + " ");
        }

        if (rentAreaFrom != null || rentAreaTo != null) {
            where.append(" AND EXISTS (SELECT * FROM rentarea AS r WHERE b.id = r.buildingid ");

            if (rentAreaFrom != null) {
                where.append(" AND r.value >= " + rentAreaFrom + " ");
            }

            if (rentAreaTo != null) {
                where.append(" AND r.value <= " + rentAreaTo + " ");
            }

            where.append(" ) ");
        }

        if (staffId != null){
            where.append(" AND ab.staffid = " + staffId + " ");
        }

        if (typeCode != null && !typeCode.isEmpty()) {
            where.append(" AND ");

            String query = typeCode.stream()
                    .map(it -> " FIND_IN_SET('" + it + "', b.type) > 0 ")
                    .collect(Collectors.joining(" OR "));

            where.append(" ( ");
            where.append(query);
            where.append(") ");
        }
    }
}
