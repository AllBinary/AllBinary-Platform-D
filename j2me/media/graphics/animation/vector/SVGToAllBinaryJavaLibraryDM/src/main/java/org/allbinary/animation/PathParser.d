// Generated Code Do Not Modify
module org_allbinary_animation_PathParser;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_animation_FixedPoint;
static import org_allbinary_animation_PGUtil;

class PathParser : JObjectBase
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias FixedPoint = org_allbinary_animation_FixedPoint.FixedPoint;
    alias PGUtil = org_allbinary_animation_PGUtil.PGUtil;
    

    static string[] tokenize(string d)
    {
        BasicArrayList tokens = new BasicArrayListD();
        StringBuffer sb = new StringBuffer();
        for (int i = 0; i < jlength(d); i++) {
            wchar c = jstring_charAt(d, i);
            if (c == cast(wchar) ' ' || c == cast(wchar) ',' || c == cast(wchar) '\t' || c == cast(wchar) '\n' || c == cast(wchar) '\r') {
                if (sb.length() > 0) {
                    tokens.add(jbox(jstr(sb)));
                    sb.setLength(0);
                }
            } else if (c == cast(wchar) 'M' || c == cast(wchar) 'm' || c == cast(wchar) 'L' || c == cast(wchar) 'l' || c == cast(wchar) 'V' || c == cast(wchar) 'v' || c == cast(wchar) 'C' || c == cast(wchar) 'c' || c == cast(wchar) 'Z' || c == cast(wchar) 'z') {
                if (sb.length() > 0) {
                    tokens.add(jbox(jstr(sb)));
                    sb.setLength(0);
                }
                tokens.add(jbox(jstr(c)));
            } else {
                sb.append(c);
            }
        }
        if (sb.length() > 0) {
            tokens.add(jbox(jstr(sb)));
        }
        string[] res = new string[](tokens.size());
        tokens.toArrayType(res);
        return res;
    }
    

    static int parsePath(string d, int[] outX, int[] outY, int maxPoints)
    {
        string[] tokens = tokenize(d);
        int[] count = jtyped(cast(int[])[0]);
        FixedPoint fixedPoint = FixedPoint.getInstance();
        int curX = 0;
        int curY = 0;
        int startX = 0;
        int startY = 0;
        int idx = 0;
        while (idx < cast(int) tokens.length) {
            string tok = tokens[idx++];
            wchar cmd = jstring_charAt(tok, 0);
            if (cmd == cast(wchar) 'M' || cmd == cast(wchar) 'm') {
                int x = fixedPoint.toFixed(Double.parseDouble(tokens[idx++]));
                int y = fixedPoint.toFixed(Double.parseDouble(tokens[idx++]));
                if (cmd == cast(wchar) 'm') {
                    x += curX;
                    y += curY;
                }
                curX = x;
                curY = y;
                startX = x;
                startY = y;
                outX[count[0]] = curX;
                outY[count[0]] = curY;
                count[0]++;
            } else if (cmd == cast(wchar) 'L' || cmd == cast(wchar) 'l') {
                int x = fixedPoint.toFixed(Double.parseDouble(tokens[idx++]));
                int y = fixedPoint.toFixed(Double.parseDouble(tokens[idx++]));
                if (cmd == cast(wchar) 'l') {
                    x += curX;
                    y += curY;
                }
                curX = x;
                curY = y;
                outX[count[0]] = curX;
                outY[count[0]] = curY;
                count[0]++;
            } else if (cmd == cast(wchar) 'V' || cmd == cast(wchar) 'v') {
                int y = fixedPoint.toFixed(Double.parseDouble(tokens[idx++]));
                if (cmd == cast(wchar) 'v') {
                    y += curY;
                }
                curY = y;
                outX[count[0]] = curX;
                outY[count[0]] = curY;
                count[0]++;
            } else if (cmd == cast(wchar) 'C' || cmd == cast(wchar) 'c') {
                int x1 = fixedPoint.toFixed(Double.parseDouble(tokens[idx++]));
                int y1 = fixedPoint.toFixed(Double.parseDouble(tokens[idx++]));
                int x2 = fixedPoint.toFixed(Double.parseDouble(tokens[idx++]));
                int y2 = fixedPoint.toFixed(Double.parseDouble(tokens[idx++]));
                int x3 = fixedPoint.toFixed(Double.parseDouble(tokens[idx++]));
                int y3 = fixedPoint.toFixed(Double.parseDouble(tokens[idx++]));
                if (cmd == cast(wchar) 'c') {
                    x1 += curX;
                    y1 += curY;
                    x2 += curX;
                    y2 += curY;
                    x3 += curX;
                    y3 += curY;
                }
                PGUtil.getInstance().flattenCubicBezier(curX, curY, x1, y1, x2, y2, x3, y3, outX, outY, count, maxPoints);
                curX = x3;
                curY = y3;
            } else if (cmd == cast(wchar) 'Z' || cmd == cast(wchar) 'z') {
                curX = startX;
                curY = startY;
                outX[count[0]] = curX;
                outY[count[0]] = curY;
                count[0]++;
            }
            while (idx < cast(int) tokens.length && !isCommand(tokens[idx])) {
                if (cmd == cast(wchar) 'M' || cmd == cast(wchar) 'm' || cmd == cast(wchar) 'L' || cmd == cast(wchar) 'l') {
                    int x = fixedPoint.toFixed(Double.parseDouble(tokens[idx++]));
                    int y = fixedPoint.toFixed(Double.parseDouble(tokens[idx++]));
                    if (cmd == cast(wchar) 'm' || cmd == cast(wchar) 'l') {
                        x += curX;
                        y += curY;
                    }
                    curX = x;
                    curY = y;
                    outX[count[0]] = curX;
                    outY[count[0]] = curY;
                    count[0]++;
                } else if (cmd == cast(wchar) 'V' || cmd == cast(wchar) 'v') {
                    int y = fixedPoint.toFixed(Double.parseDouble(tokens[idx++]));
                    if (cmd == cast(wchar) 'v') {
                        y += curY;
                    }
                    curY = y;
                    outX[count[0]] = curX;
                    outY[count[0]] = curY;
                    count[0]++;
                }
            }
        }
        return count[0];
    }
    

    static bool isCommand(string tok)
    {
        wchar c = jstring_charAt(tok, 0);
        return jstring_indexOf("MmLlVvCcZz", c) >= 0;
    }
}

