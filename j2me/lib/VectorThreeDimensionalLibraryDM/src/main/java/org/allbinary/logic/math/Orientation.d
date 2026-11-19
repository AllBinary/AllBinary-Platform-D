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
module org_allbinary_logic_math_Orientation;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_math_BasicDecimal;

class Orientation : JObjectBase
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias BasicDecimal = org_allbinary_logic_math_BasicDecimal.BasicDecimal;
    BasicDecimal yaw;
    BasicDecimal pitch;
    BasicDecimal roll;
    private static __gshared Orientation jcell_NONE;
    static ref Orientation NONE() { jclinit(); return jcell_NONE; }
    private static __gshared Orientation jcell_SINGLETON;
    private static ref Orientation SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NONE = new Orientation(0, 0, 0);
    jcell_SINGLETON = new Orientation(0, 0, 0);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_Orientation()
{
    this.yaw = new BasicDecimal(0);
    this.pitch = new BasicDecimal(0);
    this.roll = new BasicDecimal(0);
}
    

    static Orientation getInstance(int yaw, int pitch, int roll)
    {
        Orientation.SINGLETON.yaw.setint(yaw);
        Orientation.SINGLETON.pitch.setint(pitch);
        Orientation.SINGLETON.roll.setint(roll);
        return Orientation.SINGLETON;
    }
    

    this(int yaw, int pitch, int roll)
    {
        this.jfields_Orientation();
        this.yaw.setint(yaw);
        this.pitch.setint(pitch);
        this.roll.setint(roll);
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("Y: ");
        stringBuffer.append(jstr(this.yaw));
        stringBuffer.append(" P: ");
        stringBuffer.append(jstr(this.pitch));
        stringBuffer.append(" R: ");
        stringBuffer.append(jstr(this.roll));
        return jstr(stringBuffer);
    }
}

