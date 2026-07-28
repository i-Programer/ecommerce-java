package org.ecom.product.mapper;

import org.ecom.product.dto.CategoryResponseDTO;
import org.ecom.product.model.entity.Category;
import org.springframework.stereotype.Component;

@Component
public class CategoryMapper {
    public CategoryResponseDTO toDTO(Category category) {
        return new CategoryResponseDTO(category.getId(),category.getName());
    }

//    public Category toEntity(CategoryResponseDTO categoryResponseDTO) {
//        Category category = new Category();
//        category.setName(categoryResponseDTO.name());
//        return category;
//    }
}
