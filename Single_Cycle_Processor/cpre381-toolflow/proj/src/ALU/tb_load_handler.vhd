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

entity tb_load_handler is
end tb_load_handler;

architecture behavior of tb_load_handler is

    component load_handler
        port (
            i_Mem  : in  std_logic_vector(31 downto 0);
            i_lb   : in  std_logic;
            i_lw   : in  std_logic;
            i_sign : in  std_logic;
            o_Data : out std_logic_vector(31 downto 0)
        );
    end component;

    signal s_i_Mem  : std_logic_vector(31 downto 0) := (others => '0');
    signal s_i_lb   : std_logic := '0';
    signal s_i_lw   : std_logic := '0';
    signal s_i_sign : std_logic := '0';
    signal s_o_Data : std_logic_vector(31 downto 0);

begin

    DUT: load_handler
        port map (
            i_Mem  => s_i_Mem,
            i_lb   => s_i_lb,
            i_lw   => s_i_lw,
            i_sign => s_i_sign,
            o_Data => s_o_Data
        );

    -- Test Process
    p_tb: process
    begin
        -- Test Case 1: Load Word (i_lw = '1')
        -- Expect full 32-bit pass-through.
        s_i_Mem <= x"01234567";
        s_i_lw  <= '1';
        s_i_lb  <= '0';
        s_i_sign<= '0';
        wait for 100 ns;
        
        -- Test Case 2: Load Byte with Signed Extension (i_lb = '1', i_sign = '1')
        -- Lower 8 bits = 8F, sign bit is 1 so expect FFFFFF8F.
        s_i_Mem <= x"0000008F";
        s_i_lw  <= '0';
        s_i_lb  <= '1';
        s_i_sign<= '1';
        wait for 100 ns;
        
        -- Test Case 3: Load Byte with Zero Extension (i_lb = '1', i_sign = '0')
        -- Lower 8 bits = 8F, zero-extended to 0000008F.
        s_i_Mem <= x"0000008F";
        s_i_lw  <= '0';
        s_i_lb  <= '1';
        s_i_sign<= '0';
        wait for 100 ns;
        
        -- Test Case 4: Load Halfword with Signed Extension (i_lb = '0', i_lw = '0', i_sign = '1')
        -- Lower 16 bits = F234, sign-extended to FFFFF234.
        s_i_Mem <= x"0000F234";
        s_i_lw  <= '0';
        s_i_lb  <= '0';
        s_i_sign<= '1';
        wait for 100 ns;
        
        -- Test Case 5: Load Halfword with Zero Extension (i_lb = '0', i_lw = '0', i_sign = '0')
        -- Lower 16 bits = F234, zero-extended to 0000F234.
        s_i_Mem <= x"0000F234";
        s_i_lw  <= '0';
        s_i_lb  <= '0';
        s_i_sign<= '0';
        wait for 100 ns;
        
        wait;
    end process p_tb;

end behavior;
