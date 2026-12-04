package com.javaweb.service.impl;

import com.javaweb.builder.BuildingSearchBuilder;
import com.javaweb.converter.BuildingConverter;
import com.javaweb.converter.BuildingSearchBuilderConverter;
import com.javaweb.entity.BuildingEntity;
import com.javaweb.entity.UserEntity;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.model.response.BuildingSearchResponse;
import com.javaweb.model.response.ResponseDTO;
import com.javaweb.model.response.StaffResponseDTO;
import com.javaweb.repository.BuildingRepository;
import com.javaweb.repository.UserRepository;
import com.javaweb.service.IBuildingService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
public class BuildingService implements IBuildingService {

    @Autowired
    private BuildingRepository buildingRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private BuildingConverter buildingConverter;

    @Autowired
    private BuildingSearchBuilderConverter buildingSearchBuilderConverter;


    @Override
    public List<BuildingSearchResponse> searchBuilding(BuildingSearchRequest buildingSearchRequest) {
        BuildingSearchBuilder buildingSearchBuilder = buildingSearchBuilderConverter.toBuildingSearchBuilder(buildingSearchRequest);

        List<BuildingEntity> list = buildingRepository.searchBuildings(buildingSearchBuilder);

        List<BuildingSearchResponse> buildingSearchResponses = new ArrayList<>();

        for (BuildingEntity building : list) {
            BuildingSearchResponse buildingSearchResponse = buildingConverter.convertToBuildingSearchResponse(building);
            buildingSearchResponses.add(buildingSearchResponse);
        }

        return buildingSearchResponses;
    }

    @Override
    public ResponseDTO listStaffs(Long buildingId) {
        BuildingEntity building = buildingRepository.findById(buildingId)
                .orElseThrow(() -> new RuntimeException("Building not found"));

        List<UserEntity> staffAssignments = building.getUserEntities();

        List<UserEntity> staffs = userRepository.findByStatusAndRoles_Code(1, "STAFF");

        List<StaffResponseDTO> staffResponseDTOS = new ArrayList<>();

        for (UserEntity staff : staffs) {
            StaffResponseDTO staffResponseDTO = new StaffResponseDTO();

            staffResponseDTO.setStaffId(staff.getId());
            staffResponseDTO.setFullName(staff.getFullName());

            if (staffAssignments.contains(staff)) {
                staffResponseDTO.setChecked("checked");
            } else {
                staffResponseDTO.setChecked("");
            }

            staffResponseDTOS.add(staffResponseDTO);
        }

        ResponseDTO responseDTO = new ResponseDTO();

        responseDTO.setData(staffResponseDTOS);
        responseDTO.setMessage("Success");

        return responseDTO;
    }

    @Override
    public Page<BuildingSearchResponse> getBuildings(BuildingSearchRequest buildingSearchRequest, Pageable pageable) {
        BuildingSearchBuilder buildingSearchBuilder = buildingSearchBuilderConverter.toBuildingSearchBuilder(buildingSearchRequest);

        Page<BuildingEntity> buildingEntityPage = buildingRepository.getPageBuildings(buildingSearchBuilder, pageable);

        return buildingEntityPage.map(buildingConverter::convertToBuildingSearchResponse);
    }

    @Override
    public int countTotalItem() {
        return buildingRepository.countTotalItem();
    }
}
