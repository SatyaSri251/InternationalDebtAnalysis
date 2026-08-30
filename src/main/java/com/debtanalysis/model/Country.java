package com.debtanalysis.model;

public class Country {

    private int countryId;
    private String countryName;
    private String countryCode;
    private String region;
    private String incomeGroup;

    public Country() {
    }

    public Country(int countryId, String countryName, String countryCode,
                   String region, String incomeGroup) {
        this.countryId = countryId;
        this.countryName = countryName;
        this.countryCode = countryCode;
        this.region = region;
        this.incomeGroup = incomeGroup;
    }

    public int getCountryId() {
        return countryId;
    }

    public void setCountryId(int countryId) {
        this.countryId = countryId;
    }

    public String getCountryName() {
        return countryName;
    }

    public void setCountryName(String countryName) {
        this.countryName = countryName;
    }

    public String getCountryCode() {
        return countryCode;
    }

    public void setCountryCode(String countryCode) {
        this.countryCode = countryCode;
    }

    public String getRegion() {
        return region;
    }

    public void setRegion(String region) {
        this.region = region;
    }

    public String getIncomeGroup() {
        return incomeGroup;
    }

    public void setIncomeGroup(String incomeGroup) {
        this.incomeGroup = incomeGroup;
    }
}