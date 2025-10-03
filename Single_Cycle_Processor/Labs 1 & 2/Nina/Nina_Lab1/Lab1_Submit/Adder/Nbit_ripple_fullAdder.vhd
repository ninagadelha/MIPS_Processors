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

entity fullRippleAdder is
generic(n: integer := 32);
port(
in1	: in std_logic_vector(n-1 downto 0);
in2	: in std_logic_vector(n-1 downto 0);
cin	: in std_logic;
sum	: out std_logic_vector(n-1 downto 0);
cout	: out std_logic);
end fullRippleAdder;

architecture structural of fullRippleAdder is
component fullAdder is
port(
in1	: in std_logic;
in2	: in std_logic;
cin	: in std_logic;
sum	: out std_logic;
cout	: out std_logic);
end component;

signal carry	: std_logic_vector(n downto 0);

begin

carry(0) <= cin;

G_Nbit_fullRippleAdder : for x in 0 to n-1 generate
fullRippleAdder : fullAdder port map(
in1 => in1(x),
in2 => in2(x),
cin => carry(x),
sum => sum(x),
cout => carry(x+1));
end generate G_Nbit_fullRippleAdder;

cout <= carry(n);

end structural;