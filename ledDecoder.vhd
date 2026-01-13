library ieee;
use ieee.std_logic_1164.all;
use work.led.all;


entity ledDecoder is
	port(
		number: in integer range -10 to 11;
		ledOut: out displayLed
	);
end entity;

architecture displayNumber of LedDecoder is
	
begin
	
	process(number)
	begin
		
		case (number) is
		
			when 0 | -10=>ledOut<="00000011";
			when 1 | -1=>ledOut<="10011111";
			when 2 | -2=>ledOut<="00100101";--error
			when 3 | -3=>ledOut<="00001101";
			when 4 | -4=>ledOut<="10011001";
			when 5 | -5=>ledOut<="01001001";--error
			when 6 | -6=>ledOut<="01000001";--error
			when 7 | -7=>ledOut<="00011111";
			when 8 | -8=>ledOut<="00000001";
			when 9 | -9=>ledOut<="00011001";
			when 10 =>ledOut<="11111101";
			when 11 =>ledOut<="11111111";
			when others=>ledOut<="11111111";
		
		end case;
		
	end process;
	
end architecture;