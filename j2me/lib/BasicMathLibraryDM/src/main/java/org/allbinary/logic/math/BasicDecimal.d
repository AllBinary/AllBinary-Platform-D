/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
module org_allbinary_logic_math_BasicDecimal;

import jall;
static import org_allbinary_logic_math_ScaleFactorFactory;

class BasicDecimal : JObjectBase
{
    alias ScaleFactorFactory = org_allbinary_logic_math_ScaleFactorFactory.ScaleFactorFactory;
    private long units;
    private int scaled;
    private int factor;
    private int factorValue;
    private static __gshared BasicDecimal jcell_ZERO_BIGDECIMAL;
    static ref BasicDecimal ZERO_BIGDECIMAL() { jclinit(); return jcell_ZERO_BIGDECIMAL; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_ZERO_BIGDECIMAL = new BasicDecimal(0);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicDecimal()
{
    this.factor = ScaleFactorFactory.getInstance().DEFAULT_SCALE_FACTOR;
    this.factorValue = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE;
}
    

    static BasicDecimal createBigDecimal(BasicDecimal bigDecimal)
    {
        return new BasicDecimal(bigDecimal.getUnscaled());
    }
    

    this(long units)
    {
        this.jfields_BasicDecimal();
        this.units = units;
        this.updateScaled();
    }
    

    void setint(int value)
    {
        this.units = cast(long) (value);
        this.updateScaled();
    }
    

    void setlong(long value)
    {
        this.units = value;
        this.updateScaled();
    }
    

    void set(BasicDecimal bigDecimal)
    {
        this.units = bigDecimal.getUnscaled();
        this.updateScaled();
    }
    

    void addint(int value)
    {
        this.units = this.units + cast(long) (value);
        this.updateScaled();
    }
    

    void addlong(long value)
    {
        this.units = this.units + value;
        this.updateScaled();
    }
    

    void add(BasicDecimal bigDecimal)
    {
        this.units = this.units + bigDecimal.getUnscaled();
        this.updateScaled();
    }
    

    void subtractint(int value)
    {
        this.units = this.units - cast(long) (value);
        this.updateScaled();
    }
    

    void subtractlong(long value)
    {
        this.units = this.units - value;
        this.updateScaled();
    }
    

    void subtract(BasicDecimal bigDecimal)
    {
        this.units = this.units - bigDecimal.getUnscaled();
        this.updateScaled();
    }
    

    void multiplyint(int value)
    {
        this.units = this.units * cast(long) (value);
        this.updateScaled();
    }
    

    void multiplylong(long value)
    {
        this.units = this.units * value;
        this.updateScaled();
    }
    

    void multiply(BasicDecimal bigDecimal)
    {
        this.units = this.units * bigDecimal.getUnscaled();
        this.updateScaled();
    }
    

    void divideint(int value)
    {
        this.units = this.units / cast(long) (value);
        this.updateScaled();
    }
    

    void dividelong(long value)
    {
        this.units = this.units / value;
        this.updateScaled();
    }
    

    void divide(BasicDecimal bigDecimal)
    {
        this.units = this.units / bigDecimal.getUnscaled();
        this.updateScaled();
    }
    

    long getUnscaled()
    {
        return this.units;
    }
    

    private void updateScaled()
    {
        this.scaled = cast(int) ((this.units / cast(long) (this.factorValue)));
    }
    

    int getScaled()
    {
        return this.scaled;
    }
    

    override string toString()
    {
        return Long.toString(this.units);
    }
    

    int getScaledFactor()
    {
        return this.factor;
    }
    

    int getScaledFactorValue()
    {
        return this.factorValue;
    }
}

