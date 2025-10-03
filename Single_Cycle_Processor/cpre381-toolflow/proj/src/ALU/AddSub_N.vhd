-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- AddSub_N.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a
-- full adder / subtractor.
--
-- NOTES:
-- 2/8/25::Created.
-- 3/12/25::Connected overflow detection from FullAdder_N
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity AddSub_N is
  generic(N : integer := 32);
  port(
    i_A         : in  std_logic_vector(N-1 downto 0);
    i_B         : in  std_logic_vector(N-1 downto 0);
    i_nAdd_Sub  : in  std_logic;
    o_S         : out std_logic_vector(N-1 downto 0);
    o_C         : out std_logic;
    o_Overflow  : out std_logic
  );
end AddSub_N;

architecture structural of AddSub_N is

  component FullAdder_N
    generic(N : integer := 32);
    port(
      i_X        : in  std_logic_vector(N-1 downto 0);
      i_Y        : in  std_logic_vector(N-1 downto 0);
      i_C        : in  std_logic;
      o_S        : out std_logic_vector(N-1 downto 0);
      o_C        : out std_logic;
      o_Overflow : out std_logic
    );
  end component;

  component mux2t1_N is
    port(
      i_S  : in  std_logic;
      i_D0 : in  std_logic_vector(N-1 downto 0);
      i_D1 : in  std_logic_vector(N-1 downto 0);
      o_O  : out std_logic_vector(N-1 downto 0)
    );
  end component;

  component notgn is
    port(
      i_D : in  std_logic_vector(N-1 downto 0);
      o_O : out std_logic_vector(N-1 downto 0)
    );
  end component;

  signal s_notB : std_logic_vector(N-1 downto 0);
  signal s_muxB : std_logic_vector(N-1 downto 0);

begin

  -- Invert B for subtraction
  NOT_B: notgn
    port map(
      i_D => i_B,
      o_O => s_notB
    );

  -- Select B or ~B depending on Add/Sub
  MUX_B: mux2t1_N
    port map(
      i_S  => i_nAdd_Sub,
      i_D0 => i_B,
      i_D1 => s_notB,
      o_O  => s_muxB
    );

  -- Perform N-bit addition
  FA_N: FullAdder_N
    generic map (N => N)
    port map(
      i_X        => i_A,
      i_Y        => s_muxB,
      i_C        => i_nAdd_Sub,
      o_S        => o_S,
      o_C        => o_C,
      o_Overflow => o_Overflow
    );

end structural;

