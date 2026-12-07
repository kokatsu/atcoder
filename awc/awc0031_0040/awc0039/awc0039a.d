import std;

void main() {
    int N, M, Q;
    readfln("%d %d %d", N, M, Q);

    int[] P = new int[](M);
    dchar[] C = new dchar[](M);
    foreach (i; 0 .. M) {
        readfln("%d %c", P[i], C[i]);
    }

    P[] -= 1;

    string[] R = new string[](Q);
    R[] = "No";
    foreach (ref r; R) {
        string T;
        readfln("%s", T);

        if (M.iota.all!(i => T[P[i]] == C[i])) {
            r = "Yes";
        }
    }

    string res = format("%-(%s\n%)", R);
    res.writeln;
}
