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
module org_allbinary_direction_DirectionUtil;

import jall;
static import org_allbinary_math_Angle;
static import org_allbinary_math_AngleFactory;
static import org_allbinary_direction_DirectionFactory;
static import org_allbinary_direction_Direction;

class DirectionUtil : JObjectBase
{
    alias Angle = org_allbinary_math_Angle.Angle;
    alias AngleFactory = org_allbinary_math_AngleFactory.AngleFactory;
    alias DirectionFactory = org_allbinary_direction_DirectionFactory.DirectionFactory;
    alias Direction = org_allbinary_direction_Direction.Direction;
    private Angle[] directionArray;
    private Angle[] directionArray2;
    private static __gshared DirectionUtil jcell_instance;
    private static ref DirectionUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new DirectionUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_DirectionUtil()
{
    this.directionArray = new Angle[](10);
    this.directionArray2 = new Angle[](10);
}
    

    static DirectionUtil getInstance()
    {
        return DirectionUtil.instance;
    }
    

    this()
    {
        this.jfields_DirectionUtil();
        AngleFactory angleFactory = AngleFactory.getInstance();
        DirectionFactory directionFactory = DirectionFactory.getInstance();
        this.directionArray[directionFactory.LEFT.getValue()] = angleFactory.LEFT;
        this.directionArray[directionFactory.RIGHT.getValue()] = angleFactory.RIGHT;
        this.directionArray[directionFactory.UP.getValue()] = angleFactory.UP;
        this.directionArray[directionFactory.DOWN.getValue()] = angleFactory.DOWN;
        this.directionArray2[directionFactory.LEFT.getValue()] = angleFactory.LEFT;
        this.directionArray2[directionFactory.RIGHT.getValue()] = angleFactory.RIGHT;
        this.directionArray2[directionFactory.UP.getValue()] = angleFactory.UP;
        this.directionArray2[directionFactory.DOWN.getValue()] = angleFactory.DOWN;
    }
    

    Angle getAngle(Direction direction)
    {
        return this.directionArray2[direction.getValue()];
    }
    

    Angle getFrameAngle(Direction direction)
    {
        return this.directionArray[direction.getValue()];
    }
}

