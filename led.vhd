library ieee;
use ieee.std_logic_1164.all;


package led is
	
	subtype displayLed is std_logic_vector(0 to 7);
	type allLeds is array(3 downto 0) of displayLed;
	
end package;