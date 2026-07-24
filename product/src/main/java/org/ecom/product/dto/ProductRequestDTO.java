package org.ecom.product.dto;

import jakarta.validation.constraints.*;
import org.ecom.product.model.entity.Category;
import java.math.BigDecimal;
import java.util.UUID;

public record ProductRequestDTO(
    @NotBlank(message = "Name cannot be blank")
    @Size(max = 255, message = "Name cannot exceed 255 character")
    String name,

    @Size(max = 1000, message = "Description cannot exceed 1000 characters")
    String description,
    @PositiveOrZero(message = "Price must be zero or greater")
    BigDecimal price,

    @NotNull(message = "Category is required")
    UUID categoryId,

    @Pattern(regexp = "^[A-Z0-9-]{4,15}$", message = "SKU must be 4-12 alphanumeric characters")
    String sku,

    Boolean isActive
)
{
    public ProductRequestDTO {
        if (isActive == null) {
            isActive = true;
        }
    }
}