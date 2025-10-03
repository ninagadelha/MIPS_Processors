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

library IEEE;
use IEEE.std_logic_1164.all;

entity tb_nbit_flipflop is
generic (gCLK_HPER	: time := 50 ns);
end tb_nbit_flipflop;

architecture mixed of tb_nbit_flipflop is

constant cCLK_PER	: time := gCLK_HPER*2;
constant width: integer := 32;

component nbit_flipflop is
generic(n : integer := 32);
port(
i_CLKnbit	: in std_logic;
i_RSTnbit	: in std_logic;
i_WEnbit	: in std_logic;
i_Dnbit	: in std_logic_vector(n-1 downto 0);
o_Qnbit	: out std_logic_vector(n-1 downto 0));
end component;

signal i_CLK_sig	: std_logic;
signal i_RST_sig	: std_logic;
signal i_WE_sig		: std_logic;
signal i_D_sig		: std_logic_vector(width-1 downto 0);
signal o_Q_sig		: std_logic_vector(width-1 downto 0);

begin

DUTO: nbit_flipflop
generic map(n => width)
port map(
i_CLKnbit => i_CLK_sig,
i_RSTnbit => i_RST_sig,
i_WEnbit => i_WE_sig,
i_Dnbit => i_D_sig,
o_Qnbit => o_Q_sig);

clocking: process
begin

i_CLK_sig <= '0';
wait for gCLK_HPER;
i_CLK_sig <= '1';
wait for gCLK_HPER;

end process;

testing: process
begin

i_RST_sig <= '1';
i_WE_sig <= '0';
i_D_sig <= "00000000000000000000000000000111";
wait for cCLK_PER;

i_RST_sig <= '1';
i_WE_sig <= '0';
i_D_sig <= "10101010101010101010101010101010";
wait for cCLK_PER;

i_RST_sig <= '0';
i_WE_sig <= '0';
i_D_sig <= "10000000000000111000000000000001";
wait for cCLK_PER;

i_RST_sig <= '0';
i_WE_sig <= '1';
i_D_sig <= "11111111111111111111111111111000";
wait for cCLK_PER;

i_RST_sig <= '0';
i_WE_sig <= '0';
i_D_sig <= "11000000000000000000000000000001";
wait for cCLK_PER;

wait;
end process;

end mixed;
