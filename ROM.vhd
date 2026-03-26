library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ROM is
	generic(
		gen_w : integer:=32);
    port(
		clk : in std_logic;
		en_pc : in std_logic;
		addr: in std_logic_vector(gen_w-1 downto 0);
		data : out std_logic_vector(gen_w-1 downto 0));
end ROM;

architecture rtl of ROM is
signal internal_addr : std_logic_vector(29 downto 0);

type mem_t is array (0 to 8) of std_logic_vector(31 downto 0);
signal memory : mem_t := 
	( 0  => X"800002b7",
     1  => X"01028293",
     2  => X"0002a303",
     3  => X"800002b7",
     4  => X"00028293",
     5  => X"0062a023",
	  6  => X"fe0004e3",
     others => X"00000000");
	 

begin

internal_addr <= addr(31 downto 2);

mem_rom : process(clk)
begin

	if clk'event and clk = '1' then
		if en_pc = '1' then
			data <= memory(to_integer(unsigned(internal_addr)));
		end if;
	end if;
end process;
		
end rtl;