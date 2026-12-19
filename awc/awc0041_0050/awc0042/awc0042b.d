import std;

void main() {
    long N, S, T;
    readfln("%d %d %d", N, S, T);

    long[] D = readln.chomp.split.to!(long[]);

    D.sort;

    foreach (d; D) {
        if (S >= d) {
            S += d;
        }
    }

    string res = S >= T ? "Yes" : "No";
    res.writeln;
}
