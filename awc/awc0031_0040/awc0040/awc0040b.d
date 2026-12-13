import std;

void main() {
    long M, S;
    readfln("%d %d", M, S);

    long[] B = readln.chomp.split.to!(long[]);

    long[] C = new long[](M + 1);
    foreach (i; 0 .. M) {
        C[i + 1] = C[i] + B[i] + S / M + (i < S % M ? 1 : 0);
    }

    long N;
    readfln("%d", N);

    long[] A = new long[](N);
    foreach (ref a; A) {
        long L, R;
        readfln("%d %d", L, R);

        a = C[R] - C[L - 1];
    }

    string res = format("%(%d\n%)", A);
    res.writeln;
}
