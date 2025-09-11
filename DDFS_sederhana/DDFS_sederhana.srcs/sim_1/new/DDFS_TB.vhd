library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity DDFS_TB is
end DDFS_TB;

architecture Behavioral of DDFS_TB is
signal clk : std_logic := '0';
signal reset : std_logic := '0';
signal control_word : unsigned (7 downto 0):= (others => '0');
signal sine_wave : std_logic_vector (7 downto 0) := (others => '0');

component DDFS_main is
port (clk : in std_logic;
      reset : in std_logic;
      control_word : in unsigned (7 downto 0);
      sine_wave : out std_logic_vector (7 downto 0)
      );
 end component;
begin

uut : DDFS_main
port map(clk => clk,
         reset => reset,
         control_word => control_word,
         sine_wave => sine_wave
         );
         
clock_process : process 
begin
    clk <= '0';
    wait for 10 ns;
    
    clk <= '1';
    wait for 10 ns;
end process;

stim_proc : process 
begin
    reset <= '1';
    wait for 20 ns;
    reset <= '0';
    
    control_word <= TO_UNSIGNED(64, 8);
    wait for 500 ns;
    
    control_word <= TO_UNSIGNED(128, 8);
    wait for 500 ns;
    
    control_word <= TO_UNSIGNED(192, 8);
    wait for 500 ns;
    
    wait;
end process;
end Behavioral;
