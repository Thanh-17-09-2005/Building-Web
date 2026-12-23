package com.javaweb.repository.custom.impl;

import com.javaweb.builder.CustomerSearchBuilder;
import com.javaweb.constant.SystemConstant;
import com.javaweb.entity.CustomerEntity;
import com.javaweb.repository.custom.CustomerRepositoryCustom;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.Query;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Repository;

import java.lang.reflect.Field;
import java.util.List;

@Repository
public class CustomerRepositoryImpl implements CustomerRepositoryCustom {
    @PersistenceContext
    private EntityManager entityManager;

    @Override
    public List<CustomerEntity> searchCustomers(CustomerSearchBuilder customerSearchBuilder) {
        StringBuilder sql = new StringBuilder(" SELECT c.* FROM customer AS c ");

        multitableJoin(customerSearchBuilder,sql);

        sql.append(SystemConstant.ONE_EQUAL_ONE);
        sql.append(existCustomer());

        simpleQuery(customerSearchBuilder,sql);

        sql.append(" \nGROUP BY c.id ");

        Query query = entityManager.createNativeQuery(sql.toString(), CustomerEntity.class);

        return query.getResultList();
    }

    @Override
    public int countTotalItems() {
        StringBuilder sql = new StringBuilder("SELECT * FROM customer WHERE is_active = 1");

        Query query = entityManager.createNativeQuery(sql.toString(), CustomerEntity.class);

        return query.getResultList().size();
    }

    @Override
    public Page<CustomerEntity> searchCustomers(CustomerSearchBuilder customerSearchBuilder, Pageable pageable) {
        StringBuilder sql = new StringBuilder("SELECT c.* FROM customer AS c ");

        multitableJoin(customerSearchBuilder,sql);

        sql.append(SystemConstant.ONE_EQUAL_ONE);
        sql.append(existCustomer());

        simpleQuery(customerSearchBuilder,sql);

        sql.append(" \nGROUP BY c.id ");

        Query query = entityManager.createNativeQuery(sql.toString(), CustomerEntity.class);

        List<CustomerEntity> results = query.setFirstResult((int) pageable.getOffset())
                                            .setMaxResults(pageable.getPageSize())
                                            .getResultList();

        StringBuilder countSql = new StringBuilder("SELECT COUNT(*) FROM (" + sql + ") AS filtered_customers");
        Number total = (Number) entityManager.createNativeQuery(countSql.toString()).getSingleResult();

        return new PageImpl<>(results, pageable, total.longValue());
    }

    private void multitableJoin(CustomerSearchBuilder builder, StringBuilder sql) {
        Long staffId = builder.getStaffId();

        if (staffId != null) {
            sql.append(" INNER JOIN assignmentcustomer AS ac ON c.id = ac.customerid ");
        }
    }

    private void simpleQuery(CustomerSearchBuilder builder, StringBuilder where) {
        try {
            Field[] fields = CustomerSearchBuilder.class.getDeclaredFields();

            for(Field item : fields){
                item.setAccessible(true);

                String fieldName = item.getName();
                Object value = item.get(builder);

                if (value != null) {
                    if (!fieldName.equals("staffId")) {
                        String text = value.toString().trim();

                        if (!text.isEmpty()) {
                            where.append(" AND c." + fieldName + " LIKE '%" + value + "%' ");
                        }
                    } else {
                        where.append(" AND ac." + fieldName + " = " + value + " ");
                    }
                }
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }

    private String existCustomer() {
        return " AND c.is_active = 1 ";
    }
}
