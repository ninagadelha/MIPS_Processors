-------------------------------------------------------------------------
-- Joseph Zambreno
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- tb_dffg.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a simple VHDL testbench for the
-- edge-triggered flip-flop with parallel access and reset.
--
--
-- NOTES:
-- 8/19/16 by JAZ::Design created.
-- 11/25/19 by H3:Changed name to avoid name conflict with Quartus
--          primitives.
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity registerFile is
port(
clk	: in std_logic;
reset	: in std_logic;
rd_addy	: in std_logic_vector(4 downto 0);
rs_addy	: in std_logic_vector(4 downto 0);
rt_addy	: in std_logic_vector(4 downto 0);
data	: in std_logic_vector(31 downto 0);
rt_out	: out std_logic_vector(31 downto 0);
rs_out	: out std_logic_vector(31 downto 0));
end registerFile;

architecture mixed of registerFile is

component mux32to1 is
port(
input	: in std_logic_vector(4 downto 0) := "00000";
select0	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select1	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select2	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select3	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select4	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select5	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select6	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select7	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select8	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select9	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select10	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select11	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select12	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select13	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select14	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select15	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select16	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select17	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select18	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select19	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select20	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select21	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select22	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select23	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select24	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select25	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select26	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select27	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select28	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select29	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select30	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
select31	: in std_logic_vector(31 downto 0) := "00000000000000000000000000000000";
output		: out std_logic_vector(31 downto 0) := "00000000000000000000000000000000");
end component;

component nbit_flipflop is
generic(n : integer := 32);
port(
i_CLKnbit	: in std_logic;
i_RSTnbit	: in std_logic;
i_WEnbit	: in std_logic;
i_Dnbit	: in std_logic_vector(n-1 downto 0);
o_Qnbit	: out std_logic_vector(n-1 downto 0));
end component;

component dffg is
port(
i_CLK        : in std_logic;     -- Clock input
i_RST        : in std_logic;     -- Reset input
i_WE         : in std_logic;     -- Write enable input
i_D          : in std_logic;     -- Data value input
o_Q          : out std_logic);   -- Data value output
end component;

component decoder is 
port(
enable	: in std_logic;
input	: in std_logic_vector(4 downto 0);
output	: out std_logic_vector(31 downto 0));
end component;

signal rd_output_sig	: std_logic_vector(31 downto 0);
type Sbuxmux is array (31 downto 0) of std_logic_vector(31 downto 0);
signal bus_s: Sbuxmux;

begin

customDecoder: decoder
port map(
enable => '1',
input => rd_addy,
output => rd_output_sig);

customMux_rs: mux32to1
port map(
input => rs_addy,
output => rs_out,
select0 => bus_s(0),
select1 => bus_s(1),
select2 => bus_s(2),
select3 => bus_s(3),
select4 => bus_s(4),
select5 => bus_s(5),
select6 => bus_s(6),
select7 => bus_s(7),
select8 => bus_s(8),
select9 => bus_s(9),
select10 => bus_s(10),
select11 => bus_s(11),
select12 => bus_s(12),
select13 => bus_s(13),
select14 => bus_s(14),
select15 => bus_s(15),
select16 => bus_s(16),
select17 => bus_s(17),
select18 => bus_s(18),
select19 => bus_s(19),
select20 => bus_s(20),
select21 => bus_s(21),
select22 => bus_s(22),
select23 => bus_s(23),
select24 => bus_s(24),
select25 => bus_s(25),
select26 => bus_s(26),
select27 => bus_s(27),
select28 => bus_s(28),
select29 => bus_s(29),
select30 => bus_s(30),
select31 => bus_s(31));

customMux_rt: mux32to1
port map(
input => rt_addy,
output => rt_out,
select0 => bus_s(0),
select1 => bus_s(1),
select2 => bus_s(2),
select3 => bus_s(3),
select4 => bus_s(4),
select5 => bus_s(5),
select6 => bus_s(6),
select7 => bus_s(7),
select8 => bus_s(8),
select9 => bus_s(9),
select10 => bus_s(10),
select11 => bus_s(11),
select12 => bus_s(12),
select13 => bus_s(13),
select14 => bus_s(14),
select15 => bus_s(15),
select16 => bus_s(16),
select17 => bus_s(17),
select18 => bus_s(18),
select19 => bus_s(19),
select20 => bus_s(20),
select21 => bus_s(21),
select22 => bus_s(22),
select23 => bus_s(23),
select24 => bus_s(24),
select25 => bus_s(25),
select26 => bus_s(26),
select27 => bus_s(27),
select28 => bus_s(28),
select29 => bus_s(29),
select30 => bus_s(30),
select31 => bus_s(31));


registerFile: nbit_flipflop
port map(
i_CLKnbit => clk,
i_RSTnbit => '1',
i_WEnbit => '0',
i_Dnbit => "00000000000000000000000000000000",
o_Qnbit => bus_s(0));

nbit_dffg: for i in 0 to 31 generate
reg: nbit_flipflop
port map(
i_CLKnbit => clk,
i_RSTnbit => reset,
i_WEnbit => rd_output_sig(i),
i_Dnbit => data,
o_Qnbit => bus_s(i));

end generate nbit_dffg;
end mixed;