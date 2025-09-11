----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 06/21/2025 07:21:37 AM
-- Design Name: 
-- Module Name: tb_dec - Behavioral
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

entity tb_dec is
--  Port ( );
end tb_dec;

architecture Behavioral of tb_dec is
signal clk : std_logic:='0';
signal up_ns, up_ps : std_logic:='0';
signal cnt_ps, cnt_ns : signed(7 downto 0):="00000000";
constant PERIOD : time := 1ns;
signal x : std_logic_vector(7 downto 0);
signal addr : std_logic_vector(3 downto 0);
signal reset  : std_logic := '0';

COMPONENT dec
    PORT(
         clk : IN  std_logic;
         reset : IN std_logic;
         x : IN  std_logic_vector(7 downto 0);
         addr : OUT  std_logic_vector(3 downto 0)
        );
    END COMPONENT;

begin

   uut: dec PORT MAP (
          clk => clk,
          reset => reset,
          x => x,
          addr => addr
        );

    
process
begin
clk <= '0';
wait for PERIOD/2;
clk <= '1';
wait for PERIOD/2;
end process;

process(clk)
begin
    cnt_ps <= cnt_ns;
    up_ps <= up_ns;
end process;

process(cnt_ps,up_ps)
begin

if cnt_ps = -127 then
    up_ns <= '1';
end if;

if cnt_ps = 126 then
    up_ns <= '0';
end if;

if up_ps = '1' then
    cnt_ns <= cnt_ps + 1;
else
    cnt_ns <= cnt_ps - 1;
end if;

end process;

x <= std_logic_vector(cnt_ps);

end Behavioral;
