-------------------------------------------------------------------------
-- Nina Gadelha
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- mux2t1_N.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: structural 2-to-1 mux
--
--
-- NOTES:
-- 9/2/2024 by H3::Created.
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use ieee.numeric_std.all;

entity mux2to1_structural is
port(
i_d0	: in std_logic;
i_d1	: in std_logic;
i_s	: in std_logic;
o_O	: out std_logic);

end mux2to1_structural;

architecture components of mux2to1_structural is

component invg
port(
i_A	: in std_logic;
o_F	: out std_logic);

end component;

component andg2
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

signal s_1	: std_logic;
signal s_2	: std_logic;
signal s_3	: std_logic;

begin

notgate:invg port map(
i_A => i_s,
o_F => s_1);

andgate:andg2 port map(
i_A => s_1,
i_B => i_d0,
o_F => s_2);

secondandgate:andg2 port map(
i_A => i_s,
i_B => i_d1,
o_F => s_3);

orgate:org2 port map(
i_A => s_3,
i_B => s_2,
o_F => o_O);

end components;

