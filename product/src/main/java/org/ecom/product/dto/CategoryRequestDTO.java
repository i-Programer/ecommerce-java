package org.ecom.product.dto;

import jakarta.validation.constraints.NotBlank;

import java.util.UUID;

public record CategoryRequestDTO (
    @NotBlank(message = "Category name cannot be blank")
    String name,

    UUID parentId
)
{}
