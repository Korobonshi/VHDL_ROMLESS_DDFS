----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 07/15/2025 07:23:14 AM
-- Design Name: 
-- Module Name: FSM_CONTROLLER - Behavioral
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

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity FSM_CONTROLLER is
Port (
        clk             : in  std_logic;
        reset           : in  std_logic;
        rx_ready        : in  std_logic;
        tx_busy         : in  std_logic;
        rx_data         : in  std_logic_vector(23 downto 0);
        x_top           : out std_logic_vector(17 downto 0);
        tx_start        : out std_logic
 );
end FSM_CONTROLLER;

architecture Behavioral of FSM_CONTROLLER is
    
    constant PIPELINE_LATENCY : integer := 7; 
    
    type state_type is (IDLE, PROCESS_DATA, WAIT_PROCESS, SEND, WAIT_TX);
    signal next_state, current_state : state_type := IDLE;
    
    signal latency_counter : integer range 0 to PIPELINE_LATENCY - 1 :=  0;
    
begin

    process (clk, reset)
    begin
        if reset = '1' then
            current_state <= IDLE;
            x_top <= (others => '0');
            latency_counter <= 0;
        elsif rising_edge (clk) then
            current_state <= next_state;
            
            if current_state = IDLE and next_state = PROCESS_DATA then
                x_top <= rx_data(17 downto 0);
            end if;
            
            if current_state = WAIT_PROCESS then
                latency_counter <= latency_counter + 1;
            else
                latency_counter <= 0;
            end if;
        end if;
    end process;
            
    process (current_state, rx_ready, tx_busy, latency_counter)
    begin
        next_state <= current_state;
        tx_start <= '0';
        
        case current_state is
            when IDLE => 
                if rx_ready = '1' and tx_busy = '0' then  
                    next_state <= PROCESS_DATA;
                end if;
            
            when PROCESS_DATA => 
                next_state <= WAIT_PROCESS;
            
            when WAIT_PROCESS =>
                if latency_counter = PIPELINE_LATENCY - 1 then
                    next_state <= SEND;
                end if;
                
            when SEND => 
                tx_start <= '1';
                next_state <= WAIT_TX;
                
            when WAIT_TX =>
                if tx_busy = '0' then
                    next_state <= IDLE;
                end if;
              
           when others => 
                next_state <= IDLE;  
        end case;
    end process;                 
    
end Behavioral;
