package msg.onlineshopapi.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class SupplierRequestDto {

    private String name;
    private String contactName;
    private String email;
    private String phone;
    private String country;
    private String city;
    private String county;
    private String streetAddress;
}
