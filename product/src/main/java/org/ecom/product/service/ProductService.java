package org.ecom.product.service;

import org.ecom.product.dto.ProductRequestDTO;
import org.ecom.product.dto.ProductResponseDTO;
import org.ecom.product.exception.ProductNotFoundException;
import org.ecom.product.mapper.ProductMapper;
import org.ecom.product.model.entity.Product;
import org.ecom.product.repository.ProductRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.UUID;

@Service
public class ProductService {
    private final ProductRepository productRepository;

    public ProductService(ProductRepository productRepository) {
        this.productRepository = productRepository;
    }

    public List<ProductResponseDTO> getProduct() {
       List<Product> products = productRepository.findAll();

       return products.stream()
               .map(ProductMapper::toDTO).toList();
    }

    public ProductResponseDTO createProduct(ProductRequestDTO productRequestDTO) {

       Product newProduct =  productRepository.save(
               ProductMapper.toEntity(productRequestDTO)
       );

       return ProductMapper.toDTO(newProduct);
    }

    public ProductResponseDTO updateProduct(UUID id, ProductRequestDTO productRequestDTO) {
        Product product = productRepository.findById(id).orElseThrow(
                () -> new ProductNotFoundException("Product not found with ID:" + id)
        );

        product.setName(productRequestDTO.getName());
        product.setDescription(productRequestDTO.getDescription());
        product.setPrice(productRequestDTO.getPrice());
        productRepository.save(product);
        return ProductMapper.toDTO(product);
    }

    public void deleteProduct(UUID id) {
        productRepository.deleteById(id);
    }
}
