// Generated Code Do Not Modify
module org_allbinary_animation_FixedPoint;

import jall;

class FixedPoint : JObjectBase
{
    int ONE;
    private static __gshared FixedPoint jcell_instance;
    private static ref FixedPoint instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new FixedPoint();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_FixedPoint()
{
    this.ONE = 1 << 16;
}

this()
{
    this.jfields_FixedPoint();
}
    

    static FixedPoint getInstance()
    {
        return FixedPoint.instance;
    }
    

    int toFixed(double val)
    {
        return jdoubleToInt((val * 65536.0));
    }
    

    int toFixed(float val)
    {
        return jdoubleToInt((val * 65536.0f));
    }
    

    int mul(int a, int b)
    {
        return cast(int) (((cast(long) (a) * cast(long) (b)) >> 16));
    }
    

    int div(int a, int b)
    {
        return cast(int) ((((cast(long) (a)) << 16) / cast(long) (b)));
    }
    

    int toInt(int fixed)
    {
        return fixed >> 16;
    }
}

