library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use STD.TEXTIO.ALL;
use IEEE.STD_LOGIC_TEXTIO.ALL; 

entity TB_TOP_LEVEL is
end TB_TOP_LEVEL;

architecture Behavioral of TB_TOP_LEVEL is
    constant PERIOD : time := 10 ns;
    signal clk    : std_logic := '0'; 
    signal reset  : std_logic := '1';
        
    signal up_ps, up_ns : std_logic := '0';
    signal cnt_ps, cnt_ns : signed(17 downto 0) := (others => '0');
    
    signal x      : std_logic_vector(17 downto 0);
    signal y      : std_logic_vector(17 downto 0);    
            
    component TOP_MAIN
        port (
            clk   : in std_logic;
            reset : in std_logic;
            x     : in std_logic_vector(17 downto 0);
            y     : out std_logic_vector(17 downto 0)          
        );
    end component;
begin

    clk_process : process
    begin
        while true loop
            clk <= '0';
            wait for PERIOD / 2;
            clk <= '1';
            wait for PERIOD / 2;
        end loop;
    end process;

    reset_process : process
    begin
        reset <= '1';
        wait for 500 ns;
        reset <= '0';
        wait;
    end process;

    process(clk)
    begin
        if rising_edge(clk) then
            up_ps  <= up_ns;
            cnt_ps <= cnt_ns;
        end if;
    end process;
    
    uut: TOP_MAIN
        port map (
            clk   => clk,
            reset => reset,
            x     => x,
            y     => y
        );
         
    process(cnt_ps, up_ps)
    begin
        up_ns <= up_ps;
        cnt_ns <= cnt_ps;
        
        if cnt_ps <= -65536 then  -- -64
            up_ns <= '1';
        end if;
        if cnt_ps >= 65536 then   -- +64
            up_ns <= '0';
        end if;
        
        if up_ps = '1' then
            cnt_ns <= cnt_ps + 1;
        else
            cnt_ns <= cnt_ps - 1;
        end if;
        
    end process;
    
    x <= std_logic_vector(cnt_ps); 
    
    -- UNTUK MENEXPORT NILAI -- 
    -- Replace the file writing process with this version for fixed-point values
    process(clk)
        file output_file : text open write_mode is "output_results_FPGA.csv";
        variable line_out : line;
        variable x_real, y_real : real;
        variable first_write : boolean := true;
    begin
        if rising_edge(clk) and reset = '0' then
            -- Convert to real values (assuming 1 sign, 7 integer, 10 fractional bits)
            x_real := real(to_integer(signed(x))) / 1024.0;
            y_real := real(to_integer(signed(y))) / 1024.0;
            
            -- Write header on first iteration
            if first_write then
                write(line_out, string'("Time(us),X_Value,Y_Value"));
                writeline(output_file, line_out);
                first_write := false;
            end if;
            
            -- Write data
            write(line_out, real(now / 1us));  -- Time in microseconds
            write(line_out, string'(","));
            write(line_out, x_real);
            write(line_out, string'(","));
            write(line_out, y_real);
            writeline(output_file, line_out);
        end if;
    end process;
    
end Behavioral;