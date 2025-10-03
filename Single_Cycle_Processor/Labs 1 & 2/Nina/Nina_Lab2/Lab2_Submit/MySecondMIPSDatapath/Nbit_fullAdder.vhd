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

entity Nbit_fullAdder is
generic(n: integer := 32);
port(
in1 	: in std_logic_vector(n-1 downto 0);
in2	: in std_logic_vector(n-1 downto 0);
i_cin	: in std_logic := '0';
sum	: out std_logic_vector(n-1 downto 0);
cout	: out std_logic);
end Nbit_fullAdder;

architecture mixed of Nbit_fullAdder is
component fullAdder is
port(
in1	: in std_logic;
in2	: in std_logic;
cin	: in std_logic;
sum	: out std_logic;
cout	: out std_logic);
end component;

signal s_carry	: std_logic_vector(n downto 0);

begin
s_carry(0) <= i_cin;
cout <= s_carry(N);

G_Nbit_fullAdder : for i in 0 to n-1 generate
fulladder_i : fullAdder port map(
in1 => in1(i),
in2 => in2(i),
cin => s_carry(i),
sum => sum(i),
cout => s_carry(i+1));
end generate G_Nbit_fullAdder;

end mixed;
