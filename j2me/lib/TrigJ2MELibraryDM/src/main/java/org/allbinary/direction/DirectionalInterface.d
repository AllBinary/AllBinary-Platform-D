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
module org_allbinary_direction_DirectionalInterface;

import jall;
static import org_allbinary_math_Angle;
static import org_allbinary_direction_Direction;

interface DirectionalInterface : JObject
{
    alias Angle = org_allbinary_math_Angle.Angle;
    alias Direction = org_allbinary_direction_Direction.Direction;
    void setFrameByDirection(Direction direction);
    void setFrameToAngle(Angle angle);
    void adjustFrameToAngle(Angle newAngle);
    void adjustFrame(short angle);
}

