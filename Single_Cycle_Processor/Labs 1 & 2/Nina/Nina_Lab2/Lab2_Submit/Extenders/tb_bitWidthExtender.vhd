-------------------------------------------------------------------------
-- Joseph Zambreno
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- tb_dffg.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a simple VHDL testbench for the
-- edge-triggered flip-flop with parallel access and reset.
--
--
-- NOTES:
-- 8/19/16 by JAZ::Design created.
-- 11/25/19 by H3:Changed name to avoid name conflict with Quartus
--          primitives.
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity tb_bitWidthExtender is
generic (gCLK_HPER : time := 50 ns);
end tb_bitWidthExtender;

architecture mixed of tb_bitWidthExtender is
constant cCLK_PER : time := gCLK_HPER*2;
constant width : integer := 32;

component bitWidthExtender is
port(
signVal	: in std_logic;
input	: in std_logic_vector(15 downto 0);
output	: out std_logic_vector(31 downto 0));
end component;

signal s_clk		: std_logic;
signal s_input		: std_logic_vector(15 downto 0);
signal s_output 	: std_logic_vector(31 downto 0);
signal s_signVal 	: std_logic;

begin
DUTO: bitWidthExtender
port map(
signVal => s_signVal,
input => s_input,
output => s_output);

clocking : process
begin

s_clk <= '0';
wait for gCLK_HPER;
s_clk <= '1';
wait for gCLK_HPER;
end process;

testCases : process
begin

s_signVal <= '0';
s_input <= "0000000000000111";
wait for cCLK_PER;

s_signVal <= '0';
s_input <= "1000000000000111";
wait for cCLK_PER;

s_signVal <= '1';
s_input <= "1000000000000111";
wait for cCLK_PER;

s_signVal <= '1';
s_input <= "0000000000000111";
wait for cCLK_PER;

s_signVal <= '1';
s_input <= "0000000000000001";
wait for cCLK_PER;

s_signVal <= '1';
s_input <= "1000000000000001";
wait for cCLK_PER;

s_signVal <= '0';
s_input <= "1000000000000001";
wait for cCLK_PER;

s_signVal <= '0';
s_input <= "0000000000000001";
wait for cCLK_PER;

wait;
end process;

end mixed;