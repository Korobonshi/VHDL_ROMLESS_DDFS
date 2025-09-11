library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity UART_RX is
    Port (
        clk      : in  std_logic;
        reset    : in  std_logic;
        rx_in    : in  std_logic;
        rx_data  : out std_logic_vector(23 downto 0);
        rx_ready : out std_logic
    );
end UART_RX;

architecture Behavioral of UART_RX is
    constant CLKS_PER_BIT : integer := 797;

    type state is (IDLE, START_CONFIRM, RECV_DATA, STOP_BIT);
    signal current_state, next_state : state;

    signal clk_count  : integer range 0 to CLKS_PER_BIT - 1 := 0;
    signal bit_index  : integer range 0 to 7 := 0;
    signal byte_index : integer range 0 to 2 := 0;
    
    signal rx_shift   : std_logic_vector(7 downto 0);
    signal rx_buffer  : std_logic_vector(23 downto 0);
    signal rx_ready_int : std_logic := '0';

begin
    rx_ready <= rx_ready_int;
    rx_data  <= rx_buffer;

    process(clk, reset)
    begin
        if reset = '1' then
            current_state <= IDLE;
            clk_count <= 0;
            bit_index <= 0;
            byte_index <= 0;
            rx_shift <= (others => '0');
            rx_buffer <= (others => '0');
        elsif rising_edge(clk) then
            current_state <= next_state;

            if next_state = IDLE then
                clk_count <= 0;
                bit_index <= 0;
            else
                if clk_count < CLKS_PER_BIT - 1 then
                    clk_count <= clk_count + 1;
                else
                    clk_count <= 0;
                    if current_state = RECV_DATA then
                        bit_index <= bit_index + 1;
                    end if;
                end if;
            end if;

            if current_state = STOP_BIT and next_state = IDLE then
                rx_buffer((byte_index*8)+7 downto byte_index*8) <= rx_shift;
                if byte_index = 2 then
                    byte_index <= 0;
                else
                    byte_index <= byte_index + 1;
                end if;
            end if;

            if current_state = RECV_DATA and clk_count = (CLKS_PER_BIT / 2) -1 then
                rx_shift(bit_index) <= rx_in;
            end if;
        end if;
    end process;
  
    process(all)
    begin
        next_state   <= current_state;
        rx_ready_int <= '0';

        case current_state is
            when IDLE =>
                if rx_in = '0' then next_state <= START_CONFIRM; end if;
            when START_CONFIRM =>
                if clk_count = (CLKS_PER_BIT / 2) then
                    if rx_in = '0' then next_state <= RECV_DATA;
                    else next_state <= IDLE; end if;
                end if;
            when RECV_DATA =>
                if clk_count = CLKS_PER_BIT - 1 then
                    if bit_index = 7 then next_state <= STOP_BIT;
                    end if;
                end if;
            when STOP_BIT =>
                if clk_count = CLKS_PER_BIT - 1 then
                    if byte_index = 2 then rx_ready_int <= '1'; end if;
                    next_state <= IDLE;
                end if;
        end case;
    end process;
end Behavioral;
