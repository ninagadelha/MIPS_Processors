-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- ALU_with_Immediate.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of an N-bit wide
-- ALU with immediate functionality
--
--
-- NOTES:
-- 2/20/25::Created.
-- 3/12/25::Added overflow detection.
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity ALU_with_Immediate is
    Generic (N : integer := 32);
    Port (
        i_A         : in  STD_LOGIC_VECTOR(N-1 downto 0); -- First register
        i_B         : in  STD_LOGIC_VECTOR(N-1 downto 0); -- Second register
        i_Imm       : in  STD_LOGIC_VECTOR(N-1 downto 0); -- Immediate value
        i_ALUSrc    : in  STD_LOGIC; -- 0 = use B, 1 = use Immediate
        i_nAdd_Sub  : in  STD_LOGIC; -- 0 = Addition, 1 = Subtraction
        o_C         : out STD_LOGIC_VECTOR(N-1 downto 0); -- ALU result
        o_carry_out : out STD_LOGIC; -- Carry output
        o_overflow    : out STD_LOGIC -- Overflow signal
    );
end ALU_with_Immediate;

architecture structural of ALU_with_Immediate is

    component mux2t1_N
        Generic (N : integer := 32);
        Port (
            i_S  : in  STD_LOGIC;
            i_D0 : in  STD_LOGIC_VECTOR(N-1 downto 0);
            i_D1 : in  STD_LOGIC_VECTOR(N-1 downto 0);
            o_O  : out STD_LOGIC_VECTOR(N-1 downto 0)
        );
    end component;

    component AddSub_N
        Generic (N : integer := 32);
        Port (
            i_A        : in  STD_LOGIC_VECTOR(N-1 downto 0);
            i_B        : in  STD_LOGIC_VECTOR(N-1 downto 0);
            i_nAdd_Sub : in  STD_LOGIC;
            o_S        : out STD_LOGIC_VECTOR(N-1 downto 0);
            o_C        : out STD_LOGIC;
            o_Overflow : out STD_LOGIC
        );
    end component;

    signal s_B_mux_out : STD_LOGIC_VECTOR(N-1 downto 0);
    signal s_result     : STD_LOGIC_VECTOR(N-1 downto 0);
    signal s_overflow   : STD_LOGIC;

begin

    -- Select between register B and immediate
    B_MUX: mux2t1_N
        generic map (N => N)
        port map (
            i_S  => i_ALUSrc,
            i_D0 => i_B,
            i_D1 => i_Imm,
            o_O  => s_B_mux_out
        );

    -- ALU computation
    ALU_CORE: AddSub_N
        generic map (N => N)
        port map (
            i_A        => i_A,
            i_B        => s_B_mux_out,
            i_nAdd_Sub => i_nAdd_Sub,
            o_S        => s_result,
            o_C        => o_carry_out,
            o_Overflow => s_overflow
        );

    -- Output
    o_C         <= s_result;
    o_overflow  <= s_overflow;

end structural;
