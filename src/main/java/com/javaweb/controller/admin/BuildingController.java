package com.javaweb.controller.admin;

import java.util.ArrayList;
import java.util.List;

import com.javaweb.enums.DistrictCode;
import com.javaweb.enums.TypeCode;
import com.javaweb.service.IUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.servlet.ModelAndView;

import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.model.response.BuildingSearchResponse;

import jakarta.servlet.http.HttpServletRequest;

@Controller(value="buildingControllerOfAdmin")
public class BuildingController {
    @Autowired
    private IUserService userService;

    @GetMapping(value = "/admin/building-list")
    public ModelAndView buildingList(@ModelAttribute BuildingSearchRequest buildingSearchRequest, HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("admin/building/list");

        mav.addObject("modelSearch", buildingSearchRequest);

        // Lấy dữ liệu từ repository xong
        
        // Ví dụ gán cứng 
        List<BuildingSearchResponse> responses = new ArrayList<>();

        BuildingSearchResponse building1 = new BuildingSearchResponse();
        building1.setId(3L);
        building1.setName("Royal City Tower");
        building1.setAddress("Đường Nguyễn Trãi, Phường Nhân Chính, Quận Thanh Xuân");
        building1.setNumberOfBasement(4L);
        building1.setManagerName("Anh Thành");
        building1.setManagerPhone("0565701208");
        building1.setFloorArea(100L);
        building1.setRentArea("100, 200, 500");
        building1.setRentPrice(15L);

        BuildingSearchResponse building2 = new BuildingSearchResponse();
        building2.setId(5L);
        building2.setName("Hồ Gươm Plaza");
        building2.setAddress("Đường Trần Phú, Phường Mộ Lao, Quận Hà Đông");
        building2.setNumberOfBasement(3L);
        building2.setManagerName("Anh Công");
        building2.setManagerPhone("0353063228");
        building2.setFloorArea(200L);
        building2.setRentArea("300, 400, 250");
        building2.setRentPrice(12L);

        responses.add(building1);
        responses.add(building2);

        mav.addObject("buildingList", responses);

        mav.addObject("listStaff", userService.getStaffs());

        mav.addObject("districts", DistrictCode.district());
        mav.addObject("types", TypeCode.type());

        return mav;
    }

    @GetMapping (value = "/admin/building-edit")
    public ModelAndView buildingEdit(@ModelAttribute BuildingDTO buildingDTO, HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("admin/building/edit");

        mav.addObject("buildingEdit", buildingDTO);
        mav.addObject("districts", DistrictCode.district());
        mav.addObject("types", TypeCode.type());

        return mav;
    }

    @GetMapping (value = "/admin/building-edit-{id}")
    public ModelAndView buildingEdit(@PathVariable("id") Long id, HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("admin/building/edit");

        // Xuống DB tìm building theo id
        BuildingDTO buildingDTO = new BuildingDTO();
        buildingDTO.setId(id);
        buildingDTO.setName("Mai Đình Thành");

        mav.addObject("buildingEdit", buildingDTO);
        mav.addObject("districts", DistrictCode.district());
        mav.addObject("types", TypeCode.type());

        return mav;
    }
}
