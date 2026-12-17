package com.javaweb.service;

import com.javaweb.model.dto.AssignmentCustomerDTO;
import com.javaweb.model.dto.CustomerDTO;
import com.javaweb.model.request.CustomerSearchRequest;
import com.javaweb.model.response.CustomerSearchResponse;
import com.javaweb.model.response.ResponseDTO;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import java.util.List;

public interface ICustomerService {
    List<CustomerSearchResponse> searchCustomers(CustomerSearchRequest customerSearchRequest);
    int countTotalItems();
    Page<CustomerSearchResponse> searchCustomers(CustomerSearchRequest customerSearchRequest, Pageable pageable);
    CustomerDTO findById(Long id);
    void addOrUpdateCustomer(CustomerDTO customerDTO);
    void deleteCustomer(List<Long> ids);
    ResponseDTO listStaff(Long customerId);
    void updateAssignmentCustomer(AssignmentCustomerDTO assignmentCustomerDTO);
}
