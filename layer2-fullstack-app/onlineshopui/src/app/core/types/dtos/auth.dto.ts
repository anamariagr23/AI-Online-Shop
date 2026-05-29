export type LoginCredentialsDto = {
    email: string;
    password: string;
};

export type RegisterRequestDto = {
    email: string;
    firstName: string;
    lastName: string;
    password: string;
    country: string;
    city: string;
    county: string;
    streetAddress: string;
};

export type JwtPayloadDto = {
    access_token: string;
};
