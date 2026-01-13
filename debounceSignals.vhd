library ieee;
use ieee.std_logic_1164.all;


entity debounceSignals is
	generic(numberOfSignals: integer; defaultState : std_logic);
	port(
	clk : in std_logic;
	rst : in std_logic;
	unbounced : in std_logic_vector(numberOfSignals-1 downto 0);
	debounced : out std_logic_vector(numberOfSignals-1 downto 0)
	);
	
end entity;



architecture rtl of debounceSignals is 
	
	type arr is array(numberOfSignals-1 downto 0) of integer range 1 to 5000000;
	signal counterArray : arr;
begin

	label1: for i in 0 to numberOfSignals-1 generate
		process (rst, clk) begin
			if rst='1' then
				counterArray(i)<= 1;
				debounced(i)<=defaultState;
			elsif rising_edge(clk) then
				
				if unbounced(i)=not(defaultState) then
				
					if counterArray(i)< 2500000 then
						counterArray(i)<= counterArray(i)+1;
					else
						debounced(i)<=unbounced(i);
					end if;
					
				elsif unbounced(i)=defaultState then
				
					if counterArray(i)> 1 then
						counterArray(i)<= counterArray(i)-1;
					else
						debounced(i)<=unbounced(i);
					end if;
				
				end if;
				
			end if;
			
		end process;
		
	end generate;
	
end architecture;