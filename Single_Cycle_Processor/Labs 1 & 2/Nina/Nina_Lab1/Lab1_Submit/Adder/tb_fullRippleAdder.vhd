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

entity tb_fullRippleAdder is
generic(gCLK_HPER	: time := 10 ns);
end tb_fullRippleAdder;

architecture mixed of tb_fullRippleAdder is

constant cCLK_PER	: time := gCLK_HPER * 2;
constant width		: integer :=32;

component fullRippleAdder is
generic(N: integer:=32);
port(
in1	: in std_logic_vector(N-1 downto 0);
in2	: in std_logic_vector(N-1 downto 0);
cin	: in std_logic := '0';
sum	: out std_logic_vector(N-1 downto 0);
cout	: out std_logic);
end component;

signal CLK, reset	: std_logic :='0';

signal s_in1	: std_logic_vector(width-1 downto 0);
signal s_in2	: std_logic_vector(width-1 downto 0);
signal s_cin	: std_logic := '0';
signal s_sum	: std_logic_vector(width-1 downto 0);
signal s_cout	: std_logic;

begin

DUT0: fullRippleAdder
generic map (N => width)
port map(
in1 => s_in1,
in2 => s_in2,
cin => s_cin,
sum => s_sum,
cout => s_cout);

TestCases: process
begin

wait for gCLK_HPER/2;

s_in1 <= "00000000000000000000000000000000";
s_in2 <= "00000000000000000000000000000001";
wait for gCLK_HPER*2;

s_in1 <= "00000000000000000000000000000001";
s_in2 <= "00000000000000000000000000000011";
wait for gCLK_HPER*2;

s_in1 <= "01000000000000000000000000000000";
s_in2 <= "01111111111111111111111111111111";

s_in1 <= "00000000000000011111111111111111";
s_in2 <= "01111111111111111111000000000001";
wait for gCLK_HPER*2;

s_in1 <= "01111111111111111111111111111111";
s_in2 <= "01111111111111111111111111111111";
wait for gCLK_HPER*2;

wait;
end process;

end mixed;


