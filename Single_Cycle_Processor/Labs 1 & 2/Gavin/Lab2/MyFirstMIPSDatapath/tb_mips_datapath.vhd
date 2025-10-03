-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- tb_mips_datapath.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a basic
-- mips datapath
--
--
-- NOTES:
-- 2/20/25::Created.
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity tb_mips_datapath is
end tb_mips_datapath;

architecture behavior of tb_mips_datapath is

    component mips_datapath
        Port (
            i_CLK      : in  STD_LOGIC;
            i_RST      : in  STD_LOGIC;
            i_ALUSrc   : in  STD_LOGIC;
            i_nAdd_Sub : in  STD_LOGIC;
            i_RS       : in  STD_LOGIC_VECTOR(4 downto 0);
            i_RT       : in  STD_LOGIC_VECTOR(4 downto 0);
            i_RD       : in  STD_LOGIC_VECTOR(4 downto 0);
            i_Imm      : in  STD_LOGIC_VECTOR(31 downto 0);
            o_Result   : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

    signal s_CLK      : STD_LOGIC := '0';
    signal s_RST      : STD_LOGIC := '1';
    signal s_ALUSrc   : STD_LOGIC;
    signal s_nAdd_Sub : STD_LOGIC;
    signal s_RS       : STD_LOGIC_VECTOR(4 downto 0);
    signal s_RT       : STD_LOGIC_VECTOR(4 downto 0);
    signal s_RD       : STD_LOGIC_VECTOR(4 downto 0);
    signal s_Imm      : STD_LOGIC_VECTOR(31 downto 0);
    signal s_Result   : STD_LOGIC_VECTOR(31 downto 0);

begin

    DUT: mips_datapath
        port map (
            i_CLK      => s_CLK,
            i_RST      => s_RST,
            i_ALUSrc   => s_ALUSrc,
            i_nAdd_Sub => s_nAdd_Sub,
            i_RS       => s_RS,
            i_RT       => s_RT,
            i_RD       => s_RD,
            i_Imm      => s_Imm,
            o_Result   => s_Result
        );

    -- Clock Process
    P_CLK: process
    begin
        while true loop
            s_CLK <= '0';
            wait for 50 ns;
            s_CLK <= '1';
            wait for 50 ns;
        end loop;
    end process;

    -- Test Process
    P_TB: process
    begin
        -- Reset
        s_RST <= '1';
        wait for 100 ns;
        s_RST <= '0';

        -- ADDI Instructions (Load Values)
        s_ALUSrc   <= '1';
        s_nAdd_Sub <= '0';
	s_RS <= "00000";
        
        s_RD  <= "00001"; s_Imm <= X"00000001"; wait for 100 ns;  -- $1 = 1
        s_RD  <= "00010"; s_Imm <= X"00000002"; wait for 100 ns;  -- $2 = 2
        s_RD  <= "00011"; s_Imm <= X"00000003"; wait for 100 ns;  -- $3 = 3
        s_RD  <= "00100"; s_Imm <= X"00000004"; wait for 100 ns;  -- $4 = 4
	s_RD  <= "00101"; s_Imm <= X"00000005"; wait for 100 ns;  -- $5 = 5
	s_RD  <= "00110"; s_Imm <= X"00000006"; wait for 100 ns;  -- $6 = 6
	s_RD  <= "00111"; s_Imm <= X"00000007"; wait for 100 ns;  -- $7 = 7
	s_RD  <= "01000"; s_Imm <= X"00000008"; wait for 100 ns;  -- $8 = 8
	s_RD  <= "01001"; s_Imm <= X"00000009"; wait for 100 ns;  -- $9 = 9
	s_RD  <= "01010"; s_Imm <= X"0000000A"; wait for 100 ns;  -- $10 = 10
	s_Imm <= X"00000000";
        
        -- ADD and SUB Instructions
        s_ALUSrc   <= '0';
        s_RD  <= "01011"; s_RS <= "00001"; s_RT <= "00010"; s_nAdd_Sub <= '0'; wait for 100 ns;  -- $11 = $1 + $2
        s_RD  <= "01100"; s_RS <= "01011"; s_RT <= "00011"; s_nAdd_Sub <= '1'; wait for 100 ns;  -- $12 = $11 - $3
        s_RD  <= "01101"; s_RS <= "01100"; s_RT <= "00100"; s_nAdd_Sub <= '0'; wait for 100 ns;  -- $13 = $12 + $4
        s_RD  <= "01110"; s_RS <= "01101"; s_RT <= "00101"; s_nAdd_Sub <= '1'; wait for 100 ns;  -- $14 = $13 - $5
        s_RD  <= "01111"; s_RS <= "01110"; s_RT <= "00110"; s_nAdd_Sub <= '0'; wait for 100 ns;  -- $15 = $14 + $6
        s_RD  <= "10000"; s_RS <= "01111"; s_RT <= "00111"; s_nAdd_Sub <= '1'; wait for 100 ns;  -- $16 = $15 - $7
        s_RD  <= "10001"; s_RS <= "10000"; s_RT <= "01000"; s_nAdd_Sub <= '0'; wait for 100 ns;  -- $17 = $16 + $8
        s_RD  <= "10010"; s_RS <= "10001"; s_RT <= "01001"; s_nAdd_Sub <= '1'; wait for 100 ns;  -- $18 = $17 - $9
        s_RD  <= "10011"; s_RS <= "10010"; s_RT <= "01010"; s_nAdd_Sub <= '0'; wait for 100 ns;  -- $19 = $18 + $10 

	-- ADDI Negative Value
        s_ALUSrc   <= '1';
        s_RD  <= "10100"; s_RS <= "00000"; s_Imm <= X"FFFFFFDD"; wait for 100 ns;  -- $20 = -35
	s_Imm <= X"00000000";

        -- ADD a Negative value
        s_ALUSrc   <= '0';
        s_RD  <= "10101"; s_RS <= "10011"; s_RT <= "10100"; s_nAdd_Sub <= '0'; wait for 100 ns;  -- $21 = $19 + $20    
   
        wait;
    end process;

end behavior;
