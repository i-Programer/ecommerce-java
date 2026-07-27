package org.ecom.product.dto;

import org.ecom.product.model.entity.Category;
import org.ecom.product.model.entity.ProductImages;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;
import java.util.UUID;

public record ProductResponseDTO(
    UUID id,
    String name,
    String description,
    BigDecimal price,
    Integer stockQuantity,
    List<ProductImageDTO> images,
    Map<String, Object> attributes,
    String sku,
    Boolean isActive,
    CategoryDTO category,
    LocalDateTime createdAt,
    LocalDateTime updatedAt
)
{}
