import std;

void main() {
    int Q;
    readfln("%d", Q);

    bool[int] D;
    string[] R;
    foreach (_; 0 .. Q) {
        int T, X;
        readfln("%d %d", T, X);

        if (T == 1) {
            D[X] = true;
        }
        else {
            R ~= D.get(X, false) ? "Yes" : "No";
        }
    }

    string res = format("%-(%s\n%)", R);
    res.writeln;
}
