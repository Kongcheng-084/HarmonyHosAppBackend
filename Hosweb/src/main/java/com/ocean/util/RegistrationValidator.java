package com.ocean.util;

import com.ocean.dto.UserRegisterRequest;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;
import java.util.regex.Pattern;

public final class RegistrationValidator {
    private static final Pattern NAME_PATTERN = Pattern.compile("^[\\u4e00-\\u9fa5A-Za-z]{2,10}$");
    private static final Pattern PHONE_PATTERN = Pattern.compile("^1[3-9]\\d{9}$");
    private static final Pattern EMAIL_PATTERN = Pattern.compile("^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$");
    private static final Pattern PASSWORD_PATTERN = Pattern.compile("^[\\x21-\\x7E]{8,20}$");
    private static final Pattern ID_CARD_PATTERN = Pattern.compile("^\\d{17}[0-9X]$");
    private static final int[] ID_CARD_WEIGHTS = {7, 9, 10, 5, 8, 4, 2, 1, 6, 3, 7, 9, 10, 5, 8, 4, 2};
    private static final char[] ID_CARD_CHECK_CODES = {'1', '0', 'X', '9', '8', '7', '6', '5', '4', '3', '2'};

    private RegistrationValidator() {
    }

    public static String validate(UserRegisterRequest request) {
        if (request == null) {
            return "\u6ce8\u518c\u4fe1\u606f\u4e0d\u80fd\u4e3a\u7a7a";
        }
        if (!hasText(request.getName()) || !NAME_PATTERN.matcher(request.getName().trim()).matches()) {
            return "\u59d3\u540d\u9700\u4e3a2-10\u4f4d\u4e2d\u6587\u6216\u82f1\u6587\u5b57\u6bcd";
        }
        if (request.getGender() == null || (request.getGender() != 1 && request.getGender() != 2)) {
            return "\u6027\u522b\u53ea\u80fd\u4e3a1(\u7537)\u62162(\u5973)";
        }
        if (!isValidIdCard(request.getIdCard())) {
            return "\u8eab\u4efd\u8bc1\u53f7\u683c\u5f0f\u4e0d\u6b63\u786e";
        }
        if (!isValidPhone(request.getPhone())) {
            return "\u624b\u673a\u53f7\u9700\u4e3a\u4e2d\u56fd\u5927\u964611\u4f4d\u53f7\u7801";
        }
        if (hasText(request.getEmail()) && !EMAIL_PATTERN.matcher(request.getEmail().trim()).matches()) {
            return "\u90ae\u7bb1\u683c\u5f0f\u4e0d\u6b63\u786e";
        }
        return validatePassword(request.getPassword(), request.getConfirmPassword());
    }

    public static boolean isValidPhone(String phone) {
        return hasText(phone) && PHONE_PATTERN.matcher(phone.trim()).matches();
    }

    public static String validatePassword(String password, String confirmPassword) {
        if (!hasText(password)) {
            return "\u5bc6\u7801\u4e0d\u80fd\u4e3a\u7a7a";
        }
        if (!PASSWORD_PATTERN.matcher(password).matches()) {
            return "\u5bc6\u7801\u9700\u4e3a8-20\u4f4d\u53ef\u89c1\u5b57\u7b26\uff0c\u4e14\u4e0d\u80fd\u5305\u542b\u7a7a\u683c";
        }
        int categories = 0;
        categories += contains(password, "[A-Z]") ? 1 : 0;
        categories += contains(password, "[a-z]") ? 1 : 0;
        categories += contains(password, "\\d") ? 1 : 0;
        categories += contains(password, "[^A-Za-z0-9]") ? 1 : 0;
        if (categories < 3) {
            return "\u5bc6\u7801\u9700\u81f3\u5c11\u5305\u542b\u5927\u5199\u5b57\u6bcd\u3001\u5c0f\u5199\u5b57\u6bcd\u3001\u6570\u5b57\u3001\u7279\u6b8a\u5b57\u7b26\u4e2d\u76843\u7c7b";
        }
        if (!password.equals(confirmPassword)) {
            return "\u4e24\u6b21\u8f93\u5165\u7684\u5bc6\u7801\u4e0d\u4e00\u81f4";
        }
        return null;
    }

    private static boolean isValidIdCard(String idCard) {
        if (!hasText(idCard)) {
            return false;
        }
        String normalized = idCard.trim().toUpperCase();
        if (!ID_CARD_PATTERN.matcher(normalized).matches()) {
            return false;
        }
        try {
            LocalDate.parse(normalized.substring(6, 14), DateTimeFormatter.BASIC_ISO_DATE);
        } catch (DateTimeParseException e) {
            return false;
        }
        int sum = 0;
        for (int i = 0; i < ID_CARD_WEIGHTS.length; i++) {
            sum += (normalized.charAt(i) - '0') * ID_CARD_WEIGHTS[i];
        }
        return ID_CARD_CHECK_CODES[sum % 11] == normalized.charAt(17);
    }

    private static boolean contains(String text, String regex) {
        return Pattern.compile(regex).matcher(text).find();
    }

    private static boolean hasText(String text) {
        return text != null && !text.trim().isEmpty();
    }
}
