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

entity mysecondMIPSdatapath is
port(
path_clk	: in std_logic;
control		: in std_logic_vector(3 downto 0);
rs_addyPATH	: in std_logic_vector(4 downto 0);
rt_addyPATH	: in std_logic_vector(4 downto 0);
rd_addyPATH	: in std_logic_vector(4 downto 0);
immediate_val	: in std_logic_vector(15 downto 0);
rdVal_out	: out std_logic_vector(31 downto 0));
end mysecondMIPSdatapath;

architecture mixed of mysecondMIPSdatapath is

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

component bitWidthExtender is
port(
signVal : in std_logic := '0';
input	: in std_logic_vector(15 downto 0);
output	: out std_logic_vector(31 downto 0));
end component;

component mem is
generic(
DATA_WIDTH : natural := 32;
ADDR_WIDTH : natural := 10);
port 
	(
		clk		: in std_logic;
		addr	        : in std_logic_vector((ADDR_WIDTH-1) downto 0);
		data	        : in std_logic_vector((DATA_WIDTH-1) downto 0);
		we		: in std_logic := '1';
		q		: out std_logic_vector((DATA_WIDTH -1) downto 0)
	);
end component;

component mux2to1_N is 
generic (N : integer := 32);
port(i_S          : in std_logic;
     i_D0         : in std_logic_vector(N-1 downto 0);
     i_D1         : in std_logic_vector(N-1 downto 0);
     o_O          : out std_logic_vector(N-1 downto 0));
end component;

component Nbit_adderSub is
generic (N : integer := 32);
port(
in1		: in std_logic_vector(n-1 downto 0);
in2		: in std_logic_vector(n-1 downto 0);
immediate 	: in std_logic_vector(n-1 downto 0);
control		: in std_logic;
ALUsource	: in std_logic;
sum		: out std_logic_vector(n-1 downto 0);
cout		: out std_logic);
end component;

signal s_rsData	: std_logic_vector(31 downto 0);
signal s_rtData : std_logic_vector(31 downto 0);
signal s_rdData : std_logic_vector(31 downto 0);
signal s_Immediate : std_logic_vector(31 downto 0);
signal s_outALU : std_logic_vector(31 downto 0);
signal s_outMEM : std_logic_vector(31 downto 0);

begin

registerfile : MIPS_registerFile
port map(
clk => path_clk,
rs_address => rs_addyPATH, 
rt_address => rt_addyPATH,
rd_address => rd_addyPATH,
i_data => s_rdData,
out_rs => s_rsData,
out_rt => s_rtData);

extnder : bitWidthExtender
port map(
input => immediate_val,
output => s_Immediate);

ALU : Nbit_adderSub
port map(
in1 => s_rsData,
in2 => s_rtData,
immediate => s_Immediate,
control => control(1),
ALUsource => control(0),
sum => s_outALU);

memory : mem 
port map(
clk => path_clk,
addr => s_outALU(9 downto 0),
data => s_rtData,
we => control(3),
q => s_outMEM);

mux2to1 : mux2to1_N
port map(
i_S => control (2),
i_D0 => s_outMEM,
i_D1 => s_outALU,
o_O => s_rdData);

rdVal_out <= s_rdData;

end mixed;