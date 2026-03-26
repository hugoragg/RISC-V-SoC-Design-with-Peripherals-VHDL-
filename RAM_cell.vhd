library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

entity RAM_cell is
	generic(
		gen_w : integer:=32);
    port(
		clk: in std_logic;
		addr: in std_logic_vector(9 downto 0);
		d_in: in std_logic_vector(7 downto 0);
		we: in std_logic; -- write enable
		d_out : out std_logic_vector(7 downto 0));
	end RAM_cell;
	
architecture behavioral of RAM_cell is
type memory_cell is array (1023 downto 0) of std_logic_vector(7 downto 0);
signal memory: memory_cell;

begin

	p_write: process(addr,d_in,we,clk)
	begin
	
	if clk'event and clk = '1' then 
		if we='1' then
			memory(conv_integer(addr)) <= d_in;
		end if;
	end if;

	end process p_write;
	
	d_out <= memory(conv_integer(addr));
	
	
end behavioral;
