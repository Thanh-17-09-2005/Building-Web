package com.javaweb.converter;

import com.javaweb.entity.CustomerEntity;
import com.javaweb.model.dto.CustomerDTO;
import com.javaweb.model.response.CustomerSearchResponse;
import org.modelmapper.ModelMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

@Component
public class CustomerConverter {

    @Autowired
    private ModelMapper modelMapper;

    public CustomerDTO convertToDTO(CustomerEntity customerEntity){
        return modelMapper.map(customerEntity, CustomerDTO.class);
    }

    public CustomerEntity convertToEntity(CustomerDTO customerDTO, CustomerEntity customerEntity, Long id){
        if (id != null) {
            modelMapper.map(customerDTO, customerEntity);
        } else {
            customerEntity = modelMapper.map(customerDTO, CustomerEntity.class);
        }

        return customerEntity;
    }

    public CustomerSearchResponse convertToCustomerSearchResponse(CustomerEntity customerEntity){
        return modelMapper.map(customerEntity, CustomerSearchResponse.class);
    }
}
