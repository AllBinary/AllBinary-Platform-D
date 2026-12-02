/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
module org_allbinary_animation_ShapeTypeFactory;

import jall;
static import org_allbinary_animation_ShapeType;

class ShapeTypeFactory : JObjectBase
{
    alias ShapeType = org_allbinary_animation_ShapeType.ShapeType;
    string KEY_LINE = "line";
    string KEY_CIRCLE = "circle";
    string KEY_RECTANGLE = "rectangle";
    string KEY_RECT = "rect";
    ShapeType LINE;
    ShapeType CIRCLE;
    ShapeType RECTANGLE;
    private static __gshared ShapeTypeFactory jcell_instance;
    private static ref ShapeTypeFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ShapeTypeFactory();
}
    

    static ShapeTypeFactory getInstance()
    {
        return ShapeTypeFactory.instance;
    }
    

    this()
    {
        this.LINE = new ShapeType(this.KEY_LINE);
        this.CIRCLE = new ShapeType(this.KEY_CIRCLE);
        this.RECTANGLE = new ShapeType(this.KEY_RECTANGLE);
    }
}

