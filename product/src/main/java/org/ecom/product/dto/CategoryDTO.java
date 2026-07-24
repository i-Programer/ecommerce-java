package org.ecom.product.dto;

import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

public record CategoryDTO(
        UUID id,
        String name,
        String parentName
)
{}
