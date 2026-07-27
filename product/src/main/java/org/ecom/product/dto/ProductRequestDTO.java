package org.ecom.product.dto;

import jakarta.validation.Valid;
import jakarta.validation.constraints.*;
import org.ecom.product.model.entity.Category;
import org.ecom.product.model.entity.ProductImages;

import java.math.BigDecimal;
import java.util.List;
import java.util.Map;
import java.util.UUID;

public record ProductRequestDTO(
        @NotBlank(message = "SKU is required")
        @Pattern(regexp = "^[A-Z0-9-]{4,15}$", message = "SKU must be 4 to 15 alphanumeric uppercase characters or hyphens")
        String sku,

        @NotBlank(message = "Name cannot be blank")
        @Size(max = 255, message = "Name cannot exceed 255 characters")
        String name,

        @Size(max = 1000, message = "Description cannot exceed 1000 characters")
        String description,

        @NotNull(message = "Price is required")
        @PositiveOrZero(message = "Price must be zero or greater")
        BigDecimal price,

        @NotNull(message = "Stock quantity is required")
        @PositiveOrZero(message = "Stock quantity must be zero or greater")
        Integer stockQuantity,

        @NotNull(message = "Category ID is required")
        UUID categoryId,

        @Valid // Cascades validation to each image in the list
        List<ProductImageDTO> images,

        Map<String, Object> attributes,

        Boolean isActive
)
{
    public ProductRequestDTO {
        if (isActive == null) {
            isActive = true;
        }
    }
}