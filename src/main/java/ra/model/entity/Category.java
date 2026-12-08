package ra.model.entity;


import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "Category")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Category {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "category_id")
    private Long categoryId;

    @Column(name = "category_name", length = 100, nullable = false, unique = true)
    private String categoryName;

    @Column(name = "description", columnDefinition = "TEXT")
    private String description;

    // Cột status trong MySQL là BIT(1); dùng Boolean hoặc byte[] đều map được
    @Column(name = "status", columnDefinition = "BIT(1)", nullable = false)
    @Builder.Default
    private Boolean status = true;
}