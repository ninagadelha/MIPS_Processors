-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- tb_mips_extender.vhd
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

entity tb_MIPS_Extender is
end tb_MIPS_Extender;

architecture behavior of tb_MIPS_Extender is

    component MIPS_Extender
        Port (
            i_Imm      : in  STD_LOGIC_VECTOR(15 downto 0);
            i_ExtType  : in  STD_LOGIC;
            o_Extended : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

    signal s_Imm      : STD_LOGIC_VECTOR(15 downto 0);
    signal s_ExtType  : STD_LOGIC;
    signal s_Extended : STD_LOGIC_VECTOR(31 downto 0);

begin

    DUT: MIPS_Extender
        port map (
            i_Imm      => s_Imm,
            i_ExtType  => s_ExtType,
            o_Extended => s_Extended
        );

    -- Test Process
    P_TB: process
    begin
        -- Sign extension (+)
        s_Imm     <= X"0003";
        s_ExtType <= '1';
        wait for 100 ns;

        -- Sign extension (-)
        s_Imm     <= X"FFFF";
        wait for 100 ns;

        -- Zero extension (MSB = 0)
        s_Imm     <= X"00AB";
        s_ExtType <= '0';
        wait for 100 ns;

        -- Zero extension (MSB = 1)
        s_Imm     <= X"F0F0";
        wait for 100 ns;

        wait;
    end process;

end behavior;
