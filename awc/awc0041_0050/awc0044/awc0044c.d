import std;

void main() {
    int N, M;
    readfln("%d %d", N, M);

    int[] C = new int[](N);
    foreach (_; 0 .. M) {
        int L, R;
        readfln("%d %d", L, R);

        ++C[L - 1];
        if (R < N) {
            --C[R];
        }
    }

    foreach (i; 1 .. N) {
        C[i] += C[i - 1];
    }

    string res = format("%(%d %)", C);
    res.writeln;
}
