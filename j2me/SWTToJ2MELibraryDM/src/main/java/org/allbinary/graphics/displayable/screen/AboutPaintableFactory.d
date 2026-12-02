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
module org_allbinary_graphics_displayable_screen_AboutPaintableFactory;

import jall;
static import org_allbinary_game_paint_AboutPaintable;
static import org_allbinary_graphics_paint_NullPaintable;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_logic_string_StringUtil;

class AboutPaintableFactory : JObjectBase
{
    alias AboutPaintable = org_allbinary_game_paint_AboutPaintable.AboutPaintable;
    alias NullPaintable = org_allbinary_graphics_paint_NullPaintable.NullPaintable;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    Paintable[] paintableArray;
    private static __gshared AboutPaintableFactory jcell_instance;
    private static ref AboutPaintableFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new AboutPaintableFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AboutPaintableFactory()
{
    this.paintableArray = jtyped(cast(Paintable[])[NullPaintable.getInstance()]);
}
    

    static AboutPaintableFactory getInstance()
    {
        return AboutPaintableFactory.instance;
    }
    

    this()
    {
        this.jfields_AboutPaintableFactory();
        string[] INFO = jtyped(cast(string[])["Built with the", "AllBinary Platform", StringUtil.getInstance().EMPTY_STRING, "Comments or Questions:", "support@allbinary.com"]);
        string[] DEVELOPERS = jtyped(cast(string[])["Developed By:", "Travis Berthelot"]);
        this.paintableArray = AboutPaintable.getInstance(INFO, DEVELOPERS).getPaintableArrayInstance();
    }
}

