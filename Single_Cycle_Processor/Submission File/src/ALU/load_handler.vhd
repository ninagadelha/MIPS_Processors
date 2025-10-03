-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- load_handler.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a component that
-- alters the input (presumably from memory) and outputs only the desired
-- amount of bits (byte/halfword/word) with 0 or sign extension
-- NOTES:
-- 3/29/25::Created.
-------------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity load_handler is
    port (
        i_Mem  : in  std_logic_vector(31 downto 0);
        i_lb   : in  std_logic;
        i_lw   : in  std_logic;
        i_sign : in  std_logic;
        i_pt   : in  std_logic_vector(1 downto 0);
        o_Data : out std_logic_vector(31 downto 0)
    );
end load_handler;

architecture Behavioral of load_handler is
    constant s_ZERO32  : std_logic_vector(31 downto 0) := (others => '0');
begin

    process(i_Mem, i_lb, i_lw, i_sign, i_pt)
    -- Intermediate signals - used variables due to updating problems:
    variable s_byte      : std_logic_vector(7 downto 0);
    variable s_halfword  : std_logic_vector(15 downto 0);
    begin

        -- Get the portion of data desired
	if i_pt = "00" then
            s_byte := i_Mem(7 downto 0);
	    s_halfword := i_Mem(15 downto 0);
        elsif i_pt = "01" then
            s_byte := i_Mem(15 downto 8);
	    s_halfword := i_Mem(15 downto 0);
        elsif i_pt = "10" then
            s_byte := i_Mem(23 downto 16);
	    s_halfword := i_Mem(31 downto 16);
        else
            s_byte := i_Mem(31 downto 24);
	    s_halfword := i_Mem(31 downto 16);
        end if;

        -- Extend as required
        if i_lw = '1' then
            -- Load word: Pass whole word
            o_Data <= i_Mem;
        elsif i_lb = '1' then
            -- Load byte:
            if i_sign = '1' then
                -- SIGN EXTEND
                o_Data <= (31 downto 8 => s_byte(7)) & s_byte(7 downto 0);
            else
                -- ZERO EXTEND
                o_Data <= (31 downto 8 => '0') & s_byte(7 downto 0);
            end if;
        else
            -- Load halfword:
            if i_sign = '1' then
                -- SIGN EXTEND
                o_Data <= (31 downto 16 => s_halfword(15)) & s_halfword(15 downto 0);
            else
                -- ZERO EXTEND
                o_Data <= (31 downto 16 => '0') & s_halfword(15 downto 0);
            end if;
        end if;
    end process;

end Behavioral;

