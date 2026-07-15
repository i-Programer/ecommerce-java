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
       ProductResponseDTO productResponseDTO = new ProductResponseDTO();
       productResponseDTO.setId(product.getId());
       productResponseDTO.setName(product.getName());
       productResponseDTO.setDescription(product.getDescription());
       productResponseDTO.setPrice(product.getPrice());
       productResponseDTO.setSku(product.getSku());
       productResponseDTO.setIs_active(product.getActive());

       if (product.getCategory() != null) {
           productResponseDTO.setCategory(toCategoryDTO(product.getCategory()));
       }
       return productResponseDTO;
   }

    public static CategoryDTO toCategoryDTO(Category category) {
        CategoryDTO categoryDTO = new CategoryDTO();
        categoryDTO.setId(category.getId());
        categoryDTO.setName(category.getName());

        // Check if subCategories is initialized
        if (category.getSubCategories() != null) {
            // If not empty, map them
            if (!category.getSubCategories().isEmpty()) {
                List<CategoryDTO> subCategories = category.getSubCategories().stream()
                        .map(ProductMapper::toCategoryDTO)
                        .collect(Collectors.toList());
                categoryDTO.setSubcategories(subCategories);
            } else {
                // Empty list, not null
                categoryDTO.setSubcategories(new ArrayList<>());
            }
        }

        return categoryDTO;
    }

   public static Product toEntity(ProductRequestDTO productRequestDTO) {
       Product product = new Product();
       product.setName(productRequestDTO.getName());
       product.setDescription(productRequestDTO.getDescription());
       product.setPrice(productRequestDTO.getPrice());
       product.setSku(productRequestDTO.getSku());
       product.setActive(productRequestDTO.getIs_active());
       return product;
   }
}
