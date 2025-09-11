----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 07/11/2025 08:07:21 AM
-- Design Name: 
-- Module Name: TOP_MODUL - Behavioral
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


entity TOP_MODUL is
    Port (
         clk, reset : in std_logic;
         rx_serial : in std_logic;
         tx_serial : out std_logic     
      );
end TOP_MODUL;

architecture Behavioral of TOP_MODUL is

    component UART_RX is
        Port (
            clk      : in  std_logic;
            reset    : in  std_logic;
            rx_in    : in  std_logic;
            rx_data  : out std_logic_vector(23 downto 0);
            rx_ready : out std_logic
        );
    end component;

    component TOP_MAIN is
        Port ( 
            clk : in std_logic;
            reset : in std_logic;
            x : in std_logic_vector(17 downto 0);
            y : out std_logic_vector(17 downto 0)
        );
    end component;

    component FSM_CONTROLLER is
        Port (
                clk             : in  std_logic;
                reset           : in  std_logic;
                rx_ready        : in  std_logic;
                tx_busy         : in  std_logic;
                rx_data         : in  std_logic_vector(23 downto 0);
                x_top           : out std_logic_vector(17 downto 0);
                tx_start        : out std_logic
         );
    end component;

    component UART_TX is
        Port (
            clk      : in  std_logic;
            reset    : in  std_logic;
            data_in  : in  std_logic_vector(17 downto 0);
            tx_start : in  std_logic;
            tx_busy  : out std_logic;
            tx_out   : out std_logic
        );
    end component;

    signal rx_data : std_logic_vector (23 downto 0);
    signal rx_ready : std_logic;
    
    signal x_top : std_logic_vector (17 downto 0);
    signal y_top : std_logic_vector (17 downto 0);
    
    signal tx_start : std_logic := '0';
    signal tx_busy : std_logic;
     
begin
    UART_RXCTL : UART_RX
        port map (
            clk      => clk,
            reset    => reset,
            rx_in    => rx_serial,
            rx_data  => rx_data,
            rx_ready => rx_ready
        );
     
     FAST_ATAN : TOP_MAIN
        port map (
            clk     => clk,
            reset   => reset,
            x       => x_top,
            y       => y_top        
        );
                      
     UART_TXCTL : UART_TX
        port map (
            clk      => clk,
            reset    => reset,
            data_in  => y_top,
            tx_start => tx_start,
            tx_busy  => tx_busy,
            tx_out   => tx_serial
        );
    
     SYSTEM_CONTROLLER : FSM_CONTROLLER 
        port map (
            clk             => clk, 
            reset           => reset,
            rx_ready        => rx_ready,
            tx_busy         => tx_busy,
            rx_data         => rx_data,
            x_top           => x_top,
            tx_start        => tx_start
        
        );   
        
end Behavioral;
