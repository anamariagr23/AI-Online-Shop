package msg.onlineshopapi.dto.mapper;

import lombok.RequiredArgsConstructor;
import msg.onlineshopapi.dto.SupplierRequestDto;
import msg.onlineshopapi.dto.SupplierResponseDto;
import msg.onlineshopapi.model.Supplier;
import org.springframework.stereotype.Component;

@Component
@RequiredArgsConstructor
public class SupplierMapper {

    public SupplierResponseDto toDto(Supplier supplier) {
        if (supplier == null) {
            return null;
        }

        return SupplierResponseDto.builder()
                .id(supplier.getId())
                .name(supplier.getName())
                .contactName(supplier.getContactName())
                .email(supplier.getEmail())
                .phone(supplier.getPhone())
                .country(supplier.getCountry())
                .city(supplier.getCity())
                .county(supplier.getCounty())
                .streetAddress(supplier.getStreetAddress())
                .build();
    }

    public Supplier toEntity(SupplierRequestDto dto) {
        return Supplier.builder()
                .name(dto.getName())
                .contactName(dto.getContactName())
                .email(dto.getEmail())
                .phone(dto.getPhone())
                .country(dto.getCountry())
                .city(dto.getCity())
                .county(dto.getCounty())
                .streetAddress(dto.getStreetAddress())
                .build();
    }
}
