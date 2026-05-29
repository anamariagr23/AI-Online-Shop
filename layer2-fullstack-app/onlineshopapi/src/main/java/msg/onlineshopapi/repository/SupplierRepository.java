package msg.onlineshopapi.repository;

import msg.onlineshopapi.model.Supplier;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;
import java.util.UUID;

public interface SupplierRepository extends JpaRepository<Supplier, UUID> {

    Optional<Supplier> findByEmail(String email);

    boolean existsByEmail(String email);
}
