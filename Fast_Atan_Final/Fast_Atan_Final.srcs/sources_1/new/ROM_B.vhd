library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ROM_b is
    Port ( 
        addr    : in  std_logic_vector(3 downto 0);
        coeff_b : out std_logic_vector(21 downto 0)
    );
end ROM_b;

architecture Behavioral of ROM_b is
    type coeff_array is array (0 to 13) of std_logic_vector(21 downto 0);
   
    constant b_rom : coeff_array := (
        0 => "0000000000001011101010",
        1 => "0000000000101110100010",
        2 => "0000000010111000001111",
        3 => "0000001011000100010100",
        4 => "0000100110001101101000",
        5 => "0001100000010110001110",
        6 => "0010001010010010011110",
        7 => "0010001010010010011110",
        8 => "0001100000010110001110",
        9 => "0000100110001101101000",
        10 => "0000001011000100010100",
        11 => "0000000010111000001111",
        12 => "0000000000101110100010",
        13 => "0000000000001011101010",
        others => (others => '0')
        );    
begin

        coeff_b <= b_rom(to_integer(unsigned(addr))) when (to_integer(unsigned(addr)) <= 13) 
               else (others => '0');
end Behavioral;