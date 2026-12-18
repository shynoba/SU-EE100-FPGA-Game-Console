----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.10.2026 00:44:38
-- Design Name: 
-- Module Name: Simu_Move - Behavioral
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


entity Simu_Move is
end Simu_Move;

architecture Behavioral of Simu_Move is
signal clk25,Reset : std_logic := '0';
signal QA,QB, Rot_Left, Rot_Right : std_logic;

begin

    Move : entity work.move
    port map(
        clk25 => clk25,
        Reset => Reset,
        QA => QA,
        QB => QB,
        Rot_Left => Rot_Left,
        Rot_Right => Rot_Right
        );
        
clk25 <= not(clk25) after 20ns;
Reset <='1' after 5 ns;
QA <= '0' after 5ns, '1' after 25ns, '0' after 75ns, '1' after 102ns;
QB <= '0' after 5ns, '1' after 45ns, '0' after 94ns, '1' after 120ns; 


end Behavioral;
