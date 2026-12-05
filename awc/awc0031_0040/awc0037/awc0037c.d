import std;

enum long MOD = 10 ^^ 9 + 7;

long powMod(long x, long y) {
    long res = 1;
    while (y > 0) {
        if (y & 1) {
            res *= x;
            if (res > MOD)
                res %= MOD;
        }
        x *= x;
        if (x > MOD)
            x %= MOD;
        y >>= 1;
    }
    return res;
}

void main() {
    long N, K;
    readfln("%d %d", N, K);

    long[] A = readln.chomp.split.to!(long[]);

    long[] C = A.cumulativeFold!((a, b) => (a * b) % MOD).array;

    long res = iota(K - 1, N).map!(i => i == K - 1 ? C[i] : (C[i] * powMod(C[i - K], MOD - 2)) % MOD)
        .sum % MOD;
    res.writeln;
}
