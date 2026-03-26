library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ComparadorALU is
port (
signo: in std_logic;
lt: out std_logic;
ge: out std_logic
);
end ComparadorALU;

architecture behavioral of ComparadorALU is
signal intermedio: std_logic;
begin

intermedio<='1' when signo='1' else '0';
lt<=intermedio;
ge<=not(intermedio);
end behavioral;