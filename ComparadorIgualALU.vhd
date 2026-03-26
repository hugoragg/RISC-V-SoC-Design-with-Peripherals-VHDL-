library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ComparadorIgualALU is
  generic (
    n_bits : integer := 32
  );
  port (
    a, b : in std_logic_vector(n_bits - 1 downto 0);
    z    : out std_logic
  );
end ComparadorIgualALU;

architecture behavioral of ComparadorIgualALU is
begin
  z <= '1' when (a = b) else '0';
end behavioral;
