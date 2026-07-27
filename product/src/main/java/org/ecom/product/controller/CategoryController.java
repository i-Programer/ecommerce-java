package org.ecom.product.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.groups.Default;
import org.ecom.product.dto.CategoryRequestDTO;
import org.ecom.product.dto.CategoryResponseDTO;
import org.ecom.product.service.CategoryService;
import org.ecom.product.service.ProductService;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

@Controller
@RequestMapping("/categories")
@Tag(name = "Category", description = "API for managing Category")
public class CategoryController {
    private final CategoryService categoryService;

    public CategoryController(CategoryService categoryService)
    {
        this.categoryService = categoryService;
    }

    @GetMapping
    @Operation(summary = "Get Patients")
    public ResponseEntity<List<CategoryResponseDTO>> getAllCategories() {
        List<CategoryResponseDTO> categories = categoryService.getCategory();

        return ResponseEntity.ok(categories);
    }

    @GetMapping("/{id}")
    @Operation(summary = "Create a new Patient")
    public ResponseEntity<CategoryResponseDTO> getCategoryById(@PathVariable UUID id) {
        CategoryResponseDTO category = categoryService.getCategoryById(id);

        return ResponseEntity.ok(category);
    }

//    @PostMapping
//    public  ResponseEntity<CategoryResponseDTO> createCategory(@Validated({Default.class}) @RequestBody CategoryRequestDTO categoryRequestDTO) {
//        CategoryResponseDTO categoryResponseDTO = categoryService.createCategory(categoryRequestDTO);
//
//        return ResponseEntity.ok().body(categoryResponseDTO);
//    }
//
//    @PutMapping("/{id}")
//    public ResponseEntity<CategoryResponseDTO> updateCategory(@PathVariable UUID id, @Validated({Default.class}) @RequestBody CategoryRequestDTO categoryRequestDTO) {
//        CategoryResponseDTO categoryResponseDTO = categoryService.updateCategory(id, categoryRequestDTO);
//
//        return ResponseEntity.ok().body(categoryResponseDTO);
//    }
//
//    @DeleteMapping("/{id}")
//    public ResponseEntity<Void> deleteProduct(@PathVariable UUID id) {
//        categoryService.deleteCategory(id);
//        return ResponseEntity.noContent().build();
//    }
}
