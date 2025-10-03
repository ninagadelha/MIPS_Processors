-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- Mem_Data.vhd
-------------------------------------------------------------------------
-- Quartus Prime VHDL Template
-- Single-port RAM with single read/write address
-- DESCRIPTION: This file contains a memory implementation
--
--
-- NOTES:
-- 3/26/25::Created. Refactored template to fit High level design 
-- MIPS_Processor pin naming
-------------------------------------------------------------------------


library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Mem_Data is

	generic 
	(
		DATA_WIDTH : natural := 32;
		ADDR_WIDTH : natural := 10
	);

	port 
	(
		i_CLK		: in std_logic;
		i_Addr	        : in std_logic_vector((ADDR_WIDTH-1) downto 0);
		i_Data	        : in std_logic_vector((DATA_WIDTH-1) downto 0);
		i_Wr  		: in std_logic := '1';
		o_Data		: out std_logic_vector((DATA_WIDTH -1) downto 0)
	);

end Mem_Data;

architecture rtl of Mem_Data is

	-- Build a 2-D array type for the RAM
	subtype word_t is std_logic_vector((DATA_WIDTH-1) downto 0);
	type memory_t is array(2**ADDR_WIDTH-1 downto 0) of word_t;

	-- Declare the RAM signal and specify a default value.	Quartus Prime
	-- will load the provided memory initialization file (.mif).
	signal ram : memory_t;

begin

	process(i_CLK)
	begin
	if(rising_edge(i_CLK)) then
		if(i_Wr = '1') then
			ram(to_integer(unsigned(i_Addr))) <= i_Data;
		end if;
	end if;
	end process;

	o_Data <= ram(to_integer(unsigned(i_Addr)));

end rtl;
