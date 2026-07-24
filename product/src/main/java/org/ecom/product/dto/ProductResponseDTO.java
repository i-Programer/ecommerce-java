package org.ecom.product.dto;

import org.ecom.product.model.entity.Category;

import java.math.BigDecimal;
import java.util.UUID;

public record ProductResponseDTO(
    UUID id,
    String name,
    String description,
    BigDecimal price,
    String sku,
    Boolean isActive,
    CategoryDTO category
)
{}
