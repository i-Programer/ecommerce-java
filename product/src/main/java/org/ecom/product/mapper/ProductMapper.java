package org.ecom.product.mapper;

import org.ecom.product.dto.CategoryDTO;
import org.ecom.product.dto.ProductRequestDTO;
import org.ecom.product.dto.ProductResponseDTO;
import org.ecom.product.model.entity.Category;
import org.ecom.product.model.entity.Product;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

@Component
public class ProductMapper {
    public static ProductResponseDTO toDTO(Product product) {
        return new ProductResponseDTO(
                product.getId(),
                product.getName(),
                product.getDescription(),
                product.getPrice(),
                product.getSku(),
                product.getActive(),
                product.getCategory() != null ? toCategoryDTO(product.getCategory()) : null

        );
    }

    public static CategoryDTO toCategoryDTO(Category category) {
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

    public static Product toEntity(ProductRequestDTO productRequestDTO, Category category) {
        Product product = new Product();
        product.setName(productRequestDTO.name());
        product.setDescription(productRequestDTO.description());
        product.setPrice(productRequestDTO.price());
        product.setSku(productRequestDTO.sku());
        product.setActive(productRequestDTO.isActive());
        product.setCategory(category);

        return product;
    }

    public static void updateEntityFromDTO( Product entity, ProductRequestDTO productRequestDTO, Category category) {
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
