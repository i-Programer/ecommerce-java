package org.ecom.product.dto;

import java.util.UUID;

public record CategoryResponseDTO (
    String name,
    UUID parentId
)
{}
