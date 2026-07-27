package org.ecom.product.dto;

import java.util.UUID;

public record ProductImageDTO(
        UUID id,
        String url,
        Boolean isPrimary
) {
}
