----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 06/21/2025 05:45:59 AM
-- Design Name: 
-- Module Name: dec - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity dec is
    Port ( 
        clk : in STD_LOGIC;
        reset : in std_logic;
        x : in STD_LOGIC_VECTOR (7 downto 0);
        addr : out STD_LOGIC_VECTOR (3 downto 0)
    );
end dec;

architecture Behavioral of dec is
signal addr_ps, addr_ns : STD_LOGIC_VECTOR (3 downto 0);
begin
   
process(clk, reset)
begin
    if reset = '1' then
        addr_ps <= (others => '0');
    elsif rising_edge(clk) then
        addr_ps <= addr_ns;
    end if;
end process;

addr_ns <=
 "0000" when x(7 downto 5) = "110" else
 "0001" when x(7 downto 4) = "1110" else
 "0010" when x(7 downto 3) = "11110" else
 "0011" when x(7 downto 2) = "111110" else
 "0100" when x(7 downto 1) = "1111110" else
 "0101" when x(7 downto 0) = "11111110" else
 "0110" when x(7 downto 0) = "11111111" else
 
 "0111" when x(7 downto 0) = "00000000" else
 "1000" when x(7 downto 0) = "00000001" else
 "1001" when x(7 downto 1) = "0000001" else
 "1010" when x(7 downto 2) = "000001" else
 "1011" when x(7 downto 3) = "00001" else
 "1100" when x(7 downto 4) = "0001" else
 "1101" when x(7 downto 5) = "001" else
 addr_ps;

addr <= addr_ps;

end Behavioral;