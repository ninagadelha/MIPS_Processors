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
-------------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity tb_ALU_Logic is
end tb_ALU_Logic;

architecture behavior of tb_ALU_Logic is

    component ALU_Logic is
        Port (
            i_ALUOp   : in  std_logic_vector(3 downto 0);
            o_OutMUX  : out std_logic_vector(2 downto 0);
            o_SftMUX  : out std_logic;
            o_SubFlag : out std_logic;
            o_OvflEn  : out std_logic;
            o_sra     : out std_logic;
            o_sll     : out std_logic
    );
    end component;

    signal s_ALUOp   : std_logic_vector(3 downto 0) := (others => '0');
    signal s_OutMUX  : std_logic_vector(2 downto 0);
    signal s_SftMUX  : std_logic;
    signal s_SubFlag : std_logic;
    signal s_OvflEn  : std_logic;
    signal s_sra     : std_logic;
    signal s_sll     : std_logic;

begin

    UUT: ALU_Logic
        port map(
            i_ALUOp   => s_ALUOp,
            o_OutMUX  => s_OutMUX,
            o_SftMUX  => s_SftMUX,
            o_SubFlag => s_SubFlag,
            o_OvflEn  => s_OvflEn,
            o_sra     => s_sra,
            o_sll     => s_sll
        );

    -- Test all values of i_ALUOp
    test_proc: process
    begin
        for i in 0 to 15 loop
            s_ALUOp <= std_logic_vector(to_unsigned(i, 4));
            wait for 100 ns;
        end loop;
        
        -- End simulation
        wait;
    end process;

end behavior;
