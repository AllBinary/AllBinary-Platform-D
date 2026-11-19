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
module org_allbinary_logic_math_vector_Vertex;

import jall;
static import org_allbinary_logic_math_BasicDecimal;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_math_PositionStrings;
static import org_allbinary_string_CommonSeps;

class Vertex : JObjectBase
{
    alias BasicDecimal = org_allbinary_logic_math_BasicDecimal.BasicDecimal;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias PositionStrings = org_allbinary_math_PositionStrings.PositionStrings;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    BasicDecimal x;
    BasicDecimal y;
    BasicDecimal z;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_Vertex()
{
    this.x = new BasicDecimal(0);
    this.y = new BasicDecimal(0);
    this.z = new BasicDecimal(0);
}
    

    this()
    {
        this.jfields_Vertex();
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        PositionStrings positionStrings = PositionStrings.getInstance();
        stringBuffer.append(positionStrings.X_LABEL);
        stringBuffer.append(jstr(this.x));
        stringBuffer.append(CommonSeps.getInstance().SPACE);
        stringBuffer.append(positionStrings.Y_LABEL);
        stringBuffer.append(jstr(this.y));
        stringBuffer.append(CommonSeps.getInstance().SPACE);
        stringBuffer.append(positionStrings.Z_LABEL);
        stringBuffer.append(jstr(this.z));
        return jstr(stringBuffer);
    }
}

