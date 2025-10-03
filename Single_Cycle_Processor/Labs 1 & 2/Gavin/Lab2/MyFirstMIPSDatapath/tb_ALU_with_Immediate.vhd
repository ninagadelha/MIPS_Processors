-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- tb_ALU_with_Immediate.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of an N-bit wide
-- ALU with immediate functionality
--
--
-- NOTES:
-- 2/20/25::Created.
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity tb_ALU_with_Immediate is
end tb_ALU_with_Immediate;

architecture behavior of tb_ALU_with_Immediate is

    component ALU_with_Immediate
        Generic (N : integer := 32);
        Port (
            i_A         : in  STD_LOGIC_VECTOR(N-1 downto 0);
            i_B         : in  STD_LOGIC_VECTOR(N-1 downto 0);
            i_Imm       : in  STD_LOGIC_VECTOR(N-1 downto 0);
            i_ALUSrc    : in  STD_LOGIC;
            i_nAdd_Sub  : in  STD_LOGIC;
            o_C         : out STD_LOGIC_VECTOR(N-1 downto 0);
            o_carry_out : out STD_LOGIC
        );
    end component;

    signal s_A         : STD_LOGIC_VECTOR(31 downto 0);
    signal s_B         : STD_LOGIC_VECTOR(31 downto 0);
    signal s_Imm       : STD_LOGIC_VECTOR(31 downto 0);
    signal s_ALUSrc    : STD_LOGIC;
    signal s_nAdd_Sub  : STD_LOGIC;
    signal s_C         : STD_LOGIC_VECTOR(31 downto 0);
    signal s_carry_out : STD_LOGIC;

begin

    DUT: ALU_with_Immediate
        generic map (N => 32)
        port map (
            i_A         => s_A,
            i_B         => s_B,
            i_Imm       => s_Imm,
            i_ALUSrc    => s_ALUSrc,
            i_nAdd_Sub  => s_nAdd_Sub,
            o_C         => s_C,
            o_carry_out => s_carry_out
        );

    -- Test Process
    P_TB: process
    begin
        -- Initialize Test
        s_A   <= X"00000005"; -- A = 5
        s_B   <= X"00000003"; -- B = 3
        s_Imm <= X"00000002"; -- Immediate = 2

        -- Test Case 1: C = A + B
        s_nAdd_Sub <= '0'; -- Addition
        s_ALUSrc   <= '0'; -- Use Register B
        wait for 50 ns;

        -- Test Case 2: C = A + Immediate
        s_ALUSrc   <= '1'; -- Use Immediate
        wait for 50 ns;

        -- Test Case 3: C = A - B
        s_nAdd_Sub <= '1'; -- Subtraction
        s_ALUSrc   <= '0'; -- Use Register B
        wait for 50 ns;

        -- Test Case 4: C = A - Immediate
        s_ALUSrc   <= '1'; -- Use Immediate
        wait for 50 ns;

        -- Finish Test
        wait;
    end process;
  
end behavior;
