-------------------------------------------------------------------------
-- Henry Duwe
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- FullAdder_N.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of an N-bit wide 2:1
-- mux using structural VHDL, generics, and generate statements.
--
--
-- NOTES:
-- 1/6/20 by H3::Created.
-- 3/12/25 Added Overflow (Gavin Bunker)
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity FullAdder_N is
  generic(N : integer := 32);
  port(
    i_X        : in  std_logic_vector(N-1 downto 0);
    i_Y        : in  std_logic_vector(N-1 downto 0);
    i_C        : in  std_logic;
    o_S        : out std_logic_vector(N-1 downto 0);
    o_C        : out std_logic;
    o_Overflow : out std_logic
  );
end FullAdder_N;

architecture structural of FullAdder_N is

  component FullAdder is
    port(
      i_X : in  std_logic;
      i_Y : in  std_logic;
      i_C : in  std_logic;
      o_S : out std_logic;
      o_C : out std_logic
    );
  end component;

  signal s_C : std_logic_vector(N downto 0);  -- Carry bits

begin

  -- Initial carry-in
  s_C(0) <= i_C;

  -- Ripple-carry full adders
  G_NBit_ADD: for i in 0 to N-1 generate
    ADDI: FullAdder
      port map(
        i_X => i_X(i),
        i_Y => i_Y(i),
        i_C => s_C(i),
        o_S => o_S(i),
        o_C => s_C(i+1)
      );
  end generate;

  -- Final carry-out
  o_C        <= s_C(N);

  -- Overflow detection
  o_Overflow <= s_C(N) xor s_C(N-1);

end structural;
