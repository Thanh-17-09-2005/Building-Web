package com.javaweb.controller.admin;

import com.javaweb.constant.SystemConstant;
import com.javaweb.enums.DistrictCode;
import com.javaweb.enums.TypeCode;
import com.javaweb.security.utils.SecurityUtils;
import com.javaweb.service.IBuildingService;
import com.javaweb.service.IUserService;
import com.javaweb.utils.MessageUtils;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.servlet.ModelAndView;

import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.model.response.BuildingSearchResponse;
import com.javaweb.utils.DisplayTagUtils;

import jakarta.servlet.http.HttpServletRequest;

import java.util.Map;

@Controller(value="buildingControllerOfAdmin")
public class BuildingController {
    @Autowired
    private IUserService iUserService;

    @Autowired
    private IBuildingService iBuildingService;

    @Autowired
    private MessageUtils messageUtils;

    @GetMapping(value = "/admin/building-list")
    public ModelAndView buildingList(@ModelAttribute("buildingSearch") BuildingSearchRequest buildingSearchRequest, HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("admin/building/list");

        mav.addObject("staffs", iUserService.getStaffs());
        mav.addObject("districts", DistrictCode.getDistrict());
        mav.addObject("typeCodes", TypeCode.type());

        if (SecurityUtils.getAuthorities().contains("ROLE_STAFF")) {
            Long staffId = SecurityUtils.getPrincipal().getId();
            buildingSearchRequest.setStaffId(staffId);
        }

        DisplayTagUtils.of(request, buildingSearchRequest);

        Page<BuildingSearchResponse> buildingSearchResponsePage = iBuildingService.getBuildings(buildingSearchRequest, PageRequest.of(buildingSearchRequest.getPage() - 1, buildingSearchRequest.getMaxPageItems()));

        buildingSearchRequest.setTotalItems((int) buildingSearchResponsePage.getTotalElements());
        buildingSearchRequest.setListResult(buildingSearchResponsePage.getContent());

        initMessageResponse(mav, request);

        return mav;
    }

    @GetMapping (value = "/admin/building-edit")
    public ModelAndView buildingEdit(@ModelAttribute BuildingDTO buildingDTO, HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("admin/building/edit");

        mav.addObject("buildingEdit", buildingDTO);
        mav.addObject("districts", DistrictCode.getDistrict());
        mav.addObject("typeCodes", TypeCode.type());

        return mav;
    }

    @GetMapping (value = "/admin/building-edit-{id}")
    public ModelAndView buildingEdit(@PathVariable("id") Long id, HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("admin/building/edit");

        BuildingDTO buildingDTO = iBuildingService.findBuildingById(id);

        mav.addObject("buildingEdit", buildingDTO);
        mav.addObject("districts", DistrictCode.getDistrict());
        mav.addObject("typeCodes", TypeCode.type());

        return mav;
    }

    private void initMessageResponse(ModelAndView mav, HttpServletRequest request) {
        String message = request.getParameter("message");

        if (message != null && StringUtils.isNotEmpty(message)) {
            Map<String, String> messageMap = messageUtils.getMessage(message);

            mav.addObject(SystemConstant.ALERT, messageMap.get(SystemConstant.ALERT));
            mav.addObject(SystemConstant.MESSAGE_RESPONSE, messageMap.get(SystemConstant.MESSAGE_RESPONSE));
        }
    }
}
