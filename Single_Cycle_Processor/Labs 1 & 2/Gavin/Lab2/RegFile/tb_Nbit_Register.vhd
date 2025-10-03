-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


--  tb_Nbit_Register.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of n edge-triggered
-- flip-flops with parallel access and reset to create an n-bit register.
--
--
-- NOTES:
-- 2/20/25::Design created.
-------------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;

entity tb_Nbit_Register is
    generic(
        gCLK_HPER : time := 50 ns;  -- Clock half-period
        N : integer := 32           -- Register width (default 32-bit)
    );
end tb_Nbit_Register;

architecture behavior of tb_Nbit_Register is

    -- Calculate the clock period as twice the half-period
    constant cCLK_PER  : time := gCLK_HPER * 2;

    -- Component Declaration for the N-bit Register
    component Nbit_Register
        generic (N : integer);
        port (
            i_CLK : in  STD_LOGIC;
            i_RST : in  STD_LOGIC;
            i_WE  : in  STD_LOGIC;
            i_D   : in  STD_LOGIC_VECTOR(N-1 downto 0);
            o_Q   : out STD_LOGIC_VECTOR(N-1 downto 0)
        );
    end component;

    -- Temporary signals to connect to the N-bit register
    signal s_CLK, s_RST, s_WE  : std_logic;
    signal s_D, s_Q : std_logic_vector(N-1 downto 0);

begin

    -- Instantiate the DUT
    DUT: Nbit_Register
        generic map (N => N)
        port map (
            i_CLK => s_CLK,
            i_RST => s_RST,
            i_WE  => s_WE,
            i_D   => s_D,
            o_Q   => s_Q
        );

    -- Clock Process
    P_CLK: process
    begin
        s_CLK <= '0';
        wait for gCLK_HPER;
        s_CLK <= '1';
        wait for gCLK_HPER;
    end process;
  
    -- Testbench Process
    P_TB: process
    begin
        -- Reset the register
        s_RST <= '1';
        s_WE  <= '0';
        s_D   <= (others => '0');  -- Initialize input to 0
        wait for cCLK_PER;

        -- Store a test value
        s_RST <= '0';
        s_WE  <= '1';
        s_D   <= X"AAAAAAAA";  -- "101010..." 32-bit pattern
        wait for cCLK_PER;

        -- Hold value (disable writing)
        s_RST <= '0';
        s_WE  <= '0';
        s_D   <= X"55555555";  -- Should not change since WE=0
        wait for cCLK_PER;

        -- Store another value
        s_RST <= '0';
        s_WE  <= '1';
        s_D   <= X"FFFFFFFF";  -- Store all 1s
        wait for cCLK_PER;

        -- Hold value again
        s_RST <= '0';
        s_WE  <= '0';
        s_D   <= X"00000000";  -- Should not change
        wait for cCLK_PER;

        wait;
    end process;
  
end behavior;
