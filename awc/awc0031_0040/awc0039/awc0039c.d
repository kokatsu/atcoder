import std;

void main() {
    long N, K;
    readfln("%d %d", N, K);

    long[] A = readln.chomp.split.to!(long[]);
    long[] B = readln.chomp.split.to!(long[]);

    long res, r, S, W;
    foreach (l; 0 .. N) {
        while (r < N && W + B[r] <= K) {
            S += A[r], W += B[r], ++r;
        }

        res = max(res, S);

        if (l == r) {
            ++r;
        }
        else {
            S -= A[l], W -= B[l];
        }
    }

    res.writeln;
}
