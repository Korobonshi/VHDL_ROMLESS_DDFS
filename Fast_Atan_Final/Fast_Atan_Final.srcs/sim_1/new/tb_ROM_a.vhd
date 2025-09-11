----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 06/28/2025 09:16:19 PM
-- Design Name: 
-- Module Name: tb_ROM_a - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_ROM_a is
end tb_ROM_a;

architecture Behavioral of tb_ROM_a is

signal addr : std_logic_vector(3 downto 0) := (others => '0');
signal coeff_a : std_logic_vector(21 downto 0); 

component ROM_a is
    Port ( 
        addr    : in  std_logic_vector(3 downto 0);
        coeff_a : out std_logic_vector(21 downto 0)
    );
end component;
    
begin 

uut : ROM_a 
    port map (  
        addr => addr, 
        coeff_a => coeff_a 
    ); 
    
process 
begin
    for i in 0 to 15 loop
        addr <= std_logic_vector(to_unsigned(i, 4));
        wait for 10 ns;
    end loop;
   
   wait;
end process;

end Behavioral;
