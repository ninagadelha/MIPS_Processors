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

entity nbit_flipflop is
generic(n : integer := 32);
port(
i_CLKnbit	: in std_logic;
i_RSTnbit	: in std_logic;
i_WEnbit	: in std_logic;
i_Dnbit	: in std_logic_vector(n-1 downto 0);
o_Qnbit	: out std_logic_vector(n-1 downto 0));
end nbit_flipflop;

architecture structural of nbit_flipflop is
component dffg 
port(
i_CLK        : in std_logic;     -- Clock input
i_RST        : in std_logic;     -- Reset input
i_WE         : in std_logic;     -- Write enable input
i_D          : in std_logic;     -- Data value input
o_Q          : out std_logic);   -- Data value output
end component;

begin
G_Nbit_dffg : for i in 0 to n-1 generate
dffg_comp : dffg port map(
i_CLK => i_CLKnbit,
i_RST => i_RSTnbit,
i_WE => i_WEnbit,
i_D => i_Dnbit(i),
o_Q => o_Qnbit(i));
end generate G_Nbit_dffg;
end structural;