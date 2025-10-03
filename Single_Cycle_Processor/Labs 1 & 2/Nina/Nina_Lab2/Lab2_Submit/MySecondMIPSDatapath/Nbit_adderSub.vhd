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

--fix AdderSub (need more signals to tie)

library IEEE;
use IEEE.std_logic_1164.all;

entity Nbit_adderSub is
generic (n : integer := 32);
port(
in1		: in std_logic_vector(n-1 downto 0);
in2		: in std_logic_vector(n-1 downto 0);
immediate 	: in std_logic_vector(n-1 downto 0);
control		: in std_logic;
ALUsource	: in std_logic;
sum		: out std_logic_vector(n-1 downto 0);
cout		: out std_logic);
end Nbit_adderSub;

architecture mixed of Nbit_adderSub is

component Nbit_fullAdder is
generic (n : integer := 32);
port(
in1 	: in std_logic_vector(n-1 downto 0);
in2	: in std_logic_vector(n-1 downto 0);
i_cin	: in std_logic := '0';
sum	: out std_logic_vector(n-1 downto 0);
cout	: out std_logic);
end component;

component Nbit_onesCompl is
generic (n : integer := 32);
port(
input	: in std_logic_vector(N-1 downto 0);
output	: out std_logic_vector(N-1 downto 0));
end component;

component mux2to1_N is
generic (n : integer := 32);
port(
i_S          : in std_logic;
i_D0         : in std_logic_vector(N-1 downto 0);
i_D1         : in std_logic_vector(N-1 downto 0);
o_O          : out std_logic_vector(N-1 downto 0));
end component;

signal s_cout : std_logic_vector(n-1 downto 0);
signal s_control : std_logic_vector(n-1 downto 0);
signal s_rand : std_logic_vector(n-1 downto 0);
signal s_out : std_logic_vector(n-1 downto 0);
signal s_val : std_logic_vector(n-1 downto 0);

begin

s_control <= (others => control);

Imm : mux2to1_N port map(
i_S => ALUsource,
i_D0 => s_out,
i_D1 => immediate,
o_O => s_val);

subbing : Nbit_onesCompl port map(
input => in2,		--in2, in1
output => s_rand);	--s_rand

mux : mux2to1_N port map(
i_S => control,
i_D0 => in2,
i_D1 => s_rand,
o_O => s_out);

adding : Nbit_fullAdder port map(
in1 => in1,
in2 => s_val,
i_cin => control,
sum => sum,
cout => cout);

end mixed;
