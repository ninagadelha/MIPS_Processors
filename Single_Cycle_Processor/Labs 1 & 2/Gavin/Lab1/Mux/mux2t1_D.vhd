-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- mux2t1_D.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a 2:1
-- mux using dataflow VHDL.
--
--
-- NOTES:
-- 2/6/25::Created.
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity mux2t1_D is
  port(i_S          : in std_logic;
       i_D0         : in std_logic;
       i_D1         : in std_logic;
       o_O          : out std_logic);

end mux2t1_D;

architecture dataflow of mux2t1_D is

  component mux2t1_D is
    port(i_S                  : in std_logic;
         i_D0                 : in std_logic;
         i_D1                 : in std_logic;
         o_O                  : out std_logic);
  end component;

signal s_notS : std_logic;
signal s_and0 : std_logic;
signal s_and1 : std_logic;

begin

s_notS <= not i_S;
s_and0 <= s_notS and i_D0;
s_and1 <= i_S and i_D1;
o_O <= s_and0 or s_and1;
  
end architecture dataflow;