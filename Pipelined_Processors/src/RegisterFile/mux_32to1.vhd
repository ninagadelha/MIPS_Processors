-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


--  mux_32to1.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a
-- 32to1 bit multiplexor
--
--
-- NOTES:
-- 2/20/25::Design created.
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity mux_32to1 is
    Port (
        i_SEL : in  STD_LOGIC_VECTOR(4 downto 0);  -- 5-bit selector
        i_IN  : in  STD_LOGIC_VECTOR(1023 downto 0); -- 32 registers times 32 bits each
        o_OUT : out STD_LOGIC_VECTOR(31 downto 0)   -- Selected 32-bit output
    );
end mux_32to1;

architecture dataflow of mux_32to1 is
begin
    -- Select one of the 32 input registers based on i_SEL
    with i_SEL select
        o_OUT <= i_IN(31 downto 0)    when "00000",
                 i_IN(63 downto 32)   when "00001",
                 i_IN(95 downto 64)   when "00010",
                 i_IN(127 downto 96)  when "00011",
                 i_IN(159 downto 128) when "00100",
                 i_IN(191 downto 160) when "00101",
                 i_IN(223 downto 192) when "00110",
                 i_IN(255 downto 224) when "00111",
                 i_IN(287 downto 256) when "01000",
                 i_IN(319 downto 288) when "01001",
                 i_IN(351 downto 320) when "01010",
                 i_IN(383 downto 352) when "01011",
                 i_IN(415 downto 384) when "01100",
                 i_IN(447 downto 416) when "01101",
                 i_IN(479 downto 448) when "01110",
                 i_IN(511 downto 480) when "01111",
                 i_IN(543 downto 512) when "10000",
                 i_IN(575 downto 544) when "10001",
                 i_IN(607 downto 576) when "10010",
                 i_IN(639 downto 608) when "10011",
                 i_IN(671 downto 640) when "10100",
                 i_IN(703 downto 672) when "10101",
                 i_IN(735 downto 704) when "10110",
                 i_IN(767 downto 736) when "10111",
                 i_IN(799 downto 768) when "11000",
                 i_IN(831 downto 800) when "11001",
                 i_IN(863 downto 832) when "11010",
                 i_IN(895 downto 864) when "11011",
                 i_IN(927 downto 896) when "11100",
                 i_IN(959 downto 928) when "11101",
                 i_IN(991 downto 960) when "11110",
                 i_IN(1023 downto 992) when "11111",
                 (others => '0')       when others;  -- Default case
end dataflow;
