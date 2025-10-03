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

entity mux32to1 is
port(
input	: in std_logic_vector(4 downto 0) := "00000";
select0	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select1	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select2	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select3	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select4	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select5	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select6	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select7	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select8	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select9	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select10	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select11	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select12	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select13	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select14	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select15	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select16	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select17	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select18	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select19	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select20	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select21	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select22	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select23	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select24	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select25	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select26	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select27	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select28	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select29	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select30	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select31	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
output		: out std_logic_vector(31 downto 0) := "00000000000000000000000000000000");

end mux32to1;

architecture dataflow of mux32to1 is

begin

with input select

output <= select31 when "11111",
	  select30 when "11110",
	  select29 when "11101",
	  select28 when "11100",
	  select27 when "11011",
	  select26 when "11010",
	  select25 when "11001",
	  select24 when "11000",
	  select23 when "10111",
	  select22 when "10110",
	  select21 when "10101",
	  select20 when "10100",
	  select19 when "10011",
	  select18 when "10010",
	  select17 when "10001",
	  select16 when "10000",
	  select15 when "01111",
	  select14 when "01110",
	  select13 when "01101",
	  select12 when "01100",
	  select11 when "01011",
	  select10 when "01010",
	  select9 when "01001",
	  select8 when "01000",
	  select7 when "00111",
	  select6 when "00110",
	  select5 when "00101",
	  select4 when "00100",
	  select3 when "00011",
	  select2 when "00010",
	  select1 when "00001",
	  select0 when "00000",
"00000000000000000000000000000000" when others;

end dataflow;
