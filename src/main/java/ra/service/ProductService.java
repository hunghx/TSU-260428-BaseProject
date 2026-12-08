package ra.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import ra.model.dto.response.PageResponse;
import ra.model.dto.response.ProductPublicResponse;
import ra.repository.IProductRepository;

import java.util.List;

@Service
public class ProductService {
    @Autowired
    private IProductRepository  productRepository;
    // Api pulic lấy danh sách sản phẩm
    public PageResponse<ProductPublicResponse> getProductAvailable(int page, int size, String orderBy, String orderDir) {
        Pageable pageable = PageRequest.of(page, size);
        Page<ProductPublicResponse> productPage = productRepository.findAvailableProducts(pageable)
                .map(ProductPublicResponse::fromEntity);

        return PageResponse.<ProductPublicResponse>builder()
                .items(productPage.getContent())
                .page(productPage.getNumber())
                .size(productPage.getSize())
                .totalElements(productPage.getTotalElements())
                .totalPages(productPage.getTotalPages())
                .last(productPage.isLast())
                .build();
    }
}
