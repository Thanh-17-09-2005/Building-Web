package com.javaweb.service;

import com.javaweb.model.dto.AssignmentBuildingDTO;
import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.model.response.BuildingSearchResponse;
import com.javaweb.model.response.ResponseDTO;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import java.util.List;

public interface IBuildingService {
    List<BuildingSearchResponse> searchBuilding(BuildingSearchRequest buildingSearchRequest);
    ResponseDTO listStaffs(Long buildingId);
    BuildingDTO findBuildingById(Long id);
    ResponseDTO listTypeCode(Long buildingId);
    void addOrUpdateBuilding(BuildingDTO buildingDTO);
    Page<BuildingSearchResponse> getBuildings(BuildingSearchRequest buildingSearchRequest, Pageable pageable);
    int countTotalItem();
    void deleteBuilding(List<Long> ids);
    void updateAssignmentBuilding(AssignmentBuildingDTO assignmentBuildingDTO);
}
