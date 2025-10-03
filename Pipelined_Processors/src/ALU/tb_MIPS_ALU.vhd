-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- MIPS_ALU.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a Mips ALU
--
--
-- NOTES:
-- 3/12/25::Created.
-- 3/23-27/25::Debugging.
-- 3/29/25:: Added lui support
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity tb_MIPS_ALU is
end tb_MIPS_ALU;

architecture behavior of tb_MIPS_ALU is

    component MIPS_ALU
        Port (
            i_A        : in std_logic_vector(31 downto 0);
            i_B        : in std_logic_vector(31 downto 0);
            i_Imm      : in std_logic_vector(31 downto 0);
            i_ALUSrc   : in std_logic;
            i_ALUOp    : in std_logic_vector(3 downto 0);
            i_Shamt    : in std_logic_vector(4 downto 0);
            o_Zero     : out std_logic;
            o_CarryOut : out std_logic;
            o_Ovfl     : out std_logic;
            o_Result   : out std_logic_vector(31 downto 0)
        );
    end component;

    signal i_A        : std_logic_vector(31 downto 0) := (others => '0');
    signal i_B        : std_logic_vector(31 downto 0) := (others => '0');
    signal i_Imm      : std_logic_vector(31 downto 0) := (others => '0');
    signal i_ALUSrc   : std_logic := '0';
    signal i_ALUOp    : std_logic_vector(3 downto 0) := (others => '0');
    signal i_Shamt    : std_logic_vector(4 downto 0) := (others => '0');
    signal o_Zero     : std_logic;
    signal o_CarryOut : std_logic;
    signal o_Ovfl     : std_logic;
    signal o_Result   : std_logic_vector(31 downto 0);

begin

    DUT: MIPS_ALU
	port map (
        i_A => i_A,
        i_B => i_B,
        i_Imm => i_Imm,
        i_ALUSrc => i_ALUSrc,
        i_ALUOp => i_ALUOp,
        i_Shamt => i_Shamt,
        o_Zero => o_Zero,
        o_CarryOut => o_CarryOut,
        o_Ovfl => o_Ovfl,
        o_Result => o_Result
    );

    -- Test Process
    p_tb: process
    begin
        -- Base values
        i_A <= x"0000000A";  -- 10
        i_B <= x"00000005";  -- 5
        i_Imm <= x"00000003"; -- 3
        i_Shamt <= "00010";   -- 2

        -- 0000 - add / addi
        i_ALUOp <= "0000"; i_ALUSrc <= '0'; wait for 100 ns;
        i_ALUSrc <= '1'; wait for 100 ns;

        -- 0001 - addu / addiu
        i_ALUOp <= "0001"; i_ALUSrc <= '0'; wait for 100 ns;
        i_ALUSrc <= '1'; wait for 100 ns;

        -- 0010 - sub / subi
        i_ALUOp <= "0010"; i_ALUSrc <= '0'; wait for 100 ns;
        i_ALUSrc <= '1'; wait for 100 ns;

        -- 0011 - subu / subiu
        i_ALUOp <= "0011"; i_ALUSrc <= '0'; wait for 100 ns;
        i_ALUSrc <= '1'; wait for 100 ns;

        -- 0100 - slt / slti
        i_Imm <= x"0000000F"; -- 15
        i_ALUOp <= "0100"; i_ALUSrc <= '0'; wait for 100 ns;
        i_ALUSrc <= '1'; wait for 100 ns;

        -- 0101 - and / andi
        i_Imm <= x"00000003"; -- 3
        i_ALUOp <= "0101"; i_ALUSrc <= '0'; wait for 100 ns;
        i_ALUSrc <= '1'; wait for 100 ns;

        -- 0110 - or / ori
        i_ALUOp <= "0110"; i_ALUSrc <= '0'; wait for 100 ns;
        i_ALUSrc <= '1'; wait for 100 ns;

        -- 0111 - xor / xori
        i_ALUOp <= "0111"; i_ALUSrc <= '0'; wait for 100 ns;
        i_ALUSrc <= '1'; wait for 100 ns;

        -- 1000 - nor / nori
        i_ALUOp <= "1000"; i_ALUSrc <= '0'; wait for 100 ns;
        i_ALUSrc <= '1'; wait for 100 ns;

        -- 1001 - sll
        i_A <= x"80000001";
        i_B <= x"80000001";
        i_Imm <= x"80000001";
        i_ALUOp <= "1001"; wait for 100 ns;

        -- 1010 - srl
        i_ALUOp <= "1010"; wait for 100 ns;

        -- 1011 - sra
        i_ALUOp <= "1011"; wait for 100 ns;

        -- 1100 - sllv
        i_A <= x"00000001";
        i_ALUOp <= "1100"; wait for 100 ns;

        -- 1101 - srlv
        i_ALUOp <= "1101"; wait for 100 ns;

        -- 1110 - srav
        i_ALUOp <= "1110"; wait for 100 ns;

        -- Test to trigger o_Zero (Using a "complex" operation)
	i_A <= x"FFFFFFF6";  -- (-)10
        i_B <= x"FFFFFFF6";  -- (-)10
        i_ALUOp <= "0010"; i_ALUSrc <= '0'; -- sub
	wait for 100 ns;

	-- Test to trigger o_Ovfl
	i_A <= x"7FFFFFFF";  -- Max positive signed int
	i_B <= x"00000001";  -- 1
        i_ALUOp <= "0000"; i_ALUSrc <= '0'; -- add
	wait for 100 ns;

	-- Test to triggering overflow but not outputting as part of unsigned instructions
	i_A <= x"7FFFFFFF";  -- Max positive signed int
	i_B <= x"00000001";  -- 1
        i_ALUOp <= "0001"; i_ALUSrc <= '0'; -- addu
	wait for 100 ns;

        -- 1111 - lui (load upper immediate)
        i_B <= x"0000FFFF";
        i_ALUOp <= "1111";
	wait for 100 ns;

        wait;
    end process;

end behavior;