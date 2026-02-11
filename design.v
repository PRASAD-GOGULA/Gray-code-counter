//Gray code counter
module gray_code_counter #(parameter N=4)(
	input clk,
	input res,
	output reg [N-1:0]gray_count
	);
	reg [N-1:0]binary;
	always @(posedge clk) begin
		if(res) begin
			gray_count<=0;
			binary<=0;
		end
		else begin
			binary<=binary+1;
			gray_count<=binary^(binary>>1);
		end
	end
endmodule
