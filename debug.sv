module debug;

    reg clk;
    reg [9:0] sw;
    reg [3:0] key;
    wire [9:0] leds;
    wire [6:0] h0, h1, h2, h3, h4, h5;

    top dut (
        .CLOCK_50(clk),
        .SW(sw),
        .KEY(key),
        .LEDR(leds),
        .HEX0(h0), .HEX1(h1), .HEX2(h2), .HEX3(h3), .HEX4(h4), .HEX5(h5)
    );

	 always begin
       clk <= 1; # 5; clk <= 0; # 5;
    end

    // Configuração Inicial
    initial begin
        $dumpfile("debug.vcd");
        $dumpvars(0, debug);
        #200; // Roda por um tempo
        $finish;
    end

    always @(posedge clk) begin
        
		  if (dut.cpu.DE_instr[6:0] == 7'b0010011) begin
				//$display("rd (destino): x%0d", dut.cpu.DE_instr[11:7]);
            //$display("Imm (imediato): %0d", {{21{dut.cpu.DE_instr[31]}},dut.cpu.DE_instr[30:20]});
				//$display("Instrução: %h", dut.cpu.DE_instr);
				//$display("-----------------------------------------------");

 
		  end

		if (dut.cpu.writeBackEn) begin
			$display("rd == x%0d", dut.cpu.wbRdId);
			$display("Valor == %h", dut.cpu.RegisterBank[dut.cpu.wbRdId]);
			$display("Instrução: %h", dut.cpu.MW_instr);
			$display("---------------------------------------------------");
		  end
			  //$display("rd: x%0d:", dut.cpu.MW_instr[11:7]);
			  //$display("Vai armazenar em rd: %h", dut.cpu.writeBackData);
			  //$display("************************************************");
        if (dut.cpu.MW_instr == 32'h00000513) begin
            $display("Instrução Hex: %h", dut.cpu.MW_instr);
            $display("Resultado da x%0d: %h (Esperado: 111..)", dut.cpu.wbRdId, dut.cpu.writeBackData); 
            
            $display("-------------------------------------------------");
        end
    end

endmodule
