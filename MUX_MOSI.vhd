library ieee;
use ieee.std_logic_1164.all;

entity Mux is
	port(
		ByteTX: in std_logic_vector(7 downto 0);--Parece que así está bien, debe entrar primero el MSB al SHL
		Opc: in std_logic_vector(3 downto 0);
		MOSI: out std_logic
	);				   
end Mux;

architecture Meleboj of Mux is
begin
	process(Opc)
	begin
		case Opc is
			when "0000" => MOSI <= ByteTX(7);
			when "0001" => MOSI <= ByteTX(6);
			when "0010" => MOSI <= ByteTX(5);
			when "0011" => MOSI <= ByteTX(4);
			when "0100" => MOSI <= ByteTX(3);
			when "0101" => MOSI <= ByteTX(2);
			when "0110" => MOSI <= ByteTX(1);
			when "0111" => MOSI <= ByteTX(0);
			when others => MOSI <= '0';	--A ver si esto se deja
		end case;
	end process;
end Meleboj;