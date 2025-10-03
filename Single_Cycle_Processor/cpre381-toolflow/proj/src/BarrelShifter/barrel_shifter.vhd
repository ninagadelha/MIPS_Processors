------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------

-- barrel_shifter.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a barrel
-- shifter
--
-- NOTES:
-- 03/06/25::Created.
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity barrel_shifter is
    Port (
        i_A     : in  std_logic_vector(31 downto 0);
        i_Shamt : in  std_logic_vector(4 downto 0);
        i_Arith : in  std_logic;  -- '1' for arithmetic shift (do not set to 1 for left shift)
        i_Left  : in  std_logic;  -- '1' for left shift, '0' for right shift
        o_Y     : out std_logic_vector(31 downto 0)
    );
end barrel_shifter;

architecture structural of barrel_shifter is

    component mux2t1 is
        port (
            i_S  : in  std_logic;
            i_D0 : in  std_logic;
            i_D1 : in  std_logic;
            o_O  : out std_logic
        );
    end component;

    function reverse_vector(v: std_logic_vector) return std_logic_vector is
        variable result: std_logic_vector(v'range);
    begin
        for i in v'range loop
            result(i) := v(v'high - i + v'low);
        end loop;
        return result;
    end function;

    signal s_input : std_logic_vector(32 downto 0);
    signal s_stage0, s_stage1, s_stage2, s_stage3, s_stage4 : std_logic_vector(63 downto 0);

    signal fill_bit : std_logic;

begin

    s_input(31 downto 0) <= reverse_vector(i_A) when i_Left = '1' else i_A;
    s_input(32) <= '0';
    fill_bit <= s_input(31) when (i_Arith = '1' and i_Left = '0') else '0';

    -- Stage 0: shift by 1
    gen_stage0: for i in 0 to 31 generate
        signal shifted : std_logic;
    begin
        shifted <= s_input(i+1) when (i < 31) else fill_bit;
        mux_stage0: mux2t1
            port map (
                i_S  => i_Shamt(0),
                i_D0 => s_input(i),
                i_D1 => shifted,
                o_O  => s_stage0(i)
            );
    end generate;

    -- Stage 1: shift by 2
    gen_stage1: for i in 0 to 31 generate
        signal shifted : std_logic;
    begin
        shifted <= s_stage0(i+2) when (i < 30) else fill_bit;
        mux_stage1: mux2t1
            port map (
                i_S  => i_Shamt(1),
                i_D0 => s_stage0(i),
                i_D1 => shifted,
                o_O  => s_stage1(i)
            );
    end generate;

    -- Stage 2: shift by 4
    gen_stage2: for i in 0 to 31 generate
        signal shifted : std_logic;
    begin
        shifted <= s_stage1(i+4) when (i < 28) else fill_bit;
        mux_stage2: mux2t1
            port map (
                i_S  => i_Shamt(2),
                i_D0 => s_stage1(i),
                i_D1 => shifted,
                o_O  => s_stage2(i)
            );
    end generate;

    -- Stage 3: shift by 8
    gen_stage3: for i in 0 to 31 generate
        signal shifted : std_logic;
    begin
        shifted <= s_stage2(i+8) when (i < 24) else fill_bit;
        mux_stage3: mux2t1
            port map (
                i_S  => i_Shamt(3),
                i_D0 => s_stage2(i),
                i_D1 => shifted,
                o_O  => s_stage3(i)
            );
    end generate;

    -- Stage 4: shift by 16
    gen_stage4: for i in 0 to 31 generate
        signal shifted : std_logic;
    begin
        shifted <= s_stage3(i+16) when (i < 16) else fill_bit;
        mux_stage4: mux2t1
            port map (
                i_S  => i_Shamt(4),
                i_D0 => s_stage3(i),
                i_D1 => shifted,
                o_O  => s_stage4(i)
            );
    end generate;

    o_Y <= reverse_vector(s_stage4(31 downto 0)) when i_Left = '1' else s_stage4(31 downto 0);

end structural;

