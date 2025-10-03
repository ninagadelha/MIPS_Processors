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

entity fullAdder is
port(
in1	: in std_logic;
in2	: in std_logic;
cin	: in std_logic;
sum	: out std_logic;
cout	: out std_logic);
end fullAdder;

architecture structural of fullAdder is

signal s1	: std_logic;
signal s2	: std_logic;
signal s3	: std_logic;

component xorg2
port(
i_A	: in std_logic;
i_B	: in std_logic;
o_F	: out std_logic);
end component;

component org2
port(
i_A	: in std_logic;
i_B	: in std_logic;
o_F	: out std_logic);
end component;

component andg2
port(
i_A	: in std_logic;
i_B	: in std_logic;
o_F	: out std_logic);
end component;

begin
s1 <= in1 xor in2;
sum <= s1 xor cin;
s2 <= in1 and in2;
s3 <= s1 and cin;
cout <= s2 or s3;

end structural;

