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
module org_allbinary_PostGameCommandFactory;

import jall;
static import javax_microedition_lcdui_Canvas;

class PostGameCommandFactory : JObjectBase
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    private static __gshared PostGameCommandFactory jcell_instance;
    private static ref PostGameCommandFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PostGameCommandFactory();
}
    

    static PostGameCommandFactory getInstance()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void addCommands(Canvas canvas)
    {
    }
}

