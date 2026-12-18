----------------------------------------------------------------------------------
-- Company: 
-- Engineer: Benjamin Piras
-- 
-- Create Date: 18.10.2026 00:27:44
-- Design Name: Tâche 2 MiniProjet UL3EE100


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
entity move is
    Port (
    clk25, reset : in std_logic;
    QA,QB : in std_logic; --Entrée MAE 
    Rot_Left, Rot_Right : out std_logic --Sortie MAE
    );
end move;

architecture Behavioral of move is
type Etat is (S4,S3,S2,S1,S0);
signal EP,EF : Etat;
begin

--Registre d'état 
process(clk25, Reset)
begin
    if Reset = '0' then
    EP<= S0;
    elsif rising_edge(clk25) then 
    EP <= EF;
 end if;
end process;

--Combinatoire des états futures A FINIR 
process(EP, QA, QB)
begin
    EF <= EP;
    
    case EP is 
            when S0 =>
                if QA = '0' then
                    EF <= S1;
                else
                    EF <= S2;
                end if;
               when S1 =>
                if QA = '1' then
                    if QB = '0' then
                        EF <= S3;
                    else
                        EF <= S4;
                    end if;
                end if;
    when S2 => if (not(QA) and not(QB)) = '1' then EF<=S4;
               elsif (not(QA) and QB) = '1' then EF<=S3;
               elsif QA = '1' then EF <= S2;
               end if;
    when S3 => if QA = '1' then EF<=S2;
               elsif not(QA) = '1' then EF<=S1;
               end if;
    when S4 => if QA = '1' then EF<=S2;
               elsif not(QA) = '1' then EF<=S1;
               end if;
  end case;    
end process;   
-- Combinatoires des sorties PAS SUR !!!
process(EP)
begin
    case EP is 
    
        when S0 => Rot_Left <= '0'; Rot_Right <= '0';
        when S1 => Rot_Left <= '0'; Rot_Right <= '0';
        when S2 => Rot_Left <= '0'; Rot_Right <= '0'; 
        when S3 => Rot_Left <= '1'; Rot_Right <= '0'; 
        when S4 => Rot_Left <= '0'; Rot_Right <= '1';
        
    end case;
 end process; 
 
end Behavioral;
