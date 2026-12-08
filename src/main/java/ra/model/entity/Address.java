package ra.model.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "Address")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Address {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "address_id")
    private Long addressId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @Column(name = "full_address", length = 255, nullable = false)
    private String fullAddress;

    @Column(name = "phone", length = 15, nullable = false)
    private String phone;

    @Column(name = "receive_name", length = 50, nullable = false)
    private String receiveName;
}