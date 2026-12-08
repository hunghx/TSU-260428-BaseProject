package ra.model.dto.response;
import lombok.*;
import ra.model.entity.Product;

import java.math.BigDecimal;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ProductPublicResponse {

    private Long productId;
    private String sku;
    private String productName;
    private String description;
    private BigDecimal unitPrice;
    private Integer stockQuantity;
    private Boolean inStock;
    private String image;
    private Long categoryId;
    private String categoryName;

    public static ProductPublicResponse fromEntity(Product product) {
        int stock = product.getStockQuantity() != null ? product.getStockQuantity() : 0;
        return ProductPublicResponse.builder()
                .productId(product.getProductId())
                .sku(product.getSku())
                .productName(product.getProductName())
                .description(product.getDescription())
                .unitPrice(product.getUnitPrice())
                .stockQuantity(stock)
                .inStock(stock > 0)
                .image(product.getImage())
                .categoryId(product.getCategory() != null ? product.getCategory().getCategoryId() : null)
                .categoryName(product.getCategory() != null ? product.getCategory().getCategoryName() : null)
                .build();
    }
}