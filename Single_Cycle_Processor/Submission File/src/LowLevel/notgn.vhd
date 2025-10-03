-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- notgn.vhd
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

entity notgn is
generic(N : integer := 32);
  port(i_D         : in std_logic_vector(N-1 downto 0);
       o_O          : out std_logic_vector(N-1 downto 0));
end notgn;

architecture structural of notgn is

component invg is
    port(i_A          : in std_logic;
       o_F          : out std_logic);
  end component;

begin

  G_NBit_NOT: for i in 0 to N-1 generate
    NOTI: invg port map(
              i_A      => i_D(i),      -- All instances share the same select input.
              o_F     => o_O(i)  -- ith instance's data 0 input hooked up to ith data 0 input.
              );    end generate G_NBit_NOT;
  
end architecture structural;