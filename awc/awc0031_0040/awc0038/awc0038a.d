import std;

void main() {
    int N;
    readfln("%d", N);

    int[] H = readln.chomp.split.to!(int[]);

    int M;
    size_t[] V;
    foreach (i, h; H) {
        if (h > M) {
            M = h;
            V ~= i + 1;
        }
    }

    string res = format("%(%d %)", V);
    res.writeln;
}
