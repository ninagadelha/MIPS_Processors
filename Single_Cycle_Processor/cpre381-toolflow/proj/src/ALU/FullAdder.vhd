-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- FullAdder.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a full adder.
--
--
-- NOTES:
-- 2/6/25::Created.
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity FullAdder is
  port(i_X          : in std_logic;
       i_Y         : in std_logic;
       i_C         : in std_logic;
       o_S          : out std_logic;
	o_C		: out std_logic);

end FullAdder;

architecture structural of FullAdder is

component andg2 is
    port(i_A          : in std_logic;
       i_B          : in std_logic;
       o_F          : out std_logic);
  end component;

component org2 is
    port(i_A          : in std_logic;
       i_B          : in std_logic;
       o_F          : out std_logic);
  end component;

component xorg2 is
    port(i_A          : in std_logic;
       i_B          : in std_logic;
       o_F          : out std_logic);
  end component;

signal s_Z : std_logic;
signal s_and0 : std_logic;
signal s_and1 : std_logic;

begin

xor0: xorg2
	port map (
		i_A => i_X,
		i_B => i_Y,
		o_F => s_Z
	);

xor1: xorg2
	port map (
		i_A => s_Z,
		i_B => i_C,
		o_F => o_S
	);

and0: andg2
	port map (
		i_A => s_Z,
		i_B => i_C,
		o_F => s_and0
	);

and1: andg2
	port map (
		i_A => i_X,
		i_B => i_Y,
		o_F => s_and1
	);

or0: org2
	port map (
		i_A => s_and0,
		i_B => s_and1,
		o_F => o_C
	);

  
end architecture structural;