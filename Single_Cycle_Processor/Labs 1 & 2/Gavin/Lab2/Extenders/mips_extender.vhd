-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- mips_extender.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a basic
-- 16-bit mips extender
--
--
-- NOTES:
-- 2/20/25::Created.
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity MIPS_Extender is
    Port (
        i_Imm      : in  STD_LOGIC_VECTOR(15 downto 0); -- 16-bit input
        i_ExtType  : in  STD_LOGIC;  -- 0 = Zero Extension, 1 = Sign Extension
        o_Extended : out STD_LOGIC_VECTOR(31 downto 0) -- 32-bit output
    );
end MIPS_Extender;

architecture Behavioral of MIPS_Extender is
begin
    process(i_Imm, i_ExtType)
    begin
        if i_ExtType = '1' then
            -- Sign Extension: Preserve MSB
            o_Extended <= (15 downto 0 => i_Imm(15)) & i_Imm;
        else
            -- Zero Extension: Fill upper bits with 0s
            o_Extended <= (15 downto 0 => '0') & i_Imm;
        end if;
    end process;
end Behavioral;
