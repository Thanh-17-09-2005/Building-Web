package com.javaweb.converter;

import com.javaweb.builder.CustomerSearchBuilder;
import com.javaweb.model.request.CustomerSearchRequest;
import org.springframework.stereotype.Component;

@Component
public class CustomerSearchBuilderConverter {
    public CustomerSearchBuilder toCustomerSearchBuilder(CustomerSearchRequest customerSearchRequest){
        return new CustomerSearchBuilder.CustomerBuilder()
                .setCustomerName(customerSearchRequest.getCustomerName())
                .setEmail(customerSearchRequest.getEmail())
                .setPhone(customerSearchRequest.getPhone())
                .setStaffId(customerSearchRequest.getStaffId())
                .build();
    }
}
