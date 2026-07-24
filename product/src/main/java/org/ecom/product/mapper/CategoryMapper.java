package org.ecom.product.mapper;

import org.ecom.product.dto.CategoryResponseDTO;
import org.ecom.product.model.entity.Category;

public class CategoryMapper {
    public static CategoryResponseDTO toDTO(Category category) {
        return new CategoryResponseDTO(category.getName(), category.getId());
    }

    public static Category toEntity(CategoryResponseDTO categoryResponseDTO) {
        Category category = new Category();
        category.setName(categoryResponseDTO.name());
        return category;
    }
}
