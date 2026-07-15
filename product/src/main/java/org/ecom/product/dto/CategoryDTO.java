package org.ecom.product.dto;

import java.util.List;
import java.util.UUID;

public class CategoryDTO {
    private UUID id;
    private String name;
    private List<CategoryDTO> subcategories;

    public UUID getId() {
        return id;
    }

    public void setId(UUID id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public List<CategoryDTO> getSubcategories() {
        return subcategories;
    }

    public void setSubcategories(List<CategoryDTO> subcategories) {
        this.subcategories = subcategories;
    }
}
