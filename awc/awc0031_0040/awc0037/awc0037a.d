import std;

void main() {
    int N;
    readfln("%d", N);

    int[] A = readln.chomp.split.to!(int[]);

    int M = A.maxElement;

    int res = A.count(M) == 1 ? M : 0;
    res.writeln;
}
