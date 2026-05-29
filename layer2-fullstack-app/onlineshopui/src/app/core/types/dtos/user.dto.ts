import type { AddressDto } from './order.dto';

export type UserDto = {
    id: string;
    email: string;
    firstName: string;
    lastName: string;
    role: string;
    address?: AddressDto;
};
