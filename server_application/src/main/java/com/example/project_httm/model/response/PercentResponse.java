package com.example.project_httm.model.response;

public class PercentResponse {

    private String aspectCode;
    private float positive;
    private float netrual;
    private float negative;

    public PercentResponse(String aspectCode, float positive, float netrual, float negative) {
        this.aspectCode = aspectCode;
        this.positive = positive;
        this.netrual = netrual;
        this.negative = negative;
    }

    public String getAspectCode() {
        return aspectCode;
    }

    public void setAspectCode(String aspectCode) {
        this.aspectCode = aspectCode;
    }

    public float getPositive() {
        return positive;
    }

    public void setPositive(float positive) {
        this.positive = positive;
    }

    public float getNetrual() {
        return netrual;
    }

    public void setNetrual(float netrual) {
        this.netrual = netrual;
    }

    public float getNegative() {
        return negative;
    }

    public void setNegative(float negative) {
        this.negative = negative;
    }
}
