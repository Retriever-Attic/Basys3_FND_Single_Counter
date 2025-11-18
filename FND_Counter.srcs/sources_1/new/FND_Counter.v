`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/18/2025 07:57:36 PM
// Design Name: 
// Module Name: FND_Counter
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module FND_Counter(
    input [3:0]sw,
    input clk,
    output [6:0]seg,
    output [3:0]an
    );
    
    reg [3:0]Counter = 0;
    reg [31:0]Clock_Div = 0;
    reg [6:0]Seg_Num = 0;
    reg [3:0]FND_Sel = 4'b0000;
    
    assign an = FND_Sel;
    assign seg = Seg_Num;
    
    always@(posedge clk)begin
        Clock_Div <= Clock_Div + 1;  // 클럭마다 +1
        
        if(Clock_Div == 9999_9999)begin // 100M > 1 Hz 변환
            Counter <= Counter + 1;
            Clock_Div <= 0;
                     
            if(Counter != 9)begin // 9인 상태에세 1번 더 올라가야하는 경우
               Counter <= Counter + 1;
            end
            
            else begin
                Counter <= 0;
            end
        end
    end
   
    always@(Counter)begin
        case(Counter)
         0 : Seg_Num = 7'b100_0000;   
         1 : Seg_Num = 7'b111_1001;
         2 : Seg_Num = 7'b010_0100;
         3 : Seg_Num = 7'b011_0000;
         4 : Seg_Num = 7'b001_1001;
         5 : Seg_Num = 7'b001_0010;
         6 : Seg_Num = 7'b000_0011;
         7 : Seg_Num = 7'b111_1000;
         8 : Seg_Num = 7'b000_0000;
         9 : Seg_Num = 7'b001_1000;
         default Seg_Num = 7'b111_1111; 
        endcase
    end
    
endmodule
