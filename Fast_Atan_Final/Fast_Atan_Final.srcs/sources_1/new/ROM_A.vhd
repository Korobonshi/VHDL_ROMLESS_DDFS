library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ROM_a is
    Port ( 
        addr    : in  std_logic_vector(3 downto 0);
        coeff_a : out std_logic_vector(21 downto 0)
    );
end ROM_a;

architecture Behavioral of ROM_a is
    type coeff_array is array (0 to 13) of std_logic_vector(21 downto 0);
    
    constant a_rom : coeff_array := (
        0 => "0000000000000000000101",
        1 => "0000000000000000101010",
        2 => "0000000000000101001010",
        3 => "0000000000100111010101",
        4 => "0000000100000111100101",
        5 => "0000010010101000001010",
        6 => "0000100100111011111101",
        7 => "1111011011000100000011",
        8 => "1111101101010111110110",
        9 => "1111111011111000011011",
        10 => "1111111111011000101011",
        11 => "1111111111111010110110",
        12 => "1111111111111111010110",
        13 => "1111111111111111111011",
        others => (others => '0')
        );
begin
        coeff_a <= a_rom(to_integer(unsigned(addr))) when (to_integer(unsigned(addr)) <= 13) 
               else (others => '0');
end Behavioral;