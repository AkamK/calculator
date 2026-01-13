library ieee;
use ieee.std_logic_1164.all;
use work.led.all;

entity displayOneLed is 
	port(
		rst : in std_logic;
		clk : in std_logic;
		inc : in std_logic;
		dec : in std_logic;
		switches : in std_logic_vector(4 downto 0);
		ledOut : out allLeds
	);
end entity;


architecture displayDigits of displayOneLed is
	signal number : integer range -999 to 999;
	signal resultOfCalc : integer range -999 to 999;
	
	component ledDecoder is
	port(
	
		number: in integer range -10 to 11;
		ledOut: out displayLed
	);
	end component;

	component counterLed is
			port (
				rst : in std_logic;
				clk : in std_logic;
				inc : in std_logic;
				dec : in std_logic;
				switches : in std_logic_vector(4 downto 0);
				number : out integer range -999 to 999
			);
		end component;
	
	component calc is
	port(
		rst : in std_logic;
		clk : in std_logic;
		number : in integer range -999 to 999;
		switches : in std_logic_vector(4 downto 0);
		result : out integer range -999 to 999;
		asserted : out std_logic
	);
	end component;
	
	component synchroniser is
		generic (numberOfSynchronisers : integer; defaultState : std_logic);
		port(
			rst : in std_logic;
			clk : in std_logic;
			asyncArray: in std_logic_vector(numberOfSynchronisers-1 downto 0);
			syncArray: out std_logic_vector(numberOfSynchronisers-1 downto 0)
		);
	end component;
		
	component debounceSignals is
		generic(numberOfSignals: integer; defaultState : std_logic);
		port(
		clk : in std_logic;
		rst : in std_logic;
		unbounced : in std_logic_vector(numberOfSignals-1 downto 0);
		debounced : out std_logic_vector(numberOfSignals-1 downto 0)
		);
	end component;
	
	type arrayOfDigits is array(integer range <>) of integer range -10 to 11;
	constant numberOfDigits : integer :=3;
	signal digits : arrayOfDigits(numberOfDigits downto 0);
	
	signal asserted : std_logic:='0';
	
	signal syncButton : std_logic_vector(1 downto 0);
	signal debouncedButton : std_logic_vector(1 downto 0);
	
	signal syncSwitches : std_logic_vector(4 downto 0);
	signal debouncedSwitches : std_logic_vector(4 downto 0);
	
	
begin
	-- need synchroniser and debouncers for swithces and buttons 8 in total (6 switches and 2 buttons)
	
	synchroniseButton: synchroniser
		generic map (numberOfSynchronisers=>2, defaultState =>'1')
		port map(
			rst =>rst,
			clk => clk,
			asyncArray =>inc & dec, -- inc: 1 dec:0
			syncArray => syncButton
		);
		
	synchroniseSwitches: synchroniser
		generic map (numberOfSynchronisers=>5, defaultState=>'0')
		port map(
			rst =>rst,
			clk => clk,
			asyncArray => switches, -- switches (6-2) inc: 1 dec:0
			syncArray => syncSwitches
		);
	
		
	debounceButton: debounceSignals
		generic map (numberOfSignals=>2, defaultState =>'1')
		port map(
			clk => clk,
			rst => rst,
			unbounced => syncButton,
			debounced => debouncedButton
		);
	
	debounceSwitches: debounceSignals
		generic map (numberOfSignals=>5, defaultState =>'0')
		port map(
			clk => clk,
			rst => rst,
			unbounced =>  syncSwitches,
			debounced => debouncedSwitches
		);
	
	
	
	label1 :  counterLed 
		port map(
			rst =>rst,
			clk =>clk,
			inc => syncButton(1),
			dec =>syncButton(0),
			switches=>debouncedSwitches,
			number=>number
		);
	
	calcu : calc port map(
		rst =>rst,
		clk =>clk,
		number =>number,
		switches =>debouncedSwitches,
		result =>resultOfCalc,
		asserted =>asserted
	);
	
	digits(0)<=number/1 rem 10 when asserted='0' else resultOfCalc/1 rem 10;
	digits(1)<=number/10 rem 10 when asserted='0' else resultOfCalc/10 rem 10;
	digits(2)<=number/100 rem 10 when asserted='0' else resultOfCalc/100 rem 10;
	digits(numberOfDigits)<= 10 when (asserted='0' and number<0) or (asserted='1' and resultOfCalc<0) else 11;
	
	digitLoop : for i in 0 to numberOfDigits-1 generate
		digitDecoders: ledDecoder
		port map(
			number=>digits(i),
			ledOut=> ledOut(i)
			);
		
	end generate;
	
	signDecoder: ledDecoder
		port map(
			number=>digits(3),
			ledOut=> ledOut(3)
			);
	

end architecture; 