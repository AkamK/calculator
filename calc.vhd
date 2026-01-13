library ieee;
use ieee.std_logic_1164.all;

entity calc is
	port(
		rst : in std_logic;
		clk : in std_logic;
		number : in integer range -999 to 999;
		switches : in std_logic_vector(4 downto 0);
		result : out integer range -999 to 999;
		asserted : out std_logic
	);
	
end entity;


architecture calculate of calc is
	signal runningSum : integer range -999 to 999:=0;
	signal countingSwitches : integer range 0 to 1000:=0;--you have 1000 cumulative actions
	signal shiftReg : std_logic_vector(1 downto 0):="00";
	signal switch_pressed : std_logic;
	

begin
	switch_pressed <= '1' when (switches /= "00000") else '0';
	
	
	process (clk, rst)
	begin
		if(rst='1') then
			asserted<='0';-- choose the number output
			runningSum<=0;--reset the running sum
			countingSwitches<=0;--reset switches pressed
			result<=0;

		elsif rising_edge(clk) then
			
			shiftReg <= shiftReg(0) & switch_pressed;
			
			if shiftReg="01" and (switches and "11111")/="00000" then
					
					--if it here that means another switch was pressed
					countingSwitches<=countingSwitches+1;
					
					case switches is
					--assume only one is pressed at a time
						when "10000"=>runningSum<=number+runningSum;
										  result<=number+runningSum;
										  
						when "01000"=>runningSum<=runningSum-number;
										  result<=runningSum-number;
										  
						when "00100"=>runningSum<=number*runningSum; 
											result<=number*runningSum;
											
						when "00010"=>runningSum<=runningSum/number; --didnt check for divide by 0, assume user doesnt do that
											result<=runningSum/number;
											
						when "00001"=>
							result<=runningSum;
							
							asserted<='1';-- choose the calculator output, displays the output
							runningSum<=0;--reset the running sum
							countingSwitches<=0;--reset switches pressed
						when others => result<=0; runningSum<=-519;-- error
					end case;

			--no switch pressed
				elsif (shiftreg="11" and countingSwitches>1) then
						asserted<='1'; -- if more than 2 switches are pressed start displaying the running sum, and a switch is been pressed
						
						
				elsif (switches and "11111")="00000" then
					asserted<='0';
				
				end if;
		end if;
	
	end process;
	

end architecture;