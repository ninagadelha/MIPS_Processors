-------------------------------------------------------------------------
-- Nina Gadelha
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------

-- tb_fullAdder.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains the testbench code for a fullAdder
--
-- NOTES:
-- 9/5/2024 by H3::Created.
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_textio.all;  
library std;
use std.env.all;                
use std.textio.all;             

entity tb_mux2to1_N is
  generic(gCLK_HPER   : time := 10 ns);   
end tb_mux2to1_N;

architecture mixed of tb_mux2to1_N is

constant cCLK_PER  : time := gCLK_HPER * 2;
constant width	: integer :=16;				

component mux2to1_N is
generic(N: integer :=16);
	port(i_S	:in std_logic;
	     i_D0	:in std_logic_vector(N-1 downto 0);
	     i_D1	:in std_logic_vector(N-1 downto 0);
	     o_O	:out std_logic_vector(N-1 downto 0));
end component;

signal CLK, reset : std_logic := '0';

signal s_is	: std_logic;
signal s_d0	: std_logic_vector(width-1 downto 0);
signal s_d1	: std_logic_vector(width-1 downto 0);
signal s_oo	: std_logic_vector(width-1 downto 0);

begin

DUT0: mux2to1_N
port map(i_S => s_is,
    	 i_D0 => s_d0,
	 i_D1 => s_d1,
 	 o_O => s_oo);

TestCases: process
begin

wait for gCLK_HPER/2;

s_is <= '1';
s_d0 <= "0010000000000000";	
s_d1 <= "1101101101100111";	

wait for gCLK_HPER*2;

s_is <= '1';
s_d0 <= "0000000000000000";	
s_d1 <= "1111111111111111";	

wait for gCLK_HPER*2;

s_is <= '0';
s_d0 <= "0010001100010010";	
s_d1 <= "1101111111111111";	

wait for gCLK_HPER*2;

s_is <= '0';
s_d0 <= "0000000000000000";	
s_d1 <= "1111111111111111";	

wait;
end process;

end mixed;
