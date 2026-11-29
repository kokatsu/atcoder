import std;

void main() {
    int N;
    readfln("%d", N);

    int[][] D = new int[][](N);
    foreach (i; 0 .. N) {
        int[] S = readln.chomp.split.to!(int[]);

        D[i] = S[1 .. $];
    }

    int Q;
    readfln("%d", Q);

    int F;
    foreach (_; 0 .. Q) {
        int v, d;
        readfln("%d %d", v, d);

        --v, --d;

        if (D[v][d] > 0) {
            --D[v][d];
        }
        else {
            ++F;
        }
    }

    string res = format("%(%(%d %)\n%)\n%d", D, F);
    res.writeln;
}
