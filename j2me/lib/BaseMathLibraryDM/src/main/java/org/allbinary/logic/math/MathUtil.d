// Generated Code Do Not Modify
module org_allbinary_logic_math_MathUtil;

import jall;

class MathUtil : JObjectBase
{
    private int ACCURACY = 100;
    private static __gshared MathUtil jcell_instance;
    private static ref MathUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new MathUtil();
}
    

    static MathUtil getInstance()
    {
        return MathUtil.instance;
    }
    

    int getTotalDigits(int digits)
    {
        int total = 0;
        while (digits > 0) {
            digits = digits / 10;
            total++;
        }
        return total;
    }
    

    int sqrt(int value)
    {
        if (value <= 1) {
            return value;
        }
        int accumulated = value >> 1;
        int result = (accumulated + (value / accumulated)) >> 1;
        do {
            accumulated = result;
            result = (accumulated + (value / accumulated)) >> 1;
        } while (accumulated > result);
        return accumulated;
    }
    

    double sqrtd(int x)
    {
        if (x == 0) {
            return cast(double) (0.0f);
        }
        if (x < 0) {
            return cast(double) (-1.0f);
        }
        double result = cast(double) (x);
        for (int index = 0; index < this.ACCURACY; index++) {
            result = (result + (cast(double) (x) / result)) / 2.0;
        }
        return result;
    }
    

    int abs(int value)
    {
        return ((value < 0) ? -value : value);
    }
    

    long abslong(long value)
    {
        return ((value < 0L) ? -value : value);
    }
    

    int min(int value, int value2)
    {
        return ((value <= value2) ? value : value2);
    }
    

    int max(int value, int value2)
    {
        return ((value >= value2) ? value : value2);
    }
}

