import std;

void main() {
    long N, M;
    readfln("%d %d", N, M);

    long[] A = readln.chomp.split.to!(long[]);

    long res = A.fold!((a, b) => a * b / 100)(M);
    res.writeln;
}
