package com.javaweb.controller.admin;

import com.javaweb.enums.StatusCode;
import com.javaweb.enums.TransactionType;
import com.javaweb.model.dto.CustomerDTO;
import com.javaweb.model.request.CustomerSearchRequest;
import com.javaweb.model.response.CustomerSearchResponse;
import com.javaweb.security.utils.SecurityUtils;
import com.javaweb.service.ICustomerService;
import com.javaweb.service.ITransactionService;
import com.javaweb.service.IUserService;
import com.javaweb.utils.DisplayTagUtils;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.servlet.ModelAndView;

@Controller(value = "customerManagementController")
public class CustomerController {

    @Autowired
    private IUserService iUserService;

    @Autowired
    private ICustomerService iCustomerService;

    @Autowired
    private ITransactionService iTransactionService;

    @GetMapping(value = "/admin/customer-list")
    public ModelAndView customerList(@ModelAttribute("customerSearch") CustomerSearchRequest customerSearchRequest, HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("admin/customer/list");

        mav.addObject("staffs", iUserService.getStaffs());
        mav.addObject("customers", iCustomerService.searchCustomers(customerSearchRequest));

        customerSearchRequest.setMaxPageItems(3);
        DisplayTagUtils.of(request, customerSearchRequest);

        if (SecurityUtils.getAuthorities().contains("ROLE_STAFF")) {
            Long customerId = SecurityUtils.getPrincipal().getId();
            customerSearchRequest.setStaffId(customerId);
        }

        Page<CustomerSearchResponse> customerSearchResponsePage = iCustomerService.searchCustomers(customerSearchRequest, PageRequest.of(customerSearchRequest.getPage() - 1, customerSearchRequest.getMaxPageItems()));

        customerSearchRequest.setTotalItems((int) customerSearchResponsePage.getTotalElements());
        customerSearchRequest.setListResult(customerSearchResponsePage.getContent());

        return mav;
    }

    @GetMapping(value = "/admin/customer-edit")
    public ModelAndView customerEdit(@ModelAttribute("customerEdit") CustomerDTO customerDTO, HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("admin/customer/edit");

        mav.addObject("statusCode", StatusCode.getStatusCode());

        return mav;
    }

    @GetMapping(value = "/admin/customer-edit-{id}")
    public ModelAndView customerEdit(@PathVariable("id") Long id, HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("admin/customer/edit");

        CustomerDTO customerDTO = iCustomerService.findById(id);

        mav.addObject("customerEdit", customerDTO);
        mav.addObject("statusCode", StatusCode.getStatusCode());
        mav.addObject("transactionType", TransactionType.getTransactionType());
        mav.addObject("CSKHList", iTransactionService.findByCodeAndCustomerId("CSKH", id));
        mav.addObject("DDXList", iTransactionService.findByCodeAndCustomerId("DDX", id));

        return mav;
    }
}
