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

entity tb_mux32to1 is
generic (gCLK_HPER	: time := 50 ns);
end tb_mux32to1;

architecture mixed of tb_mux32to1 is

constant cCLK_PER : time := gCLK_HPER*2;

component mux32to1 is
port(
input	: in std_logic_vector(4 downto 0);
select0	: in std_logic_vector(31 downto 0);
select1	: in std_logic_vector(31 downto 0);
select2	: in std_logic_vector(31 downto 0);
select3	: in std_logic_vector(31 downto 0);
select4	: in std_logic_vector(31 downto 0);
select5	: in std_logic_vector(31 downto 0);
select6	: in std_logic_vector(31 downto 0);
select7	: in std_logic_vector(31 downto 0);
select8	: in std_logic_vector(31 downto 0);
select9	: in std_logic_vector(31 downto 0);
select10	: in std_logic_vector(31 downto 0);
select11	: in std_logic_vector(31 downto 0);
select12	: in std_logic_vector(31 downto 0);
select13	: in std_logic_vector(31 downto 0);
select14	: in std_logic_vector(31 downto 0);
select15	: in std_logic_vector(31 downto 0);
select16	: in std_logic_vector(31 downto 0);
select17	: in std_logic_vector(31 downto 0);
select18	: in std_logic_vector(31 downto 0);
select19	: in std_logic_vector(31 downto 0);
select20	: in std_logic_vector(31 downto 0);
select21	: in std_logic_vector(31 downto 0);
select22	: in std_logic_vector(31 downto 0);
select23	: in std_logic_vector(31 downto 0);
select24	: in std_logic_vector(31 downto 0);
select25	: in std_logic_vector(31 downto 0);
select26	: in std_logic_vector(31 downto 0);
select27	: in std_logic_vector(31 downto 0);
select28	: in std_logic_vector(31 downto 0);
select29	: in std_logic_vector(31 downto 0);
select30	: in std_logic_vector(31 downto 0);
select31	: in std_logic_vector(31 downto 0);
output		: out std_logic_vector(31 downto 0));
end component;

signal clk	: std_logic;
signal s_out	: std_logic_vector(31 downto 0);
signal s_in	: std_logic_vector(4 downto 0);
signal s_select0	:std_logic_vector(31 downto 0);
signal s_select1	:std_logic_vector(31 downto 0);
signal s_select2	:std_logic_vector(31 downto 0);
signal s_select3	:std_logic_vector(31 downto 0);
signal s_select4	:std_logic_vector(31 downto 0);
signal s_select5	:std_logic_vector(31 downto 0);
signal s_select6	:std_logic_vector(31 downto 0);
signal s_select7	:std_logic_vector(31 downto 0);
signal s_select8	:std_logic_vector(31 downto 0);
signal s_select9	:std_logic_vector(31 downto 0);
signal s_select10	:std_logic_vector(31 downto 0);
signal s_select11	:std_logic_vector(31 downto 0);
signal s_select12	:std_logic_vector(31 downto 0);
signal s_select13	:std_logic_vector(31 downto 0);
signal s_select14	:std_logic_vector(31 downto 0);
signal s_select15	:std_logic_vector(31 downto 0);
signal s_select16	:std_logic_vector(31 downto 0);
signal s_select17	:std_logic_vector(31 downto 0);
signal s_select18	:std_logic_vector(31 downto 0);
signal s_select19	:std_logic_vector(31 downto 0);
signal s_select20	:std_logic_vector(31 downto 0);
signal s_select21	:std_logic_vector(31 downto 0);
signal s_select22	:std_logic_vector(31 downto 0);
signal s_select23	:std_logic_vector(31 downto 0);
signal s_select24	:std_logic_vector(31 downto 0);
signal s_select25	:std_logic_vector(31 downto 0);
signal s_select26	:std_logic_vector(31 downto 0);
signal s_select27	:std_logic_vector(31 downto 0);
signal s_select28	:std_logic_vector(31 downto 0);
signal s_select29	:std_logic_vector(31 downto 0);
signal s_select30	:std_logic_vector(31 downto 0);
signal s_select31	:std_logic_vector(31 downto 0);

begin
DUTO : mux32to1
port map(
input => s_in,
output => s_out,
select0 => s_select0,
select1 => s_select1,
select2 => s_select2,
select3 => s_select3,
select4 => s_select4,
select5 => s_select5,
select6 => s_select6,
select7 => s_select7,
select8 => s_select8,
select9 => s_select9,
select10 => s_select10,
select11 => s_select11,
select12 => s_select12,
select13 => s_select13,
select14 => s_select14,
select15 => s_select15,
select16 => s_select16,
select17 => s_select17,
select18 => s_select18,
select19 => s_select19,
select20 => s_select20,
select21 => s_select21,
select22 => s_select22,
select23 => s_select23,
select24 => s_select24,
select25 => s_select25,
select26 => s_select26,
select27 => s_select27,
select28 => s_select28,
select29 => s_select29,
select30 => s_select30,
select31 => s_select31);

clocking: process
begin

clk <= '0';
wait for gCLK_HPER;
clk <= '1';
wait for gCLK_HPER;
end process;

testing : process
begin

s_in <= "00000";
s_select0 <= "00111111111111111111111111111100";
s_select17 <= "11111111111111110000000000000000";
s_select31 <= "10101010101010101010101010101010";

wait for cCLK_PER;

s_in <= "11111";

wait for cCLK_PER;

s_in <= "00111";

wait;
end process;

end mixed;
