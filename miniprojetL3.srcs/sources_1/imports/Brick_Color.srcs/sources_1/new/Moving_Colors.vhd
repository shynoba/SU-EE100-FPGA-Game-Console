----------------------------------------------------------------------------------
-- Company: Sorbonne University    
-- Engineer: Benjamin Piras
-- 
-- Create Date: 14.10.2026 17:00:32
-- Design Name: 
-- Module Name: Moving_Colors - Behavioral
-- Project Name: Mini Projet L3 UL3EE100
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Moving_Colors is
port (
        clk100, reset : in std_logic; --Horloge 100 MHz, reset asynchrone
        RED_Out, GREEN_Out, BLUE_Out : out std_logic_vector(3 downto 0) --Couleur du pixel
      );   
end Moving_Colors;

architecture Behavioral of Moving_Colors is
constant N : positive := 2500000; -- N = 5 pour clk_lent = 10MHz, 2 500 000 pour 20Hz
signal compteur : integer range 0 to N-1;
signal clk_lent : std_logic;
signal cpt_red, cpt_green, cpt_blue : unsigned(4 downto 0); --important pour opération + et - 
type type_etat is (phase1, phase2, phase3);
signal etat : type_etat; 
begin


-- Diviseur d'horloge 100MHz -> 20Hz (simulation 10MHz)
process(clk100, reset)
begin
    if reset = '0' then
        compteur <=0;
        clk_lent <='0';
    elsif rising_edge(clk100) then
        if compteur = N-1 then 
            compteur <=0;
            clk_lent <= not clk_lent;
        else
            compteur <= compteur + 1;
         end if;
    end if;
end process;

-- Changement MAE 
process(clk100,reset)
begin
    if reset = '0' then 
        etat <= phase1;
    elsif rising_edge(clk100) then 
        case etat is 
            
            when phase1 => 
                if cpt_green = "11111" then
                    etat <= phase2;
                end if;
            when phase2 => 
                 if cpt_blue = "11111" then
        
                    etat <= phase3;
                 end if;
            when phase3 => 
                 if cpt_red = "11111" then
                    etat <= phase1;
                 end if;
           end case;
         end if;
    end process;
    
    
-- Phase incrémentation et décrémentation    
process(clk_lent,reset)
begin
    if reset ='0' then
        cpt_red   <= "11111";
        cpt_blue  <= "00000";
        cpt_green <= "00000";
    elsif rising_edge(clk_lent) then
        case etat is 
            
            when phase1 => 
                cpt_red <= cpt_red -1;
                cpt_green <= cpt_green + 1;
                --blue cst
            when phase2 => 
                --red cst 
                cpt_green <= cpt_green - 1;
                cpt_blue <= cpt_blue + 1;
            when phase3 =>
                 cpt_red <= cpt_red + 1;
                 --green cst
                 cpt_blue <= cpt_blue -1;
            end case;     
         end if;
     end process;                   
    
RED_Out <= std_logic_vector(cpt_red(4 downto 1));
GREEN_Out <= std_logic_vector(cpt_green(4 downto 1));
BLUE_Out <= std_logic_vector(cpt_blue(4 downto 1));
 
end Behavioral;
