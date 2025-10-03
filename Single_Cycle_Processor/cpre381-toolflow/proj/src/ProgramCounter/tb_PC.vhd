-------------------------------------------------------------------------
-- Nina Gadelha
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------

-- 
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains the vhdl code to implement a fullAdder using structural VHDL
--
-- NOTES:
-- 9/5/2024 by H3::Created.
-------------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.ALL;

entity tb_PC is
	generic(gCLK_HPER : time := 50 ns);
end tb_PC;

architecture mixed of tb_PC is
	constant cCLK_PER : time := gCLK_HPER*2;

signal s_CLK : std_logic := '0';
signal i_WE	: std_logic;
signal i_RST	: std_logic;
signal i_addy	: std_logic_vector(31 downto 0);
signal o_output	: std_logic_vector(31 downto 0);

component PC
port(
i_CLK	: in std_logic;
i_WE	: in std_logic;
i_RST	: in std_logic;
i_addy	: in std_logic_vector(31 downto 0);
o_addy	: out std_logic_vector(31 downto 0));
end component;

begin

DUT0 : PC
port map(
i_CLK => s_CLK,
i_WE => i_WE,
i_RST => i_RST,
i_addy => i_addy,
o_addy => o_output);

clocking : process
begin

s_CLK <= '0';
wait for gCLK_HPER;
s_CLK <= '1';
wait for gCLK_HPER;
end process;

testing : process
begin

i_WE <= '1';
i_RST <= '0';
i_addy <= x"00004000";
wait for 100 ns;
end process;

end mixed;