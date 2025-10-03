-------------------------------------------------------------------------
-- Nina Gadelha
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------

-- 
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

entity tb_AdderSub is
generic(gCLK_HPER	: time := 10 ns);
end tb_AdderSub;
architecture mixed of tb_AdderSub is

constant cCLK_PER	: time := gCLK_HPER * 2;
constant width		: integer :=32;

component AdderSub is
generic(n: integer := 32);

port(
input1	: in std_logic_vector(n-1 downto 0);
input2	: in std_logic_vector(n-1 downto 0);
addSub	: in std_logic_vector(n-1 downto 0);
out_sum	: out std_logic_vector(n-1 downto 0);
out_cout	: out std_logic);
end component;

signal CLK, reset	: std_logic :='0';

signal s_input1	: std_logic_vector(width-1 downto 0);
signal s_input2	: std_logic_vector(width-1 downto 0);
signal s_addSub	: std_logic_vector(width-1 downto 0);
signal s_outsum	: std_logic_vector(width-1 downto 0);
signal s_outcout	: std_logic;

begin
DUTO: AdderSub
generic map(n => width)
port map(
input1 => s_input1,
input2 => s_input2,
addSub => s_addSub,
out_sum => s_outsum,
out_cout => s_outcout);

testCases: process
begin

wait for gCLK_HPER/2;

s_input1 <= "00000000000000000000000000000000";
s_input2 <= "00000000000000000000000000000001";
s_addSub <= "00000000000000000000000000000001";
wait for gCLK_HPER*2;

s_input1 <= "00000000000000000000000000001111";
s_input2 <= "00000000000000000000000000000011";
s_addSub <= "00000000000000000000000000000000";
wait for gCLK_HPER*2;

wait;
end process;

end mixed;