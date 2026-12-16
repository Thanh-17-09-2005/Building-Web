package com.javaweb.converter;

import com.javaweb.enums.DistrictCode;
import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.entity.BuildingEntity;
import com.javaweb.entity.RentAreaEntity;
import com.javaweb.model.response.BuildingSearchResponse;
import org.modelmapper.ModelMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Component
public class BuildingConverter {

    @Autowired
    private ModelMapper modelMapper;


    public BuildingDTO convertToDTO(BuildingEntity buildingEntity) {
        BuildingDTO buildingDTO = modelMapper.map(buildingEntity, BuildingDTO.class);

        List<RentAreaEntity> rentAreaEntityList = buildingEntity.getRentAreaEntities();

        if (rentAreaEntityList != null && !rentAreaEntityList.isEmpty()) {
            buildingDTO.setRentArea(
                    rentAreaEntityList.stream().map(it -> it.getValue().toString()).collect(Collectors.joining(","))
            );
        }

        return buildingDTO;
    }

    public BuildingEntity convertToEntity(BuildingDTO buildingDTO, BuildingEntity buildingEntity, Long id) {
        if (id != null) {
            modelMapper.map(buildingDTO, buildingEntity);
        } else {
            buildingEntity = modelMapper.map(buildingDTO, BuildingEntity.class);
        }

        List<String> typeCodes = buildingDTO.getTypeCode();

        if (typeCodes != null && !typeCodes.isEmpty()) {
            buildingEntity.setTypeCode(String.join(",", typeCodes));
        }

        String rentArea = buildingDTO.getRentArea();

        List<RentAreaEntity> rentAreaEntities = new ArrayList<>();

        if (rentArea != null && !rentArea.isBlank()) {
            BuildingEntity finalBuildingEntity = buildingEntity;

            rentAreaEntities = Arrays.stream(rentArea.split(","))
                    .map(String::trim)
                    .filter(value -> !value.isEmpty())
                    .map(value -> {
                        RentAreaEntity rentAreaEntity = new RentAreaEntity();

                        rentAreaEntity.setValue(Integer.parseInt(value));
                        rentAreaEntity.setBuildingEntity(finalBuildingEntity);

                        return rentAreaEntity;
                    })
                    .collect(Collectors.toList());
        }

        buildingEntity.getRentAreaEntities().clear();
        buildingEntity.getRentAreaEntities().addAll(rentAreaEntities);

        return buildingEntity;
    }

    public BuildingSearchResponse convertToBuildingSearchResponse(BuildingEntity buildingEntity){
        BuildingSearchResponse buildingSearchResponse = modelMapper.map(buildingEntity, BuildingSearchResponse.class);

        Map<String, String> districtList = DistrictCode.getDistrict();

        String districtName = "";

        for (Map.Entry<String, String> it : districtList.entrySet()){
            if (it.getKey().equals(buildingEntity.getDistrict())) {
                districtName = it.getValue();
            }
        }

        List<RentAreaEntity> rentAreaEntityList = buildingEntity.getRentAreaEntities();
//        String address = buildingEntity.getStreet()+","+buildingEntity.getWard()+","+districtName;
        String address = String.join(",", buildingEntity.getStreet(), buildingEntity.getWard(), districtName);

        buildingSearchResponse.setAddress(address);

        buildingSearchResponse.setRentArea(
                rentAreaEntityList.stream()
                        .map(it -> it.getValue().toString())
                        .collect(Collectors.joining(","))
        );

        return buildingSearchResponse;
    }
}