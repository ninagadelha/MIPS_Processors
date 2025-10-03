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

entity tb_mysecondMIPSdatapath is
generic (gCLK_HPER : time := 10 ns);
end tb_mysecondMIPSdatapath;

architecture mixed of tb_mysecondMIPSdatapath is
constant cCLK_PER : time := gCLK_HPER*2;
constant adder_WIDTH : integer := 32;

component mysecondMIPSdatapath is
port(
path_clk	: in std_logic;
control		: in std_logic_vector(3 downto 0);
rs_addyPATH	: in std_logic_vector(4 downto 0);
rt_addyPATH	: in std_logic_vector(4 downto 0);
rd_addyPATH	: in std_logic_vector(4 downto 0);
immediate_val	: in std_logic_vector(15 downto 0);
rdVal_out	: out std_logic_vector(31 downto 0));
end component;

signal clk : std_logic := '0';
signal reset : std_logic := '0';

signal s_clk : std_logic;
signal s_rsAddy : std_logic_vector(4 downto 0);
signal s_rtAddy : std_logic_vector(4 downto 0);
signal s_rdAddy : std_logic_vector(4 downto 0);
signal s_imm : std_logic_vector(15 downto 0);
signal s_control : std_logic_vector(3 downto 0);
signal s_rdVal : std_logic_vector(31 downto 0);

begin

DUT0: mysecondMIPSdatapath
port map(
path_clk => s_clk,
control => s_control,
rs_addyPATH => s_rsAddy,
rt_addyPATH => s_rtAddy,
rd_addyPATH => s_rdAddy,
immediate_val => s_imm,
rdVal_out => s_rdVal);

clocking : process
begin

s_clk <= '0';
wait for gCLK_HPER;
s_clk <= '1';
wait for gCLK_HPER;
end process;

testing : process
begin

s_rdAddy <= "11001";
s_rsAddy <= "00000";
s_rtAddy <= "00000";
s_imm <= "0000000000000000";
s_control <= "0101";

wait for gCLK_HPER*2;
s_rdAddy <= "11010";
s_rsAddy <= "00000";
s_rtAddy <= "00000";
s_imm <= "0000000100000000";
s_control <= "0101";


wait for gCLK_HPER*2;
s_rdAddy <= "00001";
s_rsAddy <= "11001";
s_rtAddy <= "00000";
s_imm <= "0000000000000000";
s_control <= "0001";

wait for gCLK_HPER*2;
s_rdAddy <= "00010";
s_rsAddy <= "11001";
s_rtAddy <= "00000";
s_imm <= "0000000000000001";
s_control <= "0001";

wait for gCLK_HPER*2;
s_rdAddy <= "00001";
s_rsAddy <= "00010";
s_rtAddy <= "00001";
s_imm <= "0000000000000000";
s_control <= "0100";

wait for gCLK_HPER*2;
s_rdAddy <= "00000";
s_rsAddy <= "11010";
s_rtAddy <= "00001";
s_imm <= "0000000000000000";
s_control <= "1001";

wait for gCLK_HPER*2;
s_rdAddy <= "00010";
s_rsAddy <= "11001";
s_rtAddy <= "00000";
s_imm <= "0000000000000010";
s_control <= "0001";

wait for gCLK_HPER*2;
s_rdAddy <= "00001";
s_rsAddy <= "00010";
s_rtAddy <= "00001";
s_imm <= "0000000000000000";
s_control <= "0100";

wait for gCLK_HPER*2;
s_rdAddy <= "00000";
s_rsAddy <= "11010";
s_rtAddy <= "00001";
s_imm <= "0000000000000001";
s_control <= "1001";

wait for gCLK_HPER*2;
s_rdAddy <= "00010";
s_rsAddy <= "11001";
s_rtAddy <= "00000";
s_imm <= "0000000000000011";
s_control <= "0001";

wait for gCLK_HPER*2;
s_rdAddy <= "00001";
s_rsAddy <= "00010";
s_rtAddy <= "00001";
s_imm <= "0000000000000010";
s_control <= "0100";

wait for gCLK_HPER*2;
s_rdAddy <= "00001";
s_rsAddy <= "00010";
s_rtAddy <= "00001";
s_imm <= "0000000000000000";
s_control <= "0100";

wait for gCLK_HPER*2;
s_rdAddy <= "00000";
s_rsAddy <= "11010";
s_rtAddy <= "00000";
s_imm <= "0000000000000010";
s_control <= "1001";

wait for gCLK_HPER*2;
s_rdAddy <= "00010";
s_rsAddy <= "11001";
s_rtAddy <= "00000";
s_imm <= "0000000000000100";
s_control <= "0001";

wait for gCLK_HPER*2;
s_rdAddy <= "00001";
s_rsAddy <= "00010";
s_rtAddy <= "00001";
s_imm <= "0000000000000000";
s_control <= "0100";

wait for gCLK_HPER*2;
s_rdAddy <= "00000";
s_rsAddy <= "11010";
s_rtAddy <= "00001";
s_imm <= "0000000000000011";
s_control <= "1001";

wait for gCLK_HPER*2;
s_rdAddy <= "00010";
s_rsAddy <= "11001";
s_rtAddy <= "00000";
s_imm <= "0000000000000101";
s_control <= "0001";

wait for gCLK_HPER*2;
s_rdAddy <= "00001";
s_rsAddy <= "00010";
s_rtAddy <= "00001";
s_imm <= "0000000000000000";
s_control <= "0100";

wait for gCLK_HPER*2;
s_rdAddy <= "00000";
s_rsAddy <= "11010";
s_rtAddy <= "00001";
s_imm <= "0000000000000100";
s_control <= "1001";

wait for gCLK_HPER*2;
s_rdAddy <= "00010";
s_rsAddy <= "11001";
s_rtAddy <= "00000";
s_imm <= "0000000000000110";
s_control <= "0001";

wait for gCLK_HPER*2;
s_rdAddy <= "00001";
s_rsAddy <= "00010";
s_rtAddy <= "00001";
s_imm <= "0000000000000000";
s_control <= "0100";

wait for gCLK_HPER*2;
s_rdAddy <= "11011";
s_rsAddy <= "00000";
s_rtAddy <= "00000";
s_imm <= "0000000101000000";
s_control <= "0101";

wait for gCLK_HPER*2;
s_rdAddy <= "00000";
s_rsAddy <= "11011";
s_rtAddy <= "00001";
s_imm <= "1111111111111111";
s_control <= "1001";

wait;
end process;

end mixed;