-------------------------------------------------------------------------
-- Nina Gadelha
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------

-- 
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains the vhdl code to implement a fullAdder using structural VHDL
--
-- NOTES:
-- 9/5/2024 by H3::Created.
-------------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;

entity AdderSub is
	generic(n : integer := 32);
port(
input1		: in std_logic_vector(n-1 downto 0);
input2		: in std_logic_vector(n-1 downto 0);
nAdd_Sub	: in std_logic;
out_sum		: out std_logic_vector(n-1 downto 0);
out_cout	: out std_logic);
end AdderSub;

architecture strucutral of AdderSub is

component fullRippleAdder is
	generic(n : integer := 32);
port(
in1	: in std_logic_vector(n-1 downto 0);
in2	: in std_logic_vector(n-1 downto 0);
cin	: in std_logic;
sum	: out std_logic_vector(n-1 downto 0);
cout	: out std_logic);
end component;

component onescompl is
	generic(n : integer := 32);
port(
input	: in std_logic_vector(n-1 downto 0);
output	: out std_logic_vector(n-1 downto 0));
end component;

component mux2to1_n is
	generic(n : integer := 32);
port(
i_S	: in std_logic;
i_D0	: in std_logic_vector(n-1 downto 0);
i_D1	: in std_logic_vector(n-1 downto 0);
o_O	: out std_logic_vector(n-1 downto 0));
end component;

signal mux		: std_logic_vector(n-1 downto 0);
signal onescompl_s	: std_logic_vector(n-1 downto 0);

begin
onesComp: onescompl
port map(
input => input2,
output => onescompl_s);

rippleAdder: fullRippleAdder
port map(
in1 => input1,
in2 => mux,
cin => nAdd_Sub,
sum => out_sum,
cout => out_cout);

mux2to1: mux2to1_n
port map(
i_S => nAdd_Sub,
i_D0 => input2,
i_D1 => onescompl_s,
o_O => mux);

end strucutral;
