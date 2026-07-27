package org.ecom.product.mapper;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.ecom.product.dto.CategoryDTO;
import org.ecom.product.dto.ProductImageDTO;
import org.ecom.product.dto.ProductRequestDTO;
import org.ecom.product.dto.ProductResponseDTO;
import org.ecom.product.model.entity.Category;
import org.ecom.product.model.entity.Product;
import org.ecom.product.model.entity.ProductImages;
import org.ecom.common.util.JsonUtils;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

@Component
public class ProductMapper {
    private final ObjectMapper objectMapper;

    public ProductMapper(ObjectMapper objectMapper) {
        this.objectMapper = objectMapper;
    }

    public ProductResponseDTO toDTO(Product product) {
        if (product == null) {
            return null;
        }

        return new ProductResponseDTO(
                product.getId(),
                product.getName(),
                product.getDescription(),
                product.getPrice(),
                product.getStockQuantity(),
                product.getImages() != null ? toProductImagesDTO(product.getImages()) : null,
                JsonUtils.toMap(objectMapper, product.getAttributes()),
                product.getSku(),
                product.getActive(),
                product.getCategory() != null ? toCategoryDTO(product.getCategory()) : null,
                product.getCreatedAt(),
                product.getUpdatedAt()

        );
    }

    public CategoryDTO toCategoryDTO(Category category) {
      if (category == null) {
          return null;
      }

      String parentName = (category.getParent() != null ? category.getParent().getName() : "");

      return new CategoryDTO(
              category.getId(),
              category.getName(),
              parentName
      );
    }

    public ProductImageDTO toProductImageDTO(ProductImages productImage) {
        if (productImage == null) {
            return null;
        }

        return  new ProductImageDTO(
                productImage.getId(),
                productImage.getImageUrl(),
                productImage.getPrimary()
        );
    }

    public List<ProductImageDTO> toProductImagesDTO(List<ProductImages> productImages) {
        if (productImages == null) {
            return null;
        }

        return productImages.stream().map(this::toProductImageDTO).collect(Collectors.toList());
    }

    public Product toEntity(ProductRequestDTO productRequestDTO, Category category) {
        Product product = new Product();
        product.setName(productRequestDTO.name());
        product.setDescription(productRequestDTO.description());
        product.setPrice(productRequestDTO.price());
        product.setSku(productRequestDTO.sku());
        product.setActive(productRequestDTO.isActive());
        product.setCategory(category);

        return product;
    }

    public void updateEntityFromDTO( Product entity, ProductRequestDTO productRequestDTO, Category category) {
        entity.setName(productRequestDTO.name());
        entity.setDescription(productRequestDTO.description());
        entity.setPrice(productRequestDTO.price());
        entity.setSku(productRequestDTO.sku());
        entity.setActive(productRequestDTO.isActive());

        if ( category != null ) {
            entity.setCategory(category);
        }
    }
}
