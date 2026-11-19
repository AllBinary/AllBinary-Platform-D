/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_animation_image_AnimationFactoryInitializationVisitor;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_math_PositionStrings;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_string_CommonSeps;

class AnimationFactoryInitializationVisitor : JObjectBase
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias PositionStrings = org_allbinary_math_PositionStrings.PositionStrings;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    int width;
    int height;
    int dx;
    int dy;
    int originalDx;
    int originalDy;
    

    void visit()
    {
    }
    

    override string toString()
    {
        CommonSeps commonSeps = CommonSeps.getInstance();
        CommonLabels commonLabels = CommonLabels.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(PositionStrings.getInstance().DX_LABEL).appendfloat(cast(float) (this.dx));
        stringBuffer.append(PositionStrings.getInstance().DY_LABEL).appendfloat(cast(float) (this.dy));
        stringBuffer.append(commonLabels.WIDTH_LABEL);
        stringBuffer.appendint(this.width);
        stringBuffer.append(commonSeps.SPACE);
        stringBuffer.append(commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(this.height);
        return jstr(stringBuffer);
    }
}

