------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------

-- ALU_Logic.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a MIPS ALU Logic control circuit
--
--
-- NOTES:
-- 03/12/25::Created.
-- 3/29/25::o_lui added
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity ALU_Logic is
    port (
        i_ALUOp   : in  std_logic_vector(3 downto 0);
        o_OutMUX  : out std_logic_vector(2 downto 0);
        o_SftMUX  : out std_logic;
        o_SubFlag : out std_logic;
        o_OvflEn  : out std_logic;
        o_sra     : out std_logic;
        o_sll     : out std_logic;
        o_lui     : out std_logic
    );
end ALU_Logic;

architecture Behavioral of ALU_Logic is
begin

    -- o_OutMUX assignments
    with i_ALUOp select
        o_OutMUX <= "000" when "0000" | "0001" | "0010" | "0011",
                     "001" when "0100",
                     "010" when "0101",
                     "011" when "0110",
                     "100" when "0111",
                     "101" when "1000",
                     "110" when "1001" | "1010" | "1011" | "1100" | "1101" | "1110" | "1111",
                     "000" when others;

    -- o_SftMUX assignments
    with i_ALUOp select
        o_SftMUX <= '0' when "1001" | "1010" | "1011",
                     '1' when "1100" | "1101" | "1110",
                     '0' when others;

    -- o_SubFlag assignments
    with i_ALUOp select
        o_SubFlag <= '0' when "0000" | "0001",
                      '1' when "0010" | "0011" | "0100",
                      '0' when others;

    -- o_OvflEn assignments
    with i_ALUOp select
        o_OvflEn <= '1' when "0000" | "0010",
                     '0' when others;

    -- o_sra assignments
    with i_ALUOp select
        o_sra <= '1' when "1011" | "1110",
                  '0' when "1010" | "1101",
                  '0' when others;

    -- o_sll assignments
    with i_ALUOp select
        o_sll <= '1' when "1001" | "1100" | "1111",
                  '0' when "1010" | "1011" | "1101" | "1110",
                  '0' when others;

    -- o_lui assignments
    with i_ALUOp select
        o_lui <= '1' when "1111",
                  '0' when others;

end Behavioral;

