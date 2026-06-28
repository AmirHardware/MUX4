----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 06/27/2026 11:42:15 AM
-- Design Name: 
-- Module Name: dff_tb - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity mux4_tb is
--  Port ( );
end mux4_tb;

architecture Behavioral of mux4_tb is
constant clk_period : time := 20ns;

signal a : std_logic := '0';
signal b : std_logic := '1';
signal c   : std_logic := '0';
signal d   : std_logic := '1';
signal sel   : std_logic_vector(1 downto 0) := "00";
signal y   : std_logic ;

begin
--UUT = unit under test  /  farakhni code
    UUT:entity work.mux4
        port map(
            a => a,
            b => b,
            c => c,
            d => d, 
            sel => sel,
            y => y
          );
          
    
    process
    begin
        
        sel <= "00";
        wait for clk_period;
        sel <= "01";
        wait for clk_period;
        sel <= "10";
        wait for clk_period;
        sel <= "11";
        wait for clk_period;
        
      wait;  
      
     end process;   
       

end Behavioral;
