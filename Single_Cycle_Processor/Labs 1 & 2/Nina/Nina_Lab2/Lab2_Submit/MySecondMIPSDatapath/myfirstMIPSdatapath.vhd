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

entity myfirstMIPSdatapath is
port(
path_clk	: in std_logic;
control		: in std_logic;
ALU_source	: in std_logic;
rs_addyPATH	: in std_logic_vector(4 downto 0);
rt_addyPATH	: in std_logic_vector(4 downto 0);
rd_addyPATH	: in std_logic_vector(4 downto 0);
immediate_val	: in std_logic_vector(31 downto 0);
rdVal_out	: out std_logic_vector(31 downto 0));
end myfirstMIPSdatapath;

architecture mixed of myfirstMIPSdatapath is

component MIPS_registerFile is
port(
clk : in std_logic;
rs_address : in std_logic_vector(4 downto 0);
rt_address : in std_logic_vector(4 downto 0);
rd_address : in std_logic_vector(4 downto 0);
i_data	: in std_logic_vector(31 downto 0);
out_rs	: out std_logic_vector(31 downto 0);
out_rt	: out std_logic_vector(31 downto 0));
end component;

component Nbit_adderSub is
generic(n : integer := 32);
port(
in1		: in std_logic_vector(n-1 downto 0);
in2		: in std_logic_vector(n-1 downto 0);
immediate 	: in std_logic_vector(n-1 downto 0);
control		: in std_logic;
ALUsource	: in std_logic;
sum		: out std_logic_vector(n-1 downto 0);
cout		: out std_logic);
end component;

signal rs_data	: std_logic_vector(31 downto 0);
signal rt_data	: std_logic_vector(31 downto 0);
signal rd_data	: std_logic_vector(31 downto 0);

begin

regFile: MIPS_registerFile
port map(
clk => path_clk,
rd_address => rd_addyPATH,
rt_address => rt_addyPATH,
rs_address => rs_addyPATH,
i_data => rd_data,
out_rt => rt_data,
out_rs => rs_data);

ALU: Nbit_adderSub
port map(
in1 => rs_data,
in2 => rt_data,
immediate => immediate_val,
control => control,
ALUsource => ALU_source,
sum => rd_data);

rdVal_out <= rd_data;

end mixed;
