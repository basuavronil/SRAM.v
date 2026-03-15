
module sram(input clk, resetn, we,
            input [3:0] addr,
            input [7:0] din,
            output reg [7:0] dout
            ); 
            reg [7:0]sram_mem[15:0];
            integer i;
           
            always@(posedge clk)
                begin
                    if(!resetn)
                        begin
                            for(i=0; i<16;i=i+1)
                                sram_mem[i]<=8'b0;
                            dout<=8'b0;    
                        end
                    else
                        begin
                            if(we)
                                sram_mem[addr] <= din;
                            else
                                dout <= sram_mem[addr];
                        end
                end    
                                  
endmodule
