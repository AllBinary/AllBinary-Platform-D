/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_graphics_GraphicsStrings;

import jall;

class GraphicsStrings : JObjectBase
{
    string ANIMATION = "animation";
    string ANGLE = "angle";
    string MOVEMENT_ANGLE = "movement_angle";
    string ROTATION = "rotation";
    string OPACITY = "opacity";
    string HTML = "HTML";
    string WIDTH = "width";
    string HEIGHT = "height";
    private static __gshared GraphicsStrings jcell_instance;
    private static ref GraphicsStrings instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GraphicsStrings();
}
    

    static GraphicsStrings getInstance()
    {
        return GraphicsStrings.instance;
    }
}

