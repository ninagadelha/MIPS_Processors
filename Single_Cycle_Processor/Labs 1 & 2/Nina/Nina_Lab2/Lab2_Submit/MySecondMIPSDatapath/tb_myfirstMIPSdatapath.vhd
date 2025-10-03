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
use IEEE.std_logic_textio.all; 
library std;
use std.textio.all; 

entity tb_myfirstMIPSdatapath is
generic (gCLK_HPER : time := 10 ns);
end tb_myfirstMIPSdatapath;

architecture mixed of tb_myfirstMIPSdatapath is
constant cCLK_PER : time := gCLK_HPER*2;
constant c_width : integer := 32;

component myfirstMIPSdatapath is
port(
path_clk	: in std_logic;
control		: in std_logic;
ALU_source	: in std_logic;
rs_addyPATH	: in std_logic_vector(4 downto 0);
rt_addyPATH	: in std_logic_vector(4 downto 0);
rd_addyPATH	: in std_logic_vector(4 downto 0);
immediate_val	: in std_logic_vector(31 downto 0);
rdVal_out	: out std_logic_vector(31 downto 0));
end component;

signal CLK : std_logic := '0';
signal reset : std_logic := '0';

signal s_rsAddy : std_logic_vector(4 downto 0);
signal s_rtAddy : std_logic_vector(4 downto 0);
signal s_rdAddy : std_logic_vector(4 downto 0);
signal s_immediate : std_logic_vector(31 downto 0);
signal s_rdOutput : std_logic_vector(31 downto 0);
signal s_ALU : std_logic;
signal s_control : std_logic;
signal s_CLK : std_logic;

begin
DUT0: myfirstMIPSdatapath
port map(
path_clk => s_CLK,
control => s_control,
ALU_source => s_ALU,
rs_addyPATH => s_rsAddy,
rt_addyPATH => s_rtAddy,
rd_addyPATH => s_rdAddy,
immediate_val => s_immediate,
rdVal_out => s_rdOutput);

clocking : process
begin

s_CLK <= '0';
wait for gCLK_HPER;
s_CLK <= '1';
wait for gCLK_HPER;

end process;


testBench : process
begin

wait for gCLK_HPER/2;
s_ALU <= '1';
s_rdAddy <= "00001";
s_rsAddy <= "00000";
s_rtAddy <= "00000";
s_immediate <= "00000000000000000000000000000001";
s_control <= '0';
wait for gCLK_HPER*2;

s_ALU <= '1';
s_rdAddy <= "00010";
s_rsAddy <= "00000";
s_rtAddy <= "00000";
s_immediate <= "00000000000000000000000000000010";
s_control <= '0';
wait for gCLK_HPER*2;

s_ALU <= '1';
s_rdAddy <= "00011";
s_rsAddy <= "00000";
s_rtAddy <= "00000";
s_immediate <= "00000000000000000000000000000011";
s_control <= '0';
wait for gCLK_HPER*2;

s_ALU <= '1';
s_rdAddy <= "00100";
s_rsAddy <= "00000";
s_rtAddy <= "00000";
s_immediate <= "00000000000000000000000000000100";
s_control <= '0';
wait for gCLK_HPER*2;

s_ALU <= '1';
s_rdAddy <= "00101";
s_rsAddy <= "00000";
s_rtAddy <= "00000";
s_immediate <= "00000000000000000000000000000101";
s_control <= '0';
wait for gCLK_HPER*2;

s_ALU <= '1';
s_rdAddy <= "00110";
s_rsAddy <= "00000";
s_rtAddy <= "00000";
s_immediate <= "00000000000000000000000000000110";
s_control <= '0';
wait for gCLK_HPER*2;

s_ALU <= '1';
s_rdAddy <= "00111";
s_rsAddy <= "00000";
s_rtAddy <= "00000";
s_immediate <= "00000000000000000000000000000111";
s_control <= '0';
wait for gCLK_HPER*2;

s_ALU <= '1';
s_rdAddy <= "01000";
s_rsAddy <= "00000";
s_rtAddy <= "00000";
s_immediate <= "00000000000000000000000000001000";
s_control <= '0';
wait for gCLK_HPER*2;

s_ALU <= '1';
s_rdAddy <= "01001";
s_rsAddy <= "00000";
s_rtAddy <= "00000";
s_immediate <= "00000000000000000000000000001001";
s_control <= '0';
wait for gCLK_HPER*2;

s_ALU <= '1';
s_rdAddy <= "01010";
s_rsAddy <= "00000";
s_rtAddy <= "00000";
s_immediate <= "00000000000000000000000000001010";
s_control <= '0';
wait for gCLK_HPER*2;



s_ALU <= '0';
s_rdAddy <= "01011";
s_rsAddy <= "00001";
s_rtAddy <= "00010";
s_immediate <= "00000000000000000000000000000000";
s_control <= '0';
wait for gCLK_HPER*2;


s_ALU <= '0';
s_rdAddy <= "01100";
s_rsAddy <= "01011";
s_rtAddy <= "00011";
s_immediate <= "00000000000000000000000000000000";
s_control <= '1';
wait for gCLK_HPER*2;


s_ALU <= '0';
s_rdAddy <= "01101";
s_rsAddy <= "01100";
s_rtAddy <= "00100";
s_control <= '0';
wait for gCLK_HPER*2;


s_ALU <= '0';
s_rdAddy <= "01110";
s_rsAddy <= "01101";
s_rtAddy <= "00101";
s_control <= '1';
wait for gCLK_HPER*2;

s_ALU <= '0';
s_rdAddy <= "01111";
s_rsAddy <= "01110";
s_rtAddy <= "00110";
s_control <= '0';
wait for gCLK_HPER*2;

s_ALU <= '0';
s_rdAddy <= "10000";
s_rsAddy <= "01111";
s_rtAddy <= "00111";
s_control <= '1';
wait for gCLK_HPER*2;


s_rdAddy <= "10001";
s_rsAddy <= "10000";
s_rtAddy <= "01000";
s_control <= '0';
wait for gCLK_HPER*2;

s_rdAddy <= "10010";
s_rsAddy <= "10001";
s_rtAddy <= "01001";
s_control <= '1';
wait for gCLK_HPER*2;

s_rdAddy <= "10011";
s_rsAddy <= "10010";
s_rtAddy <= "01010";
s_control <= '0';
wait for gCLK_HPER*2;


s_ALU <= '1';
s_rdAddy <= "10100";
s_rsAddy <= "00000";
s_rtAddy <= "00000";
s_immediate <= X"FFFFFFDD";
s_control <= '0';
wait for gCLK_HPER*2;

s_ALU <= '0';
s_rdAddy <= "10101";
s_rsAddy <= "10011";
s_rtAddy <= "10100";
s_immediate <= X"00000000";
s_control <= '0';
wait for gCLK_HPER*2;

wait;
end process;

end mixed;
