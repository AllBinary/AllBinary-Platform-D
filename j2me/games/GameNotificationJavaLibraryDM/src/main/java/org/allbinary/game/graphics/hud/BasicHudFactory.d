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
module org_allbinary_game_graphics_hud_BasicHudFactory;

import jall;

class BasicHudFactory : JObjectBase
{
    string DIRECTION_EXCEPTION = "Only Horizontal Direction is Allowed Currently";
    int VERTICAL = 0;
    int HORIZONTAL = 1;
    int BOTTOMLEFT = 0;
    int BOTTOMRIGHT = 1;
    int TOPLEFT = 2;
    int TOPRIGHT = 3;
    int BOTTOMCENTER = 4;
    int TOPCENTER = 5;
    int ABSOLUTE = 6;
    private static __gshared BasicHudFactory jcell_instance;
    private static ref BasicHudFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new BasicHudFactory();
}
    

    static BasicHudFactory getInstance()
    {
        return BasicHudFactory.instance;
    }
    

    this()
    {
    }
}

