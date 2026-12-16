import std;

void main() {
    int N, M;
    readfln("%d %d", N, M);

    int[] W = readln.chomp.split.to!(int[]);
    int[] B = readln.chomp.split.to!(int[]);

    auto S = W.cumulativeFold!((a, b) => max(a, b)).array.assumeSorted;

    size_t[] R = new size_t[](N);
    foreach (i; 0 .. N) {
        auto lb = S.lowerBound(B[i] + 1);
        R[i] = lb.length + 1;
    }

    string res = format("%(%d\n%)", R);
    res.writeln;
}
