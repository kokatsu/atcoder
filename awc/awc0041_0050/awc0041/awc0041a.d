import std;

void main() {
    int N, M;
    readfln("%d %d", N, M);

    int[] C = new int[](N), K = new int[](N);
    foreach (i; 0 .. N) {
        readfln("%d %d", C[i], K[i]);
    }

    int res;
    foreach (_; 0 .. M) {
        int P;
        readfln("%d", P);

        --P;

        if (K[P] > 0) {
            res += C[P], --K[P];
        }
    }

    res.writeln;
}
