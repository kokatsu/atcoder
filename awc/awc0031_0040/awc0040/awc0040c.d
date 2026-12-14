import std;

void main() {
    size_t N, K;
    readfln("%d %d", N, K);

    size_t[] X = readln.chomp.split.to!(size_t[]);

    auto S = X.sort;

    size_t res;
    foreach (i, x; X) {
        auto lb = S.lowerBound(x + K + 1);
        res = max(res, lb.length - i);
    }

    res.writeln;
}
