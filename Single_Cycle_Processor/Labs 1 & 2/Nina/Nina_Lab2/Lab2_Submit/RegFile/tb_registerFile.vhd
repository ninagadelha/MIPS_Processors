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

entity tb_registerFile is
generic (gCLK_HPER	:  time := 50 ns);
end tb_registerFile;

architecture mixed of tb_registerFile is

constant cCLK_PER	: time := gCLK_HPER*2;

component registerFile is
port(
clk	: in std_logic;
reset	: in std_logic;
rd_addy	: in std_logic_vector(4 downto 0);
rs_addy	: in std_logic_vector(4 downto 0);
rt_addy	: in std_logic_vector(4 downto 0);
data	: in std_logic_vector(31 downto 0);
rt_out	: out std_logic_vector(31 downto 0);
rs_out	: out std_logic_vector(31 downto 0));
end component;

signal s_clk	: std_logic;
signal s_reset	: std_logic;
signal s_rd_addy	: std_logic_vector(4 downto 0);
signal s_rs_addy	: std_logic_vector(4 downto 0);
signal s_rt_addy	: std_logic_vector(4 downto 0);
signal s_data	: std_logic_vector(31 downto 0);
signal s_rt_out	: std_logic_vector(31 downto 0);
signal s_rs_out	: std_logic_vector(31 downto 0);

begin

DUTO: registerFile
port map(
clk => s_clk,
reset => s_reset,
rd_addy => s_rd_addy,
rs_addy => s_rs_addy,
rt_addy => s_rt_addy,
data => s_data,
rt_out => s_rt_out,
rs_out => s_rs_out);

clocking: process
begin

s_clk <= '0';
wait for gCLK_HPER;
s_clk <= '1';
wait for gCLK_HPER;
end process;

testing: process
begin

s_reset <= '0';
wait for cCLK_PER/4;

s_rd_addy <= "00100";
s_data <= "10101010101010101010101010101010";
s_reset <= '0';
wait for cCLK_PER;

s_rd_addy <= "00111";
s_data <= "00000000000000000000000000000011";
s_reset <= '0';
wait for cCLK_PER;

s_rs_addy <= "00100";
s_rt_addy <= "00111";
s_reset <= '0';
wait for cCLK_PER;

wait;

end process;
end mixed;