library ieee;
use ieee.std_logic_1164.all;

entity synchroniser is
	generic (numberOfSynchronisers : integer; defaultState : std_logic);
	
	port(
		rst : in std_logic;
		clk : in std_logic;
		asyncArray: in std_logic_vector(numberOfSynchronisers-1 downto 0);
		syncArray: out std_logic_vector(numberOfSynchronisers-1 downto 0)
	);
	
end entity;


architecture rtl of synchroniser is
	
	type shiftreg is array(integer range<>) of std_logic_vector(0 to 1);
	signal shiftRegArray : shiftreg(numberOfSynchronisers-1 downto 0);
	
begin
	
	label1: for i in 0 to numberOfSynchronisers-1 generate
		
		process(rst, clk)
		begin
				if rst='1' then
					shiftRegArray(i)<=defaultState & defaultState;
					
				elsif rising_edge(clk) then
					shiftRegArray(i)(0)<=asyncArray(i);
					shiftRegArray(i)(1)<=shiftRegArray(i)(0);
					
				end if;
				
				
				
		end process;
		syncArray(i)<=shiftRegArray(i)(1);
		
	end generate;
	
end architecture;