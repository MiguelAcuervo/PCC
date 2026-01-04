module SUMADOR_4BIT (
    input [3:0] AP,
    input [3:0] BP,
    input  CinP,
    output Cout,
    output [3:0] So
);
    wire [3:0] C ;

    SUMADOR_1BIT so0 (
      .A(AP[0]),
      .B(BP[0]),
      .Cin(CinP),
      .So(So[0]),
      .Cout(C[0])
    );

    SUMADOR_1BIT so1 (
      .A(AP[1]),
      .B(BP[1]),
      .Cin(C[0]),
      .So(So[1]),
      .Cout(C[1])
    );

    SUMADOR_1BIT so2 (
      .A(AP[2]),
      .B(BP[2]),
      .Cin(C[1]),
      .So(So[2]),
      .Cout(C[2])
    );

    SUMADOR_1BIT so3 (
      .A(AP[3]),
      .B(BP[3]),
      .Cin(C[2]),
      .So(So[3]),
      .Cout(Cout) // :)
    );

endmodule
