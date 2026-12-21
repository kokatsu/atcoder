import std;

void main() {
    int N, M;
    readfln("%d %d", N, M);

    int[] R = readln.chomp.split.to!(int[]);

    int[] S = N.iota.array;
    zip(R, S).sort!((a, b) => a[0] > b[0]);

    auto rbts = new RedBlackTree!int[](N);
    foreach (i; 0 .. N) {
        rbts[i] = redBlackTree!int;
    }

    foreach (_; 0 .. M) {
        int U, V;
        readfln("%d %d", U, V);

        --U, --V;

        rbts[U].insert(V);
        rbts[V].insert(U);
    }

    int res;
    foreach (s; S) {
        if (rbts[s].empty) {
            continue;
        }

        int f = rbts[s].front;
        rbts[s].removeFront;

        if (s == 0) {
            res = f + 1;
        }
        else if (f == 0) {
            res = s + 1;
        }
        else {
            while (!rbts[s].empty) {
                int g = rbts[s].front;
                rbts[s].removeFront;

                rbts[g].removeKey(s);
            }

            while (!rbts[f].empty) {
                int g = rbts[f].front;
                rbts[f].removeFront;

                rbts[g].removeKey(f);
            }

            continue;
        }

        break;
    }

    res.writeln;
}
