library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ExtensionSignoALU is
  generic (
    n_bits : integer := 32
  );
  port (
    a, b : in std_logic_vector(n_bits - 1 downto 0);
	 alu_op: in std_logic_vector(3 downto 0);
    a_ext, b_ext    : out std_logic_vector(n_bits downto 0)
  );
end ExtensionSignoALU;

architecture behavioral of ExtensionSignoALU is
begin
  
	process(alu_op, a, b)
		begin
		if alu_op="0010" then
			a_ext<=a(n_bits-1)& a(n_bits -1 downto 0);
			b_ext<=b(n_bits-1)& b(n_bits -1 downto 0);
		elsif alu_op="0000" or alu_op="1000" or alu_op="0011" then
			a_ext<='0' & a(n_bits-1 downto 0);
			b_ext<='0' & b(n_bits-1 downto 0);


		end if;
	end process;
  
  
  
end behavioral;
