library ieee;
use ieee.std_logic_1164.all;

entity FSM is
	port(
		RST,CLK,StartSPI,CPHA,BT: in std_logic;  
		EndSPI,CLRBT,SCLK: out std_logic;
		OpcMUX: out std_logic_vector(3 downto 0);
		OpcSHL: out std_logic_vector(1 downto 0)
	);
end FSM;

architecture Meleboj of FSM is
signal Qp,Qn: std_logic_vector(4 downto 0);	 
begin
	
	Combinational:process(Qp,STARTSPI,BT,CPHA)
	begin
		case Qp is
			when "00000" =>	--Reposo - S0
				EndSPI <= '0';
				CLRBT <= '1';
				OpcMUX <= "1000";
				OpcSHL <= "00";
				SCLK <='0';
				
				if (StartSPI = '1') then
					Qn <= "00001";
				else
					Qn<=Qp;
				end if;
				
			-- BIT 1
			when "00001" =>	--Espera bit1 - S1
				EndSPI <= '0';
				CLRBT <= '0';
				OpcMUX <= "0000";
				OpcSHL <= "01"; 
				SCLK <='0';
				
				if (BT = '1') then
					Qn <= "00010";
				else
					Qn<=Qp;
				end if;
				
			when "00010" =>	--Captura bit1 - S2
				EndSPI <= '0';
				CLRBT <= '0';
				OpcMUX <= "0000";
				OpcSHL <= "10";
				SCLK <='1';
				Qn <= "00011";
				
			when "00011" =>	--Espera bit1 (segunda espera) - S3
				EndSPI <= '0';
				CLRBT <= '0';
				OpcMUX <= "0000";
				OpcSHL <= "01";
				SCLK <='1';
				if (BT = '1') then
					Qn <= "00100";
				else
					Qn<=Qp;
				end if;
				
			-- BIT 2
			when "00100" =>	--Espera bit2 - S4
				EndSPI <= '0';
				CLRBT <= '0';
				OpcMUX <= "0001";
				OpcSHL <= "01";
				SCLK <='0';
				if (BT = '1') then
					Qn <= "00101";
				else
					Qn<=Qp;
				end if;
				
			when "00101" =>	--Captura bit2 - S5
				EndSPI <= '0';
				CLRBT <= '0';
				OpcMUX <= "0001";
				OpcSHL <= "10";
				SCLK <='1';
				Qn <= "00110";																		  
				
			when "00110" =>	--Espera bit2 (segunda espera) - S6
				EndSPI <= '0';
				CLRBT <= '0';
				OpcMUX <= "0001";
				OpcSHL <= "01";
				SCLK <='1';
				if (BT = '1') then
					Qn <= "00111";
				else
					Qn<=Qp;
				end if;
				
			-- BIT 3
			when "00111" =>	--Espera bit3 - S7
				EndSPI <= '0';
				CLRBT <= '0';
				OpcMUX <= "0010";
				OpcSHL <= "01";
				SCLK <='0';
				if (BT = '1') then
					Qn <= "01000";
				else
					Qn<=Qp;
				end if;
				
			when "01000" =>	--Captura bit3 - S8
				EndSPI <= '0';
				CLRBT <= '0';
				OpcMUX <= "0010";
				OpcSHL <= "10";
				SCLK <='1';
				Qn <= "01001";
				
			when "01001" =>	--Espera bit3 (segunda espera) - S9
				EndSPI <= '0';
				CLRBT <= '0';
				OpcMUX <= "0010";
				OpcSHL <= "01";
				SCLK <='1';
				if (BT = '1') then
					Qn <= "01010";
				else
					Qn<=Qp;
				end if;
				
			-- BIT 4
			when "01010" =>	--Espera bit4 - S10
				EndSPI <= '0';
				CLRBT <= '0';
				OpcMUX <= "0011";
				OpcSHL <= "01";
				SCLK <='0';
				if (BT = '1') then
					Qn <= "01011";
				else
					Qn<=Qp;
				end if;
				
			when "01011" =>	--Captura bit4 - S11
				EndSPI <= '0';
				CLRBT <= '0';
				OpcMUX <= "0011";
				OpcSHL <= "10";
				SCLK <='1';
				Qn <= "01100";
				
			when "01100" =>	--Espera bit4 (segunda espera) - S12
				EndSPI <= '0';
				CLRBT <= '0';
				OpcMUX <= "0011";
				OpcSHL <= "01";
				SCLK <='1';
				
				if (BT = '1') then
					Qn <= "01101";
				else
					Qn<=Qp;
				end if;
				
			-- BIT 5
			when "01101" =>	--Espera bit5 - S13
				EndSPI <= '0';
				CLRBT <= '0';
				OpcMUX <= "0100";
				OpcSHL <= "01";
				SCLK <='0';
				
				if (BT = '1') then
					Qn <= "01110";
				else
					Qn<=Qp;
				end if;
				
			when "01110" =>	--Captura bit5 - S14
				EndSPI <= '0';
				CLRBT <= '0';
				OpcMUX <= "0100";
				OpcSHL <= "10";
				SCLK <='1';
				
				Qn <= "01111";
				
			when "01111" =>	--Espera bit5 (segunda espera) - S15
				EndSPI <= '0';
				CLRBT <= '0';
				OpcMUX <= "0100";
				OpcSHL <= "01";
				SCLK <='1';
				
				if (BT = '1') then
					Qn <= "10000";
				else
					Qn<=Qp;
				end if;
				
			-- BIT 6
			when "10000" =>	--Espera bit6 - S16
				EndSPI <= '0';
				CLRBT <= '0';
				OpcMUX <= "0101";
				OpcSHL <= "01";
				SCLK <='0';
				
				if (BT = '1') then
					Qn <= "10001";
				else
					Qn<=Qp;
				end if;
				
			when "10001" =>	--Captura bit6 - S17
				EndSPI <= '0';
				CLRBT <= '0';
				OpcMUX <= "0101";
				OpcSHL <= "10";
				SCLK <='1';
				Qn <= "10010";
				
			when "10010" =>	--Espera bit6 (segunda espera) - S18
				EndSPI <= '0';
				CLRBT <= '0';
				OpcMUX <= "0101";
				OpcSHL <= "01";
				SCLK <='1';
				
				if (BT = '1') then
					Qn <= "10011";
				else
					Qn<=Qp;
				end if;
				
			-- BIT 7
			when "10011" =>	--Espera bit7 - S19
				EndSPI <= '0';
				CLRBT <= '0';
				OpcMUX <= "0110";
				OpcSHL <= "01";
				SCLK <='0';
				
				if (BT = '1') then
					Qn <= "10100";
				else
					Qn<=Qp;
				end if;
				
			when "10100" =>	--Captura bit7 - S20
				EndSPI <= '0';
				CLRBT <= '0';
				OpcMUX <= "0110";
				OpcSHL <= "10";
				SCLK <='1';
				Qn <= "10101";
				
			when "10101" =>	--Espera bit7 (segunda espera) - S21
				EndSPI <= '0';
				CLRBT <= '0';
				OpcMUX <= "0110";
				OpcSHL <= "01";
				SCLK <='1';
				
				if (BT = '1') then
					Qn <= "10110";
				else
					Qn<=Qp;
				end if;
				
			-- BIT 8
			when "10110" =>	--Espera bit8 - S22
				EndSPI <= '0';
				CLRBT <= '0';
				OpcMUX <= "0111";
				OpcSHL <= "01";
				SCLK <='0';
				
				if (BT = '1') then
					Qn <= "10111";
				else
					Qn<=Qp;
				end if;
				
			when "10111" =>	--Captura bit8 - S23
				EndSPI <= '0';
				CLRBT <= '0';
				OpcMUX <= "0111";
				OpcSHL <= "10";
				SCLK <='1';
				Qn <= "11000";
				
			when "11000" =>	--Espera bit8 (segunda espera) - S24
				EndSPI <= '0';
				CLRBT <= '0';
				OpcMUX <= "0111";
				OpcSHL <= "01";
				SCLK <='1';
				if (BT = '1') then
					Qn <= "11001";
				else
					Qn<=Qp;
				end if;
				
			when others =>	--Fin - S25
				EndSPI <= '1';
				CLRBT <= '1';
				OpcMUX <= "1000";
				OpcSHL <= "00";
				SCLK <='0';
				if (StartSPI = '1') then
					Qn <= "00001";
				else
					Qn<=(others=>'0');
				end if;
		end case;	   
	end process Combinational;
		
	Sequential:process(RST,CLK)
	begin
		if (RST = '0') then
			Qp <= (others=>'0');
		elsif(CLK'event and CLK = '1') then
			Qp <= Qn;
		end if;
	end process Sequential;
end Meleboj;