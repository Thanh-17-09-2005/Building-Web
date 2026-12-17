package com.javaweb.config;

import com.javaweb.entity.BuildingEntity;
import com.javaweb.entity.CustomerEntity;
import com.javaweb.entity.TransactionEntity;
import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.dto.CustomerDTO;
import com.javaweb.model.dto.TransactionDTO;
import org.modelmapper.ModelMapper;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;

@Configuration
@ComponentScan(basePackages = "com.javaweb")
public class ModelMapperConfig {
    @Bean
    public ModelMapper modelMapper() {
        ModelMapper modelMapper = new ModelMapper();

        modelMapper.typeMap(BuildingDTO.class, BuildingEntity.class)
                .addMappings(mapper -> {
                    mapper.skip(BuildingEntity::setCreatedDate);
                    mapper.skip(BuildingEntity::setCreatedBy);
                    mapper.skip(BuildingEntity::setModifiedDate);
                    mapper.skip(BuildingEntity::setModifiedBy);
                });

        modelMapper.typeMap(CustomerDTO.class, CustomerEntity.class)
                .addMappings(mapper -> {
                    mapper.skip(CustomerEntity::setCreatedDate);
                    mapper.skip(CustomerEntity::setCreatedBy);
                    mapper.skip(CustomerEntity::setModifiedDate);
                    mapper.skip(CustomerEntity::setModifiedBy);
                });

        modelMapper.typeMap(TransactionDTO.class, TransactionEntity.class)
                .addMappings(mapper -> {
                    mapper.skip(TransactionEntity::setCreatedDate);
                    mapper.skip(TransactionEntity::setCreatedBy);
                    mapper.skip(TransactionEntity::setModifiedDate);
                    mapper.skip(TransactionEntity::setModifiedBy);
                });

        return modelMapper;
    }
}
