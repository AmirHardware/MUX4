----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/14/2026 04:49:52 PM
-- Design Name: 
-- Module Name: ex8 - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity mux4 is
    port (
                a : in std_logic;
                b : in std_logic;
                c : in std_logic;
                d : in std_logic;
                sel   : in std_logic_vector(1 downto 0);
                y      : out std_logic
            );
end mux4;

architecture Behavioral of mux4 is

begin
        process(a,b,c,d,sel) 
        begin
            case sel is 
                when "00" =>
                 y<= a;
                when "01" =>
                y<=b;
                when "10"=>
                y<=c;
                when "11"=>
                y<=d;
                when others => y<='0';
                
             end case;   
         end process;
         
end Behavioral;
