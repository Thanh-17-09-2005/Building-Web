package com.javaweb.service.impl;

import com.javaweb.builder.BuildingSearchBuilder;
import com.javaweb.converter.BuildingConverter;
import com.javaweb.converter.BuildingSearchBuilderConverter;
import com.javaweb.entity.BuildingEntity;
import com.javaweb.entity.UserEntity;
import com.javaweb.enums.TypeCode;
import com.javaweb.model.dto.AssignmentBuildingDTO;
import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.model.response.BuildingSearchResponse;
import com.javaweb.model.response.ResponseDTO;
import com.javaweb.model.response.StaffResponseDTO;
import com.javaweb.model.response.TypeCodeResponseDTO;
import com.javaweb.repository.BuildingRepository;
import com.javaweb.repository.UserRepository;
import com.javaweb.service.IBuildingService;
import com.javaweb.utils.UploadFileUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.io.File;
import java.util.Base64;
import java.util.*;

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
    @Autowired
    private UploadFileUtils uploadFileUtils;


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
    public BuildingDTO findBuildingById(Long id) {
        BuildingEntity buildingEntity = buildingRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Building not found"));

        return buildingConverter.convertToDTO(buildingEntity);
    }

    @Override
    public ResponseDTO listTypeCode(Long buildingId) {
        BuildingEntity buildingEntity = buildingRepository.findById(buildingId)
                .orElseThrow(() -> new RuntimeException("Building not found"));

        List<String> currentTypeCode = Arrays.stream(buildingEntity.getTypeCode().split(",")).toList();

        Map<String, String> typeCodeList = TypeCode.type();

        List<TypeCodeResponseDTO> list = new ArrayList<>();

        for (Map.Entry<String, String> it : typeCodeList.entrySet()) {
            TypeCodeResponseDTO typeCodeResponseDTO = new TypeCodeResponseDTO();

            if (currentTypeCode.contains(it.getKey())) {
                typeCodeResponseDTO.setChecked("checked");
            } else {
                typeCodeResponseDTO.setChecked("");
            }

            typeCodeResponseDTO.setTypeCode(it.getKey());
            typeCodeResponseDTO.setTypeName(it.getValue());

            list.add(typeCodeResponseDTO);
        }

        ResponseDTO responseDTO = new ResponseDTO();

        responseDTO.setData(list);
        responseDTO.setMessage("Success");

        return responseDTO;
    }

    @Override
    @Transactional
    public void addOrUpdateBuilding(BuildingDTO buildingDTO) {
        Long buildingId = buildingDTO.getId();

        BuildingEntity buildingEntity = null;

        if (buildingId != null) {
            buildingEntity = buildingRepository.findById(buildingId)
                    .orElseThrow(() -> new RuntimeException("Building not found"));

            buildingEntity.setImage(buildingEntity.getImage());
        }

        buildingEntity = buildingConverter.convertToEntity(buildingDTO, buildingEntity, buildingId);

        saveThumbnail(buildingDTO, buildingEntity);

        buildingRepository.save(buildingEntity);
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

    @Override
    @Transactional
    public void deleteBuilding(List<Long> ids) {
        buildingRepository.deleteByIdIn(ids);
    }

    @Override
    public void updateAssignmentBuilding(AssignmentBuildingDTO assignmentBuildingDTO) {
        BuildingEntity buildingEntity = buildingRepository.findById(assignmentBuildingDTO.getBuildingId())
                .orElseThrow(() -> new RuntimeException("Building not found"));

        List<UserEntity> userEntities = userRepository.findByIdIn(assignmentBuildingDTO.getStaffs());

        buildingEntity.setUserEntities(userEntities);

        buildingRepository.save(buildingEntity);
    }

    private void saveThumbnail(BuildingDTO buildingDTO, BuildingEntity buildingEntity) {
        String path = "/building/" + buildingDTO.getImageName();

        if (buildingDTO.getImageBase64() != null) {
            if (buildingEntity.getImage() != null) {
                if (!path.equals(buildingEntity.getImage())) {
                    File file = new File("D://BE Java Springboot/Projects/sping-boot-web" + buildingEntity.getImage());

                    if (file.exists() && !file.delete()) {
                        throw new RuntimeException("Cannot delete old image");
                    }
                }
            }

            byte[] bytes = Base64.getDecoder().decode(buildingDTO.getImageBase64());
            uploadFileUtils.writeOrUpdate(path, bytes);
            buildingEntity.setImage(path);
        }
    }
}
