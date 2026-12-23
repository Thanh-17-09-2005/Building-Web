package com.javaweb.service.impl;

import com.javaweb.builder.CustomerSearchBuilder;
import com.javaweb.converter.CustomerConverter;
import com.javaweb.converter.CustomerSearchBuilderConverter;
import com.javaweb.entity.CustomerEntity;
import com.javaweb.entity.UserEntity;
import com.javaweb.model.dto.AssignmentCustomerDTO;
import com.javaweb.model.dto.CustomerDTO;
import com.javaweb.model.request.CustomerSearchRequest;
import com.javaweb.model.response.CustomerSearchResponse;
import com.javaweb.model.response.ResponseDTO;
import com.javaweb.model.response.StaffResponseDTO;
import com.javaweb.repository.CustomerRepository;
import com.javaweb.repository.UserRepository;
import com.javaweb.service.ICustomerService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.List;

@Service
public class CustomerService implements ICustomerService {

    @Autowired
    private CustomerRepository customerRepository;

    @Autowired
    private CustomerConverter customerConverter;

    @Autowired
    private CustomerSearchBuilderConverter customerSearchBuilderConverter;

    @Autowired
    private UserRepository userRepository;

    @Override
    public List<CustomerSearchResponse> searchCustomers(CustomerSearchRequest customerSearchRequest) {
        CustomerSearchBuilder customerSearchBuilder = customerSearchBuilderConverter.toCustomerSearchBuilder(customerSearchRequest);

        List<CustomerEntity> customerEntities = customerRepository.searchCustomers(customerSearchBuilder);

        List<CustomerSearchResponse> customerSearchResponseList = new ArrayList<>();
        for (CustomerEntity customerEntity : customerEntities) {
            CustomerSearchResponse customerSearchResponse = customerConverter.convertToCustomerSearchResponse(customerEntity);
            customerSearchResponseList.add(customerSearchResponse);
        }

        return customerSearchResponseList;
    }

    @Override
    public int countTotalItems() {
        return customerRepository.countTotalItems();
    }

    @Override
    public Page<CustomerSearchResponse> searchCustomers(CustomerSearchRequest customerSearchRequest, Pageable pageable) {
        CustomerSearchBuilder customerSearchBuilder = customerSearchBuilderConverter.toCustomerSearchBuilder(customerSearchRequest);

        Page<CustomerEntity> customerEntities = customerRepository.searchCustomers(customerSearchBuilder, pageable);

        return customerEntities.map(customerConverter::convertToCustomerSearchResponse);
    }

    @Override
    public CustomerDTO findById(Long id) {
        CustomerEntity customerEntity = customerRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Customer not found"));

        return customerConverter.convertToDTO(customerEntity);
    }

    @Override
    @Transactional
    public void addOrUpdateCustomer(CustomerDTO customerDTO) {
        Long customerId = customerDTO.getId();

        CustomerEntity customerEntity = null;

        if (customerId != null) {
            customerEntity = customerRepository.findById(customerId)
                    .orElseThrow(() -> new RuntimeException("Customer not found"));
        }

        customerEntity = customerConverter.convertToEntity(customerDTO, customerEntity, customerId);

        customerEntity.setActive(true);

        customerRepository.save(customerEntity);
    }

    @Override
    @Transactional
    public void deleteCustomer(List<Long> ids) {
        for (Long item : ids) {
            CustomerEntity customerEntity = customerRepository.findById(item)
                    .orElseThrow(() -> new RuntimeException("Customer not found"));

            customerEntity.setActive(false);
            customerRepository.save(customerEntity);
        }
    }


    @Override
    public ResponseDTO listStaff(Long customerId) {
        List<UserEntity> userEntities = userRepository.findByStatusAndRoles_Code(1, "STAFF");
        CustomerEntity customerEntity = customerRepository.findById(customerId)
                .orElseThrow(() -> new RuntimeException("Customer not found"));

        List<UserEntity> staffAssignCustomer  = customerEntity.getUserEntityList();

        List<StaffResponseDTO> list = new ArrayList<>();

        for (UserEntity userEntity : userEntities) {
            StaffResponseDTO staffResponseDTO = new StaffResponseDTO();

            if (staffAssignCustomer.contains(userEntity)) {
                staffResponseDTO.setChecked("checked");
            } else {
                staffResponseDTO.setChecked("");
            }

            staffResponseDTO.setFullName(userEntity.getFullName());
            staffResponseDTO.setStaffId(userEntity.getId());

            list.add(staffResponseDTO);
        }

        ResponseDTO responseDTO = new ResponseDTO();

        responseDTO.setData(list);
        responseDTO.setMessage("Success");

        return responseDTO;
    }

    @Override
    public void updateAssignmentCustomer(AssignmentCustomerDTO assignmentCustomerDTO) {
        CustomerEntity customerEntity = customerRepository.findById(assignmentCustomerDTO.getCustomerId())
                .orElseThrow(() -> new RuntimeException("Customer not found"));

        List<UserEntity> userEntities = userRepository.findByIdIn(assignmentCustomerDTO.getStaffId());

        customerEntity.setUserEntityList(userEntities);

        customerRepository.save(customerEntity);
    }


}
