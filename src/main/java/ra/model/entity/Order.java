package ra.model.entity;

import jakarta.persistence.*;
import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDate;

@Entity
@Table(name = "orders")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Order {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "order_id")
    private Long orderId;

    @Column(name = "serial_number", length = 100, nullable = false, unique = true)
    private String serialNumber;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @Column(name = "total_price", precision = 10, scale = 2, nullable = false)
    private BigDecimal totalPrice;

    @Enumerated(EnumType.STRING)
    @Column(name = "status", nullable = false)
    @Builder.Default
    private OrderStatus status = OrderStatus.WAITING;

    @Column(name = "note", length = 100)
    private String note;

    @Column(name = "receive_name", length = 100, nullable = false)
    private String receiveName;

    @Column(name = "receive_address", length = 255, nullable = false)
    private String receiveAddress;

    @Column(name = "receive_phone", length = 15, nullable = false)
    private String receivePhone;

    @Column(name = "created_at", nullable = false)
    private LocalDate createdAt;

    @Column(name = "received_at")
    private LocalDate receivedAt;

    @PrePersist
    protected void onCreate() {
        if (this.createdAt == null) {
            this.createdAt = LocalDate.now();
        }
        if (this.receivedAt == null) {
            this.receivedAt = this.createdAt.plusDays(4);
        }
        if (this.status == null) {
            this.status = OrderStatus.WAITING;
        }
    }
}