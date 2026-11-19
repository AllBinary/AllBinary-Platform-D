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
module org_allbinary_direction_Direction;

import jall;
static import org_allbinary_logic_string_StringMaker;

class Direction : JObjectBase
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    private string name;
    private string otherName;
    private int value;
    private int frameFactor;
    private static __gshared Direction[] jcell_directionArray;
    private static ref Direction[] directionArray() { jclinit(); return jcell_directionArray; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_directionArray = new Direction[](13);
}
    

    this(string name, string otherName, int value, int frameFactor)
    {
        this.name = name;
        this.otherName = otherName;
        this.value = value;
        this.frameFactor = frameFactor;
        Direction.directionArray[value] = this;
    }
    

    static Direction getInstance(int direction)
    {
        return Direction.directionArray[direction];
    }
    

    int getValue()
    {
        return this.value;
    }
    

    int getFrameFactor()
    {
        return this.frameFactor;
    }
    

    string getOtherName()
    {
        return this.otherName;
    }
    

    string getName()
    {
        return this.name;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("Direction: ");
        stringBuffer.append(this.getName());
        stringBuffer.append(" Or: ");
        stringBuffer.append(this.getOtherName());
        stringBuffer.append(" Value: ");
        stringBuffer.appendint(this.value);
        return jstr(stringBuffer);
    }
}

