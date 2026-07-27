package org.ecom.product.service;

import org.ecom.product.dto.CategoryRequestDTO;
import org.ecom.product.dto.CategoryResponseDTO;
import org.ecom.product.exception.CategoryNotFoundException;
import org.ecom.product.mapper.CategoryMapper;
import org.ecom.product.model.entity.Category;
import org.ecom.product.repository.CategoryRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.UUID;

@Service
public class CategoryService {
    private final CategoryRepository categoryRepository;
    private final CategoryMapper categoryMapper;

    public CategoryService(CategoryRepository categoryRepository, CategoryMapper categoryMapper) {
        this.categoryRepository = categoryRepository;
        this.categoryMapper = categoryMapper;
    }

    public List<CategoryResponseDTO> getCategory() {
       List<Category> categories = categoryRepository.findAll();

       return categories.stream()
               .map(categoryMapper::toDTO).toList();
    }

    public CategoryResponseDTO getCategoryById(UUID id) {
        Category categories = categoryRepository.findById(id)
                .orElseThrow(() -> new CategoryNotFoundException("Category not found with ID: " + id));

        return categoryMapper.toDTO(categories);
    }

//    public CategoryResponseDTO createCategory(CategoryRequestDTO categoryRequestDTO) {
//
//    }
//
//    public CategoryResponseDTO updateCategory(UUID id, CategoryRequestDTO categoryRequestDTO) {
//    }
//
//    public void deleteCategory(UUID id) {
//    }

}
