library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ROM_c is
    Port ( 
        addr    : in  std_logic_vector(3 downto 0);
        coeff_c : out std_logic_vector(21 downto 0)
    );
end ROM_c;

architecture Behavioral of ROM_c is
    type coeff_array is array (0 to 13) of std_logic_vector(21 downto 0);
    
    constant c_rom : coeff_array := (
        0 => "1100111111011001110100",
        1 => "1101000111110101101111",
        2 => "1101011000100000110110",
        3 => "1101111000010101011110",
        4 => "1110101101101010101011",
        5 => "1111101000110011001101",
        6 => "0000000000101010011001",
        7 => "1111111111010101100111",
        8 => "0000010111001100110011",
        9 => "0001010010010101010101",
        10 => "0010000111101010100010",
        11 => "0010100111011111001010",
        12 => "0010111000001010010001",
        13 => "0011000000100110001100",
        others => (others => '0')
        );
begin
        coeff_c <= c_rom(to_integer(unsigned(addr))) when (to_integer(unsigned(addr)) <= 13) 
               else (others => '0');
end Behavioral;