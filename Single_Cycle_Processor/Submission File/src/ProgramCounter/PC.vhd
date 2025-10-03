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

entity PC is
port(
i_CLK	: in std_logic;
i_WE	: in std_logic;
i_RST	: in std_logic;
i_addy	: in std_logic_vector(31 downto 0);
o_addy	: out std_logic_vector(31 downto 0));
end PC;

architecture mixed of PC is

component Nbit_Register is
	generic (N : integer := 32);  
port(
i_CLK : in  STD_LOGIC;                 		-- Clock signal
i_RST : in  STD_LOGIC;                 		-- Reset signal
i_WE  : in  STD_LOGIC;                 		-- Write enable signal
i_D   : in  STD_LOGIC_VECTOR(N-1 downto 0);  	-- Input data (N bits)
o_Q   : out STD_LOGIC_VECTOR(N-1 downto 0));   	-- Output data (N bits)
end component;

component mux2t1_N is
	generic (N : integer := 32);
port(
i_S	: in std_logic;
i_D0	: in std_logic_vector(N-1 downto 0);
i_D1	: in std_logic_vector(N-1 downto 0);
o_O	: out std_logic_vector(N-1 downto 0));
end component;

signal s_data	: std_logic_vector(31 downto 0) := x"00400000";

begin

mux : mux2t1_N 
port map(
i_S => i_RST,
i_D0 => i_addy,
i_D1 => x"00400000",
o_O => s_data);

reg : Nbit_Register
port map(
i_CLK => i_CLK,
i_RST => '0',
i_WE => '1',
i_D => s_data,
o_Q => o_addy);

end mixed;