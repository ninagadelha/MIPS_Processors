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

entity tb_decoder is
generic(gCLK_HPER	: time:= 50 ns);
end tb_decoder;

architecture mixed of tb_decoder is

constant cCLK_PER	: time := gCLK_HPER*2;

component decoder is
port(
enable	: in std_logic;
input	: in std_logic_vector(4 downto 0);
output	: out std_logic_vector(31 downto 0));
end component;

signal s_in	: std_logic_vector(4 downto 0);
signal s_enable	: std_logic;
signal s_out	: std_logic_vector(31 downto 0);

begin

DUTO: decoder
port map(
input => s_in,
enable => s_enable,
output => s_out);

testing: process
begin

s_enable <= '1';
s_in <= B"00001";
wait for cCLK_PER;

s_enable <= '1';
s_in <= B"10000";
wait for cCLK_PER;

s_enable <= '1';
s_in <= B"11111";
wait for cCLK_PER;

s_enable <= '1';
s_in <= B"00000";
wait for cCLK_PER;

s_enable <= '1';
s_in <= B"00011";
wait for cCLK_PER;

wait;
end process;

end mixed;