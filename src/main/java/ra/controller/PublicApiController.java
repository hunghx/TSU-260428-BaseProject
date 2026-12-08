package ra.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import ra.model.dto.response.ApiResponse;
import ra.model.dto.response.PageResponse;
import ra.model.dto.response.ProductPublicResponse;
import ra.service.ProductService;

@RestController
@RequestMapping("/api.myservice.com/v1")
public class PublicApiController {
    @Autowired
    private ProductService productService;
    @GetMapping("/products")
    public ResponseEntity<ApiResponse<PageResponse<ProductPublicResponse>>> getAvailableProducts(
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "5") int size,
            @RequestParam(required = false) String orderBy,
            @RequestParam(required = false) String orderDir

    ) {
        return ResponseEntity.ok(
                ApiResponse.<PageResponse<ProductPublicResponse>>success(
                        "Lấy danh sách sản phẩm thành công !!!",
                        productService.getProductAvailable(page, size, orderBy, orderDir)
                )
        );
    }
}
