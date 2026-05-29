package msg.onlineshopapi.dto.mapper;

import lombok.RequiredArgsConstructor;
import msg.onlineshopapi.dto.RegisterRequestDto;
import msg.onlineshopapi.dto.UserDto;
import msg.onlineshopapi.model.Address;
import msg.onlineshopapi.model.User;
import org.springframework.stereotype.Component;

@Component
@RequiredArgsConstructor
public class AuthMapper {

    private final AddressMapper addressMapper;

    public User toEntity(RegisterRequestDto dto) {
        return User.builder()
                .firstName(dto.getFirstName())
                .lastName(dto.getLastName())
                .email(dto.getEmail())
                .password(dto.getPassword())
                .address(Address.builder()
                        .country(dto.getCountry())
                        .city(dto.getCity())
                        .county(dto.getCounty())
                        .streetAddress(dto.getStreetAddress())
                        .build())
                .build();
    }

    public UserDto toDto(User user) {
        return UserDto.builder()
                .id(user.getId().toString())
                .email(user.getEmail())
                .firstName(user.getFirstName())
                .lastName(user.getLastName())
                .role(user.getRole().name())
                .address(user.getAddress() != null ? addressMapper.toDto(user.getAddress()) : null)
                .build();
    }
}
