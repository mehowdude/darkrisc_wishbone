case (memory_num)
  32'd0 : $readmemh("Testbenches/Inputs/programs/core_0/main_0.mem", mem);
  32'd2 : $readmemh("Testbenches/Inputs/programs/core_2/main_2.mem", mem);
  32'd1 : $readmemh("Testbenches/Inputs/programs/core_1/main_1.mem", mem);
endcase