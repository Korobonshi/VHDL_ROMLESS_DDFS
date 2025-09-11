library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity UART_TX is
    Port (
        clk      : in  std_logic;
        reset    : in  std_logic;
        data_in  : in  std_logic_vector(17 downto 0);
        tx_start : in  std_logic;
        tx_busy  : out std_logic;
        tx_out   : out std_logic
    );
end UART_TX;

architecture Behavioral of UART_TX is
    constant CLKS_PER_BIT : integer := 797;

    type state is (IDLE, LOAD_BYTE, SEND_BITS);
    signal current_state, next_state : state;

    signal clk_count  : integer range 0 to CLKS_PER_BIT - 1 := 0;
    signal bit_index  : integer range 0 to 9 := 0;
    signal byte_index : integer range 0 to 2 := 0;
    
    signal tx_buffer  : std_logic_vector(23 downto 0);
    signal tx_shift   : std_logic_vector(9 downto 0);
    signal tx_out_int : std_logic := '1';
begin
    tx_busy <= '0' when current_state = IDLE else '1';
    tx_out  <= tx_out_int;

    process(clk, reset)
    begin
        if reset = '1' then
            current_state <= IDLE;
            tx_buffer <= (others => '0');
            clk_count <= 0;
            bit_index <= 0;
            byte_index <= 0;
            tx_shift <= (others => '1');
        elsif rising_edge(clk) then
            current_state <= next_state;

            if current_state = IDLE and next_state = LOAD_BYTE then
                tx_buffer(17 downto 0) <= data_in;
            end if;
            
            if current_state = LOAD_BYTE then
                tx_shift <= '1' & tx_buffer((byte_index*8)+7 downto byte_index*8) & '0';
            end if;

            if current_state = SEND_BITS then
                if clk_count < CLKS_PER_BIT - 1 then
                    clk_count <= clk_count + 1;
                else
                    clk_count <= 0;
                    if bit_index < 9 then
                        bit_index <= bit_index + 1;
                    else
                        bit_index <= 0;
                        if byte_index < 2 then
                            byte_index <= byte_index + 1;
                        else
                            byte_index <= 0;
                        end if;
                    end if;
                end if;
            else
                clk_count  <= 0;
                bit_index  <= 0;
                if next_state = IDLE then
                    byte_index <= 0;
                end if;
            end if;
        end if;
    end process;

    process(all)
    begin
        next_state <= current_state;
        tx_out_int <= '1';

        case current_state is
            when IDLE =>
                if tx_start = '1' then next_state <= LOAD_BYTE; end if;
            when LOAD_BYTE =>
                next_state <= SEND_BITS;
            when SEND_BITS =>
                tx_out_int <= tx_shift(bit_index);
                if clk_count = CLKS_PER_BIT - 1 then
                    if bit_index = 9 then
                        if byte_index = 2 then
                            next_state <= IDLE;
                        else
                            next_state <= LOAD_BYTE;
                        end if;
                    end if;
                end if;
            when others =>
                next_state <= IDLE;
        end case;
    end process;
end Behavioral;
