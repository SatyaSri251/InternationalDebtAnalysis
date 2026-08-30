package com.debtanalysis.model;

public class DebtRecord {

    private int debtId;
    private int countryId;
    private int debtTypeId;
    private int debtYear;
    private double amountUsd;
    private String currency;

    public DebtRecord() {
    }

    public DebtRecord(int debtId, int countryId, int debtTypeId,
                      int debtYear, double amountUsd, String currency) {
        this.debtId = debtId;
        this.countryId = countryId;
        this.debtTypeId = debtTypeId;
        this.debtYear = debtYear;
        this.amountUsd = amountUsd;
        this.currency = currency;
    }

    public int getDebtId() {
        return debtId;
    }

    public void setDebtId(int debtId) {
        this.debtId = debtId;
    }

    public int getCountryId() {
        return countryId;
    }

    public void setCountryId(int countryId) {
        this.countryId = countryId;
    }

    public int getDebtTypeId() {
        return debtTypeId;
    }

    public void setDebtTypeId(int debtTypeId) {
        this.debtTypeId = debtTypeId;
    }

    public int getDebtYear() {
        return debtYear;
    }

    public void setDebtYear(int debtYear) {
        this.debtYear = debtYear;
    }

    public double getAmountUsd() {
        return amountUsd;
    }

    public void setAmountUsd(double amountUsd) {
        this.amountUsd = amountUsd;
    }

    public String getCurrency() {
        return currency;
    }

    public void setCurrency(String currency) {
        this.currency = currency;
    }
}