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
module org_allbinary_direction_DirectionFactory;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonPhoneStrings;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_direction_Direction;

class DirectionFactory : JObjectBase
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonPhoneStrings = org_allbinary_string_CommonPhoneStrings.CommonPhoneStrings;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias Direction = org_allbinary_direction_Direction.Direction;
    string NAME = "DIRECTION";
    Direction LEFT;
    Direction RIGHT;
    Direction DOWN;
    Direction UP;
    Direction UP_LEFT;
    Direction UP_RIGHT;
    Direction DOWN_LEFT;
    Direction DOWN_RIGHT;
    Direction NOT_BORDERED_WITH;
    Direction NO_DIRECTION;
    Direction TOP;
    Direction BOTTOM;
    Direction ALL_DIRECTION;
    private static __gshared DirectionFactory jcell_instance;
    private static ref DirectionFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new DirectionFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_DirectionFactory()
{
    this.LEFT = new Direction(CommonPhoneStrings.getInstance().LEFT, "WEST", 0, 1);
    this.RIGHT = new Direction(CommonPhoneStrings.getInstance().RIGHT, "EAST", 1, 0);
    this.DOWN = new Direction(CommonPhoneStrings.getInstance().DOWN, "SOUTH", 2, 0);
    this.UP = new Direction(CommonPhoneStrings.getInstance().UP, "NORTH", 3, 0);
    this.NOT_BORDERED_WITH = new Direction("NOT_BORDERED_WITH", "NOT_BORDERED_WITH", 8, 0);
    this.NO_DIRECTION = new Direction("NO_DIRECTION", "NO_DIRECTION", 9, 0);
    this.TOP = new Direction("TOP", "TOP", 10, 0);
    this.BOTTOM = new Direction("BOTTOM", "BOTTOM", 11, 0);
    this.ALL_DIRECTION = new Direction("ALL_DIRECTION", "ALL_DIRECTION", 12, 0);
}
    

    static DirectionFactory getInstance()
    {
        return DirectionFactory.instance;
    }
    

    this()
    {
        this.jfields_DirectionFactory();
        StringMaker stringBuffer = new StringMaker();
        CommonSeps commonSeps = CommonSeps.getInstance();
        this.UP_LEFT = new Direction("UP LEFT", jstr(stringBuffer.append(this.UP.getOtherName()).append(commonSeps.SPACE).append(this.LEFT.getOtherName())), 4, 0);
        stringBuffer.delete_(0, stringBuffer.length());
        this.UP_RIGHT = new Direction("UP RIGHT", jstr(stringBuffer.append(this.UP.getOtherName()).append(commonSeps.SPACE).append(this.RIGHT.getOtherName())), 5, 0);
        stringBuffer.delete_(0, stringBuffer.length());
        this.DOWN_LEFT = new Direction("DOWN LEFT", jstr(stringBuffer.append(this.DOWN.getOtherName()).append(commonSeps.SPACE).append(this.LEFT.getOtherName())), 6, 0);
        stringBuffer.delete_(0, stringBuffer.length());
        this.DOWN_RIGHT = new Direction("DOWN RIGHT", jstr(stringBuffer.append(this.DOWN.getOtherName()).append(commonSeps.SPACE).append(this.RIGHT.getOtherName())), 7, 0);
    }
}

