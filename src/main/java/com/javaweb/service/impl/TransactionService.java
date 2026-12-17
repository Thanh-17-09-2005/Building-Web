package com.javaweb.service.impl;

import com.javaweb.converter.TransactionConverter;
import com.javaweb.entity.CustomerEntity;
import com.javaweb.entity.TransactionEntity;
import com.javaweb.model.dto.TransactionDTO;
import com.javaweb.model.response.ResponseDTO;
import com.javaweb.model.response.ResponseDetailDTO;
import com.javaweb.repository.CustomerRepository;
import com.javaweb.repository.TransactionRepository;
import com.javaweb.service.ITransactionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class TransactionService implements ITransactionService {

    @Autowired
    private TransactionRepository transactionRepository;

    @Autowired
    private CustomerRepository customerRepository;

    @Autowired
    private TransactionConverter transactionConverter;


    @Override
    public List<TransactionEntity> findByCodeAndCustomerId(String code, Long customerId) {
        return transactionRepository.findByCodeAndCustomerEntity_Id(code, customerId);
    }

    @Override
    public void addOrUpdateTransaction(TransactionDTO transactionDTO) {
        Long transactionId = transactionDTO.getId();

        TransactionEntity transactionEntity = null;

        if (transactionId != null) {
            transactionEntity = transactionRepository.findById(transactionId)
                    .orElseThrow(() -> new RuntimeException("Transaction not found"));
        }

        transactionEntity = transactionConverter.convertToTransactionEntity(transactionDTO, transactionEntity, transactionId);

        CustomerEntity customerEntity = customerRepository.findById(transactionDTO.getCustomerId())
                .orElseThrow(() -> new RuntimeException("Customer not found"));

        transactionEntity.setCustomerEntity(customerEntity);

        transactionRepository.save(transactionEntity);
    }

    @Override
    public ResponseDTO loadTransactionDetail(Long id) {
        TransactionEntity transactionEntity = transactionRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Transaction not found"));

        ResponseDetailDTO responseDetailDTO = new ResponseDetailDTO();
        responseDetailDTO.setNote(transactionEntity.getNote());

        ResponseDTO responseDTO = new ResponseDTO();
        responseDTO.setData(responseDetailDTO);

        return responseDTO;
    }
}
