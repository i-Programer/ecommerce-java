package org.ecom.product.service;

import org.ecom.product.dto.ProductRequestDTO;
import org.ecom.product.dto.ProductResponseDTO;
import org.ecom.product.exception.ProductNotFoundException;
import org.ecom.product.mapper.ProductMapper;
import org.ecom.product.model.entity.Category;
import org.ecom.product.model.entity.Product;
import org.ecom.product.repository.CategoryRepository;
import org.ecom.product.repository.ProductRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.UUID;

@Service
public class ProductService {
    private final ProductRepository productRepository;
    private final CategoryRepository categoryRepository;

    public ProductService(ProductRepository productRepository, CategoryRepository categoryRepository) {
        this.productRepository = productRepository;
        this.categoryRepository = categoryRepository;
    }

    public List<ProductResponseDTO> getProduct() {
       List<Product> products = productRepository.findAll();

       return products.stream()
               .map(ProductMapper::toDTO).toList();
    }

    public ProductResponseDTO createProduct(ProductRequestDTO productRequestDTO) {
        Category category = categoryRepository.findById(productRequestDTO.getCategoryId())
                .orElseThrow(() -> new RuntimeException("Category not found with ID: " + productRequestDTO.getCategoryId()));

        // Create product entity
        Product product = new Product();
        product.setName(productRequestDTO.getName());
        product.setDescription(productRequestDTO.getDescription());
        product.setPrice(productRequestDTO.getPrice());
        product.setSku(productRequestDTO.getSku());
        product.setActive(productRequestDTO.getIs_active());
        product.setCategory(category);  // ← Set the category

        // Save
        Product savedProduct = productRepository.save(product);

       return ProductMapper.toDTO(savedProduct);
    }

    public ProductResponseDTO updateProduct(UUID id, ProductRequestDTO productRequestDTO) {
        Product existingProduct = productRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Product not found with ID: " + id));

        existingProduct.setName(productRequestDTO.getName());
        existingProduct.setDescription(productRequestDTO.getDescription());
        existingProduct.setPrice(productRequestDTO.getPrice());
        existingProduct.setSku(productRequestDTO.getSku());
        existingProduct.setActive(productRequestDTO.getIs_active());

        if (productRequestDTO.getCategoryId() != null) {
            Category category = categoryRepository.findById(productRequestDTO.getCategoryId())
                    .orElseThrow(() -> new RuntimeException("Category not found with ID: " + productRequestDTO.getCategoryId()));
        }
        Product updatedProduct = productRepository.save(existingProduct);

        return ProductMapper.toDTO(updatedProduct);
    }

    public void deleteProduct(UUID id) {
        productRepository.deleteById(id);
    }
}
