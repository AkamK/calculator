library ieee;
use ieee.std_logic_1164.all;

use work.led.all;


entity counterLed is

	port(
	rst : in std_logic;
	clk : in std_logic;
	inc : in std_logic;
	dec : in std_logic;
	switches : in std_logic_vector(4 downto 0);
	number : out integer range -999 to 999
	);
	
end entity;


architecture stuff of counterLed is

	signal numberIn : integer range -999 to 999:=0;
	signal inc_reg : std_logic_vector(1 downto 0):="00";
	signal dec_reg : std_logic_vector(1 downto 0):="00";
	signal shiftReg : std_logic_vector(1 downto 0) :="00";
	signal switch_pressed : std_logic;
	
begin
	
	switch_pressed <= '1' when (switches /= "00000") else '0';
	
	display: process(rst,clk)
	begin
		if(rst='1') then
			numberIn<=0;
			inc_reg<="00";
			dec_reg<="00";
		elsif rising_edge(clk) then
		
			shiftReg <= shiftReg(0) & switch_pressed;
			--delay by one cycle, if a a switch pressed take in 0
			if shiftreg="11" then
			--if its here that mean a switch has been pressed
				numberIn<=0;--reset number to 0
				
				
			elsif	(switches and "11111")="00000" then
				inc_reg<= inc_reg(0) & inc;
				dec_reg<= dec_reg(0) & dec;
				
				if(inc_reg="10") then
					
					numberIn<=numberIn+1;
				
				elsif (dec_reg="10") then
					
					numberIn<=numberIn-1;
				end if;
			end if;
			
			
		end if;
	   number<=numberIn;
	end process;
	
end architecture;