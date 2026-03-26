library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity RiscV is
	generic(
		gen_w : integer := 32);
	port(
	clk : in std_logic;
	reset_n : in std_logic);
	
	end RiscV;

architecture structural of RiscV is

signal ir_out : std_logic_vector(gen_w-1 downto 0);
signal m_pc : std_logic_vector(1 downto 0);
signal wr_pc : std_logic;
signal m_alu_a : std_logic_vector(1 downto 0);
signal m_alu_b : std_logic_vector(1 downto 0); 
signal alu_op : std_logic_vector(3 downto 0);
signal en_ir : std_logic;
signal tipo_inst : std_logic_vector(2 downto 0); 
signal m_banco : std_logic_vector(1 downto 0); 
signal en_banco : std_logic;
signal wr_pc_cond : std_logic;
signal m_ram : std_logic;
signal m_shamt : std_logic;
signal mask_b0 : std_logic;
signal ir_out_int, d_out_ram_int: std_logic_vector(gen_w-1 downto 0);
signal w_data: std_logic_vector(gen_w-1 downto 0);
signal we_risc, l_u_risc, dato_valido: std_logic;
signal tipo_acc_risc: std_logic_vector (1 downto 0);
signal addr: std_logic_vector(gen_w -1 downto 0);


begin
i_Control : entity work.MaquinaEstados
port map(
	 clk => clk, --ok 
	 reset_n => reset_n,--ok 
	 dato_valido => dato_valido,
	 we_ram => we_risc,--ok --ok 
	 tipo_acc => tipo_acc_risc,
	 l_u => l_u_risc,--ok 
	 mask_b0 => mask_b0,--ok 
	 ir_out => ir_out_int,--ok 
	 m_pc => m_pc,--ok 
	 wr_pc => wr_pc,--ok 
	 m_alu_a => m_alu_a, --ok 
	 m_alu_b => m_alu_b,--ok 
	 m_shamt => m_shamt, --ok 
	 alu_op => alu_op,--ok 
	 en_ir => en_ir,--ok 
	 tipo_inst => tipo_inst,--ok 
	 wr_pc_cond => wr_pc_cond,--ok 
	 m_ram => m_ram, --ok 
	 m_banco => m_banco,--ok 
	 en_banco => en_banco);--ok 
	 
i_RutaDatos : entity work.RutaDatos
port map(
	clk => clk,  --ok
	 reset_n => reset_n, --ok
	m_alu_a => m_alu_a, --ok
	m_alu_b  => m_alu_b, --ok
	wr_pc => wr_pc, --ok
	wr_pc_cond  => wr_pc_cond, --ok
	m_pc  => m_pc, --ok
	en_ir  => en_ir, --ok
	tipo_inst  => tipo_inst, --ok
	mask_b0  => mask_b0, --ok
	m_banco  => m_banco, --ok
	en_banco  => en_banco, --ok
	alu_op  => alu_op, --ok
	m_shamt  => m_shamt, --ok
 	m_ram  => m_ram, --ok
	d_out_ram  => d_out_ram_int, --ok
	d_out  => w_data, -- ok
	addr  => addr, --ok
	ir_out  => ir_out_int); --ok
	
RAM_component: entity work.RAM
port map(
clk=>clk,
addr=>addr(11 downto 0),
din=>w_data,
tipo_acc=>tipo_acc_risc, 
l_u=>l_u_risc, 
we_ram=>we_risc,
d_out=>d_out_ram_int

);
	
end structural;