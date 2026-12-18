----------------------------------------------------------------------------------
-- Company: Sorbonne University
-- Engineer: Benjamin Piras
-- 
-- Create Date: 20.11.2026 19:46:13
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.std_logic_unsigned.all;


entity mode is
 Port (
    Pause_Rqt, Endframe, Lost, No_Brick, Clk25, Reset : in std_logic;
    Game_Lost, Brick_Win, Pause : out std_logic 
 );
end mode;

architecture Behavioral of mode is
signal RAZ_TP, Update_TP, Load_TL, Update_TL, Fin_TP : std_logic;
signal Timer_Lost : std_logic_vector(5 downto 0);
signal QTP : std_logic_vector(9 downto 0);
type type_etat is (
    EN_PAUSE,
    JEU_TEMPO,
    JEU_RELACHE,
    EN_JEU,
    PAUSE_TEMPO,
    PAUSE_RELACHE,
    GAGNE,
    CHARGE_PERTE
);

signal EP, EF : type_etat;

begin

--Description registre d'état
process(Clk25, Reset)
begin
    if Reset = '0' then 
        EP <= EN_PAUSE;
    elsif rising_edge(Clk25) then 
        EP <= EF;
   end if;
 end process;
       
 -- Process pour compteurs Tempo Pause
 process(Clk25, Reset)
 begin
    if Reset = '0' then 
        QTP <= (others => '0');
    elsif rising_edge(Clk25) then
        if RAZ_TP = '1' then 
            QTP <= (others => '0');
        elsif Update_TP = '1' then
            QTP <= QTP + 1;
        else 
            QTP <= QTP;
      end if;
    end if;
  end process;  
 Fin_TP <= '1' when (QTP = "1111111111") else '0';
      

-- Process pour Timer_Lost
process(Clk25, Reset)
 begin
    if Reset = '0' then 
        Timer_Lost <= (others => '0');
    elsif rising_edge(Clk25) then
        if Load_TL = '1' then 
            Timer_Lost <= (others => '1');
        elsif Update_TL = '1' then
            Timer_Lost <= Timer_Lost - 1;
        else 
            Timer_Lost <= Timer_Lost;
      end if;
    end if;
 end process;
 Game_Lost <= '0' when (Timer_Lost = "000000") else '1';

 
 --Process Combinatoire     
 process(EP, Pause_Rqt, Fin_TP, Lost, No_Brick, Endframe, Timer_Lost)
 begin 
    EF <= EP;
    Pause <= '1';
    Brick_Win <= '0';
    RAZ_TP    <= '0';
    Update_TP <= '0';
    Load_TL   <= '0';
    Update_TL <= '0';
    
    if Endframe = '1' and Timer_Lost /= "000000" then
    Update_TL <= '1';
end if;
    case EP is 
    
    when EN_PAUSE => 
            Pause <= '1';
            RAZ_TP <= '1';
            Update_TP <= '0';
     if Pause_Rqt = '1' then 
        EF<= JEU_TEMPO;
     end if;
    when JEU_TEMPO => 
            Pause <='0';
            RAZ_TP <= '0';
            Update_TP <= '1';
    if Lost = '1' then
        EF <= CHARGE_PERTE;
    elsif No_Brick = '1' then
        EF <= GAGNE;
    elsif Fin_TP = '1' then 
        Update_TP <= '0';
        EF <= JEU_RELACHE;
    end if;
    when JEU_RELACHE => 
           Pause <= '0'; 
           RAZ_TP <= '0';
           Update_TP <= '0';
     if Lost = '1' then
        EF <= CHARGE_PERTE;
    elsif No_Brick = '1' then
        EF <= GAGNE;
    elsif Pause_Rqt = '0' then 
        EF <= EN_JEU;
    end if;
    when EN_JEU => 
            Pause <= '0';
            RAZ_TP <= '1';
            Update_TP <= '0';
        if Lost = '1' then
        EF <= CHARGE_PERTE;
        elsif No_Brick = '1' then
            EF <= GAGNE;
        elsif Pause_Rqt = '1' then 
        EF <= PAUSE_TEMPO;
        end if;
   when GAGNE => 
        Brick_Win <= '1';
  when CHARGE_PERTE =>
    Pause   <= '1';
    Load_TL <= '1';
    RAZ_TP  <= '1';
    EF      <= PAUSE_TEMPO;
 when PAUSE_TEMPO =>
    Pause     <= '1';
    RAZ_TP    <= '0';
    Update_TP <= '1';

    if Fin_TP = '1' then
        Update_TP <= '0';
        EF <= PAUSE_RELACHE;
    end if;
  when PAUSE_RELACHE =>
    Pause     <= '1';
    RAZ_TP    <= '0';
    Update_TP <= '0';

    if Pause_Rqt = '0' then
        EF <= EN_PAUSE;
    end if;
   when others => null;

    end case;
 end process;


end Behavioral;
