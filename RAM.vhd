library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity RAM is
	generic(
		gen_w : integer:=32);
    port(
		clk : in std_logic;
		addr: in std_logic_vector(11 downto 0);
		din: in std_logic_vector(gen_w -1 downto 0);
		tipo_acc: in std_logic_vector(1 downto 0);
		l_u: in std_logic;
		we_ram: in std_logic;
		d_out : out std_logic_vector(gen_w -1 downto 0));
end RAM;

architecture behavioral of RAM is
signal b0,b1,b2,b3: std_logic_vector(7 downto 0);
signal d_in1,d_in2,d_in3: std_logic_vector(7 downto 0);
signal we0,we1,we2,we3: std_logic;
signal we_b : std_logic_vector(3 downto 0);
signal we_h : std_logic_vector(1 downto 0);
signal we_w: std_logic;
signal s_med: std_logic_vector(15 downto 0);


signal nul : std_logic_vector(gen_w-9 downto 0);
signal nulm : std_logic_vector(gen_w-17 downto 0);

signal extsig0_byte : std_logic_vector(gen_w-9 downto 0);
signal extsig1_byte : std_logic_vector(gen_w-9 downto 0);
signal extsig2_byte : std_logic_vector(gen_w-9 downto 0);
signal extsig3_byte : std_logic_vector(gen_w-9 downto 0);
signal extsig0_med : std_logic_vector(gen_w-17 downto 0);
signal extsig1_med : std_logic_vector(gen_w-17 downto 0);


begin

---- DECODER: escritura

p_decoder : process(tipo_acc,we_ram,addr)
begin

	we_b <= (others => '0');
	we_h <= (others => '0');
	we_w <= '0';
	
	if tipo_acc="00" then
		if addr(1 downto 0) = "00" then
			we_b(0) <= we_ram;
		elsif addr(1 downto 0) = "01" then
			we_b(1) <= we_ram;
		elsif addr(1 downto 0) = "10" then
			we_b(2) <= we_ram;
		elsif addr(1 downto 0) = "11" then
			we_b(3) <= we_ram;
		end if;
	
	elsif tipo_acc="01" then
		if addr(1) = '0' then
			we_h(0) <= we_ram;
		elsif addr(1) = '1' then
			we_h(1) <= we_ram;
		end if;

	elsif tipo_acc="10" then
		we_w <= we_ram;
		
	end if;
end process p_decoder;


-- RAM 0

we0 <= we_b(0) or we_h(0) or we_w;

i0_ram_cell: entity work.RAM_cell
port map(
	addr => addr(11 downto 2),
	d_in => din(7 downto 0),
	we => we0,
	d_out => b0,
	clk => clk);
	
	-- RAM 1
	
d_in1 <= din(7 downto 0) when tipo_acc = "00" else
			din(15 downto 8);
we1 <= we_b(1) or we_h(0) or we_w;

i1_ram_cell: entity work.RAM_cell
port map(
	addr => addr(11 downto 2),
	d_in => din(7 downto 0),
	we => we1,
	d_out => b1,
	clk => clk);
	
		-- RAM 2
	
d_in2 <= din(23 downto 16) when tipo_acc = "10" else
			din(7 downto 0);
we2 <= we_b(2) or we_h(1) or we_w;

i2_ram_cell: entity work.RAM_cell
port map(
	addr => addr(11 downto 2),
	d_in => din(7 downto 0),
	we => we2,
	d_out => b2,
	clk => clk);

			-- RAM 3
	
d_in3 <= din(7 downto 0) when tipo_acc = "00" else
			din(15 downto 8) when tipo_acc = "01" else
			din(31 downto 24);
			
we3 <= we_b(3) or we_h(1) or we_w;

	
i3_ram_cell: entity work.RAM_cell
port map(
	addr => addr(11 downto 2),
	d_in => din(7 downto 0),
	we => we3,
	d_out => b3,
	clk => clk);

	
	-- LECTURA
	
extsig0_byte <= (others => b0(7));
extsig1_byte <= (others => b1(7));
extsig2_byte <= (others => b2(7));
extsig3_byte <= (others => b3(7));

extsig0_med <= (others => b1(7));
extsig1_med <= (others => b3(7));


nul <= (others => '0');
nulm <= (others => '0');


d_out <= extsig0_byte & b0 when (tipo_acc = "00" and addr(1 downto 0) = "00" and l_u = '0') else
	nul & b0 when (tipo_acc = "00" and addr(1 downto 0) = "00" and l_u = '1') else
	extsig1_byte & b1 when (tipo_acc = "00" and addr(1 downto 0) = "01" and l_u = '0') else
	nul & b1 when (tipo_acc = "00" and addr(1 downto 0) = "01" and l_u = '1') else
	extsig2_byte & b2 when (tipo_acc = "00" and addr(1 downto 0) = "10" and l_u = '0') else
	nul & b2 when (tipo_acc = "00" and addr(1 downto 0) = "10" and l_u = '1') else
	extsig3_byte & b3 when (tipo_acc = "00" and addr(1 downto 0) = "11" and l_u = '0') else
	nul & b3 when (tipo_acc = "00" and addr(1 downto 0) = "11" and l_u = '1') else

	extsig0_med & (b1 & b0) when (tipo_acc = "01" and addr(1) = '0' and l_u = '0') else
	nulm & (b1 & b0) when (tipo_acc = "01" and addr(1) = '0' and l_u = '1') else
	extsig1_med & (b3 & b2) when (tipo_acc = "01" and addr(1) = '1' and l_u = '0') else
	nulm & (b3 & b2) when (tipo_acc = "01" and addr(1) = '1' and l_u = '1') else
	
	b3 & b2 & b1 & b0 when (tipo_acc = "10") else
	(others => '0');

		
end behavioral;