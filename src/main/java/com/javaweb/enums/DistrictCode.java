package com.javaweb.enums;

import java.util.Map;
import java.util.TreeMap;

public enum DistrictCode {
    QUAN_1 ("Quận 1"),
    QUAN_2 ("Quận 2"),
    QUAN_3 ("Quận 3"),
    QUAN_4 ("Quận 4"),
    QUAN_5 ("Quận 5"),
    QUAN_6 ("Quận 6"),
    QUAN_7 ("Quận 7"),
    QUAN_8 ("Quận 8");

    /*
    QUAN_HOAN_KIEM ("Quận Hoàn Kiếm"),
    QUAN_DONG_DA ("Quận Đống Đa"),
    QUAN_HAI_BA_TRUNG ("Quận Hai Bà Trưng"),
    QUAN_CAU_GIAY ("Quận Cầu Giấy"),
    QUAN_THANH_XUAN ("Quận Thanh Xuân"),
    QUAN_HA_DONG ("Quận Hà Đông");
     */

    private final String districtName;

    DistrictCode(String districtName) {
        this.districtName = districtName;
    }

    public String getDistrictName() {
        return districtName;
    }

    public static Map<String, String> getDistrict(){
        Map<String, String> districts = new TreeMap<>();

        for(DistrictCode district : DistrictCode.values()) {
            districts.put(district.toString(), district.districtName);
        }

        return districts;
    }
}
