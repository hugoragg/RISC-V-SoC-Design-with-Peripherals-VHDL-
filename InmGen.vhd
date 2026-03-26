library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity InmGen is
    Port (
        inm : in STD_LOGIC_VECTOR(31 downto 0);         
        tipo_inst : in STD_LOGIC_VECTOR(2 downto 0);      
        mask_b0 : in STD_LOGIC;                           
        ir_out : out STD_LOGIC_VECTOR(31 downto 0)           
    );
end InmGen;

architecture Behavioral of InmGen is

    
    function sign_extend(input_signal : std_logic_vector; extend_to : integer) return std_logic_vector is
        variable result : std_logic_vector(extend_to - 1 downto 0);
        variable sign_bit : std_logic_vector(extend_to - input_signal'length - 1 downto 0);
    begin
        
        sign_bit := (others => input_signal(input_signal'left));
        result := sign_bit & input_signal;  
        return result;
    end sign_extend;

begin
    process(inm, tipo_inst, mask_b0)
    begin
        case tipo_inst is
            when "000" =>  -- I-Type
                ir_out <= sign_extend(inm(31) & inm(30 downto 20), 32);
                
            when "001" =>  -- S-Type
                ir_out <= sign_extend(inm(31) & inm(30 downto 25) & inm(11 downto 7), 32);
                
            when "010" =>  -- B-Type
                ir_out <= sign_extend(inm(31) & inm(7) & inm(30 downto 25) & inm(11 downto 8) & '0', 32);
                
            when "011" =>  -- U-Type
                ir_out <= sign_extend(inm(31 downto 12) & ("000000000000"), 32);
                
            when "100" =>  -- J-Type
                ir_out <= sign_extend(inm(31) & inm(19 downto 12) & inm(20) & inm(30 downto 25) & inm(24 downto 21) & '0', 32);
                
            when others =>
                ir_out <= (others => '0');
        end case;
        
        if mask_b0 = '1' then
            ir_out(0) <= '0';
        end if;
    end process;

end Behavioral;
