package com.javaweb.enums;

import java.util.Map;
import java.util.HashMap;

public enum TypeCode {
    TANG_TRET ("Tầng Trệt"),
    NGUYEN_CAN ("Nguyên Căn"),
    NOI_THAT ("Nội Thất");

    private final String name;

    TypeCode(String name) {
        this.name = name;
    }

    public String getCode() {
        return name;
    }

    public static Map<String,String> type(){
        Map<String,String> types = new HashMap<>();

        for(TypeCode type : TypeCode.values()) {
            types.put(type.toString(), type.name);
        }

        return types;
    }
}
