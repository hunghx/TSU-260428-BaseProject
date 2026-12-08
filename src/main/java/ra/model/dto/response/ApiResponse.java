package ra.model.dto.response;


import com.fasterxml.jackson.annotation.JsonInclude;
import lombok.*;

import java.time.Instant;
import java.util.Map;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@JsonInclude(JsonInclude.Include.NON_NULL)
public class ApiResponse<T> {

    private int status;
    private boolean success;
    private String message;
    private T data;
    private Map<String, String> errors;

    @Builder.Default
    private Instant timestamp = Instant.now();

    // --- Phản hồi thành công có dữ liệu ---
    public static <T> ApiResponse<T> success(T data) {
        return ApiResponse.<T>builder()
                .status(200)
                .success(true)
                .message("Thành công")
                .data(data)
                .build();
    }

    public static <T> ApiResponse<T> success(String message, T data) {
        return ApiResponse.<T>builder()
                .status(200)
                .success(true)
                .message(message)
                .data(data)
                .build();
    }

    public static <T> ApiResponse<T> created(String message, T data) {
        return ApiResponse.<T>builder()
                .status(201)
                .success(true)
                .message(message)
                .data(data)
                .build();
    }

    // --- Phản hồi thành công không có dữ liệu ---
    public static <T> ApiResponse<T> message(String message) {
        return ApiResponse.<T>builder()
                .status(200)
                .success(true)
                .message(message)
                .build();
    }

    // --- Phản hồi lỗi ---
    public static <T> ApiResponse<T> error(int status, String message) {
        return ApiResponse.<T>builder()
                .status(status)
                .success(false)
                .message(message)
                .build();
    }

    public static <T> ApiResponse<T> error(int status, String message, Map<String, String> errors) {
        return ApiResponse.<T>builder()
                .status(status)
                .success(false)
                .message(message)
                .errors(errors)
                .build();
    }
}