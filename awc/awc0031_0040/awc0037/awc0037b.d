import std;

void main() {
    int L, R;
    readfln("%d %d", L, R);

    int N;
    readfln("%d", N);

    int[] A = new int[](N);
    foreach (ref a; A) {
        int l, r;
        readfln("%d %d", l, r);

        L = max(L, l), R = min(R, r);
        a = max(0, R - L + 1);
    }

    string res = format("%(%d\n%)", A);
    res.writeln;
}
