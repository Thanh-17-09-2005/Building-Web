package com.javaweb.enums;

import java.util.Map;
import java.util.TreeMap;

public enum TransactionType {
    CSKH("Chăm sóc khách hàng"),
    DDX("Dẫn đi xem");

    private final String transactionName;

    TransactionType(String transactionName) {
        this.transactionName = transactionName;
    }

    public String getTransactionName() {
        return this.transactionName;
    }

    public static Map<String, String> getTransactionType() {
        Map<String, String> map = new TreeMap<>();

        for (TransactionType transactionType : TransactionType.values()) {
            map.put(transactionType.toString(), transactionType.getTransactionName());
        }

        return map;
    }
}
