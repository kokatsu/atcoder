import std;

void main() {
    long N, Q;
    readfln("%d %d", N, Q);

    long[] A = new long[](N + 1);
    A[1 .. $] = readln.chomp.split.to!(long[]);

    long[] C = A.cumulativeFold!"a + b".array;

    long[] V = new long[](Q);
    foreach (ref v; V) {
        long L, R;
        readfln("%d %d", L, R);

        v = C[R] - C[L - 1];
    }

    string res = format("%(%d\n%)", V);
    res.writeln;
}
