-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- mux2t1.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a 2:1
-- mux using structural VHDL.
--
--
-- NOTES:
-- 2/6/25::Created.
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity mux2t1 is
  port(i_S          : in std_logic;
       i_D0         : in std_logic;
       i_D1         : in std_logic;
       o_O          : out std_logic);

end mux2t1;

architecture structural of mux2t1 is

  component mux2t1 is
    port(i_S                  : in std_logic;
         i_D0                 : in std_logic;
         i_D1                 : in std_logic;
         o_O                  : out std_logic);
  end component;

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

component invg is
    port(i_A          : in std_logic;
       o_F          : out std_logic);
  end component;

signal s_notS : std_logic;
signal s_and0 : std_logic;
signal s_and1 : std_logic;

begin

nots: invg
	port map (
		i_A => i_S,
		o_F => s_notS
	);

and0: andg2
	port map (
		i_A => s_notS,
		i_B => i_D0,
		o_F => s_and0
	);

and1: andg2
	port map (
		i_A => i_S,
		i_B => i_D1,
		o_F => s_and1
	);

or0: org2
	port map (
		i_A => s_and0,
		i_B => s_and1,
		o_F => o_O
	);

  
end architecture structural;