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

entity Nbit_register is
generic(n : integer := 32);
port(
i_D	: in std_logic_vector(n-1 downto 0);
i_RST	: in std_logic;
i_CLK	: in std_logic;
i_WE	: in std_logic;
o_Q	: out std_logic_vector(n-1 downto 0));
end Nbit_register;

architecture mixed of Nbit_register is
component dffg is 
port(
i_CLK        : in std_logic;     
i_RST        : in std_logic;     
i_WE         : in std_logic;     
i_D          : in std_logic;     
o_Q          : out std_logic);
end component;

begin

Nbit_dffg : for i in 0 to n-1 generate
componentdffg : dffg port map(
i_CLK => i_CLK,
i_RST => i_RST,
i_WE => i_WE,
i_D => i_D(i),
o_Q => o_Q(i));
end generate Nbit_dffg;

end mixed;