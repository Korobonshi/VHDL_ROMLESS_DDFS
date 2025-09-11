----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 06/23/2025 08:43:35 PM
-- Design Name: 
-- Module Name: TOP_MAIN - Behavioral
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

entity TOP_MAIN is
Port ( 
    clk : in std_logic;
    reset : in std_logic;
    x : in std_logic_vector(17 downto 0);
    y : out std_logic_vector(17 downto 0)
);
end TOP_MAIN;
    
architecture Behavioral of TOP_MAIN is
    signal x_reg : std_logic_vector (17 downto 0);
    signal x_addr : std_logic_vector (7 downto 0);
    
    signal a_rom : std_logic_vector (21 downto 0);
    signal b_rom :  std_logic_vector (21 downto 0); 
    signal c_rom : std_logic_vector (21 downto 0);
    
    signal x_sqr : std_logic_vector(35 downto 0);
    signal ax_sqr : std_logic_vector(57 downto 0);
    signal bx : std_logic_vector(39 downto 0);

    signal sum_ab : std_logic_vector(58 downto 0);
    signal sum_abc : std_logic_vector(59 downto 0);
        
    signal addr : std_logic_vector (3 downto 0);
    
    signal y_reg : std_logic_vector (17 downto 0);
    
    signal bx_shift : std_logic_vector(57 downto 0);
    signal c_shift : std_logic_vector(58 downto 0);
    
    -- buat sinkronisasi
    signal x_reg_d1 : std_logic_vector (17 downto 0); 
    signal x_reg_d2 : std_logic_vector (17 downto 0); 
    signal x_reg_d3 : std_logic_vector (17 downto 0);
    signal x_reg_d4 : std_logic_vector (17 downto 0);
    
    signal rom_a_d1 : std_logic_vector (21 downto 0); 
    signal rom_a_d2 : std_logic_vector (21 downto 0);
    
    signal rom_b_d1 : std_logic_vector (21 downto 0);
    signal rom_b_d2 : std_logic_vector (21 downto 0);
    
    signal rom_c_d1 : std_logic_vector(21 downto 0); 
    signal rom_c_d2 : std_logic_vector(21 downto 0);
    signal rom_c_d3 : std_logic_vector(21 downto 0); 
    signal rom_c_d4 : std_logic_vector(21 downto 0);
    
    signal out_reg : std_logic_vector (59 downto 0);
    
     component dec is
      port (
              clk : in STD_LOGIC;
              reset : in std_logic;
              x : in STD_LOGIC_VECTOR (7 downto 0);
              addr : out STD_LOGIC_VECTOR (3 downto 0)
           );
     end component;

     
    component ROM_a is
    port(
        addr : in  std_logic_vector(3 downto 0);
        coeff_a : out std_logic_vector(21 downto 0) 
        );
    end component;
    

    component ROM_b is
    port(
        addr : in  std_logic_vector(3 downto 0);
        coeff_b : out std_logic_vector(21 downto 0) 
        );
    end component;

    
    component ROM_c is
    port(
        addr : in  std_logic_vector(3 downto 0);
        coeff_c : out std_logic_vector(21 downto 0) 
        );
    end component;
                
    component mult_x2 is
        port ( 
               CLK: in std_logic; 
               A: in std_logic_vector(17 downto 0); 
               B: in std_logic_vector(17 downto 0); 
               P: out std_logic_vector(35 downto 0) 
            );
    end component;

    component mult_ax2 is
        port ( 
               CLK: in std_logic; 
               A: in std_logic_vector(21 downto 0); 
               B: in std_logic_vector(35 downto 0); 
               P: out std_logic_vector(57 downto 0) 
             );
    end component;
    
    component mult_bx is
        port ( 
              CLK: in std_logic; 
              A: in std_logic_vector(21 downto 0); 
              B: in std_logic_vector(17 downto 0); 
              P: out std_logic_vector(39 downto 0) 
             );
    end component;

    component add_ab is
        port ( 
               CLK: in std_logic;
               CE : in std_logic; 
               A: in std_logic_vector(57 downto 0); 
               B: in std_logic_vector(57 downto 0); 
               S: out std_logic_vector(58 downto 0) 
             );
    end component;
    
    component add_abc is
        port ( 
               CLK: in std_logic; 
               CE : in std_logic;
               A: in std_logic_vector(58 downto 0); 
               B: in std_logic_vector(58 downto 0); 
               S: out std_logic_vector(59 downto 0) 
             );
    end component;     
begin
    process(clk, reset)
    begin
        if reset = '1' then
            x_reg <= (others => '0');
            x_reg_d1 <= (others => '0');
            x_reg_d2 <= (others => '0');
            x_reg_d3 <= (others => '0');
            
            rom_a_d1 <= (others => '0');
            rom_a_d2 <= (others => '0');
            
            rom_b_d1 <= (others => '0');
            rom_b_d2 <= (others => '0');            
            
            rom_c_d1 <= (others => '0');
            rom_c_d2 <= (others => '0');
            rom_c_d3 <= (others => '0');
            rom_c_d4 <= (others => '0');                                                          
        elsif rising_edge (clk) then
            x_reg <= x;
            x_reg_d1 <= x_reg;
            x_reg_d2 <= x_reg_d1;
            x_reg_d3 <= x_reg_d2;
            rom_a_d1 <= a_rom;
            rom_a_d2 <= rom_a_d1;
            rom_b_d1 <= b_rom;
            rom_b_d2 <= rom_b_d1;
            rom_c_d1 <= c_rom;
            rom_c_d2 <= rom_c_d1;
            rom_c_d3 <= rom_c_d2;
            rom_c_d4 <= rom_c_d3;              
            out_reg <= sum_abc;                
        end if;
    end process; 
        
    x_addr <= x_reg (17 downto 10);
   
    Decoder_inst : dec port map (
                clk=>clk, 
                reset=>reset, 
                x=>x_addr, 
                addr=>addr
                );

    ROM_a_inst : ROM_a port map (
                addr => addr, 
                coeff_a => a_rom
                );

    ROM_b_inst : ROM_b port map (
                addr => addr, 
                coeff_b => b_rom
                );                

    ROM_c_inst : ROM_c port map (
                addr => addr, 
                coeff_c => c_rom
                );

    mult_x_squared : mult_x2
        port map(
            CLK => clk,
            A => x_reg_d2,
            B => x_reg_d2,
            P => x_sqr
        );

    mult_ax_squared : mult_ax2
        port map(
            CLK => clk,
            A => rom_a_d2,
            B => x_sqr, 
            P => ax_sqr
        );

    mult_bx_squared : mult_bx
        port map(
            CLK => clk,
            A => rom_b_d2,
            B => x_reg_d3,
            P => bx
        );
    
    -- buat menyamakan titik desimal
    bx_shift <= std_logic_vector(resize(signed(bx & "0000000000"), 58));              
    c_shift <= std_logic_vector(resize(signed(rom_c_d4 & "00000000000000000000"), 59));
    
    add_ab_inst : add_ab
        port map(
            CLK => clk,
            CE => '1',
            A => ax_sqr, 
            B => bx_shift,
            S => sum_ab
        );

    add_abc_inst : add_abc
        port map(
            CLK => clk,
            CE => '1',
            A => sum_ab, 
            B => c_shift,
            S => sum_abc
        );
        

y <= out_reg (46 downto 29);
     
--            a_dbg <= a_rom;
--            b_dbg <= b_rom;
--            c_dbg <= c_add;
            
--            mult_x2_dbg <= x_sqr;
--            mult_ax2_dbg <= ax_sqr;
--            mult_bx_dbg <= b_add;
            
--            add_ab_dbg <= sum_ab;        
        
end Behavioral;
