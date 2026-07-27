package org.ecom.product.service;

import jakarta.transaction.Transactional;
import org.ecom.product.dto.ProductRequestDTO;
import org.ecom.product.dto.ProductResponseDTO;
import org.ecom.product.exception.CategoryNotFoundException;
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
    private final ProductMapper productMapper;

    public ProductService(ProductRepository productRepository, CategoryRepository categoryRepository, ProductMapper productMapper) {
        this.productRepository = productRepository;
        this.categoryRepository = categoryRepository;
        this.productMapper = productMapper;
    }

    public List<ProductResponseDTO> getProduct() {
       List<Product> products = productRepository.findAll();

       return products.stream()
               .map(productMapper::toDTO).toList();
    }

    @Transactional
    public ProductResponseDTO createProduct(ProductRequestDTO productRequestDTO) {
        Category category = categoryRepository.findById(productRequestDTO.categoryId())
                .orElseThrow(() -> new CategoryNotFoundException("Category not found with ID: " + productRequestDTO.categoryId()));

        Product product = productMapper.toEntity(productRequestDTO, category);

        Product savedProduct = productRepository.save(product);

       return productMapper.toDTO(savedProduct);
    }

    @Transactional
    public ProductResponseDTO updateProduct(UUID id, ProductRequestDTO productRequestDTO) {
        Product existingProduct = productRepository.findById(id)
                .orElseThrow(() -> new ProductNotFoundException("Product not found with ID: " + id));

        Category category = null;
        if (productRequestDTO.categoryId() != null) {
            category = categoryRepository.findById(productRequestDTO.categoryId())
                    .orElseThrow(() -> new CategoryNotFoundException("Category not found with ID: " + productRequestDTO.categoryId()));
        }

        productMapper.updateEntityFromDTO(existingProduct, productRequestDTO, category);

        return productMapper.toDTO(existingProduct);
    }

    public void deleteProduct(UUID id) {
        productRepository.deleteById(id);
    }

    public ProductResponseDTO getProductById(UUID id) {
        Product productById = productRepository.findById(id)
                .orElseThrow(() -> new ProductNotFoundException("Product not found with ID: " + id));

        return productMapper.toDTO(productById);
    }
}
