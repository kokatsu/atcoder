import std;

void main() {
    int N, L;
    readfln("%d %d", N, L);

    int[] D = readln.chomp.split.to!(int[]);

    int res = -1, M = -1;
    foreach (i, d; D) {
        if (d > M && d <= L) {
            res = i.to!int + 1, M = d;
        }
    }

    res.writeln;
}
