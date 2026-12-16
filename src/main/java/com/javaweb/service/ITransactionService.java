package com.javaweb.service;

import com.javaweb.entity.TransactionEntity;

import java.util.List;

public interface ITransactionService {
    List<TransactionEntity> findByCodeAndCustomerId(String code, Long customerId);
}
