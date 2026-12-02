// Generated Code Do Not Modify
module org_allbinary_animation_PGUtil;

import jall;
static import org_allbinary_animation_FixedPoint;

class PGUtil : JObjectBase
{
    alias FixedPoint = org_allbinary_animation_FixedPoint.FixedPoint;
    private static __gshared PGUtil jcell_instance;
    private static ref PGUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PGUtil();
}
    

    static PGUtil getInstance()
    {
        return PGUtil.instance;
    }
    

    void flattenCubicBezier(int x0, int y0, int x1, int y1, int x2, int y2, int x3, int y3, int[] outX, int[] outY, int[] count, int maxPoints)
    {
        FixedPoint fixedPoint = FixedPoint.getInstance();
        int steps = 10;
        for (int i = 1; i <= steps; i++) {
            int t = fixedPoint.div(fixedPoint.toFixed(cast(double) (i)), fixedPoint.toFixed(steps));
            int mt = fixedPoint.ONE - t;
            int mt3 = fixedPoint.mul(fixedPoint.mul(mt, mt), mt);
            int mt2t3 = 3 * fixedPoint.mul(fixedPoint.mul(mt, mt), t);
            int mtt23 = 3 * fixedPoint.mul(fixedPoint.mul(mt, t), t);
            int t3 = fixedPoint.mul(fixedPoint.mul(t, t), t);
            int x = fixedPoint.mul(mt3, x0) + fixedPoint.mul(mt2t3, x1) + fixedPoint.mul(mtt23, x2) + fixedPoint.mul(t3, x3);
            int y = fixedPoint.mul(mt3, y0) + fixedPoint.mul(mt2t3, y1) + fixedPoint.mul(mtt23, y2) + fixedPoint.mul(t3, y3);
            if (count[0] < maxPoints) {
                outX[count[0]] = x;
                outY[count[0]] = y;
                count[0]++;
            }
        }
    }
}

