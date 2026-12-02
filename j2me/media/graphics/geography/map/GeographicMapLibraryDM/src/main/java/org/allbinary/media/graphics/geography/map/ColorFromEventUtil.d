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
module org_allbinary_media_graphics_geography_map_ColorFromEventUtil;

import jall;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;

class ColorFromEventUtil : JObjectBase
{
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias GeographicMapCompositeInterface = org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface.GeographicMapCompositeInterface;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    private BasicColor YELLOW;
    int COLOR_INT;
    private static __gshared ColorFromEventUtil jcell_instance;
    private static ref ColorFromEventUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ColorFromEventUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ColorFromEventUtil()
{
    this.YELLOW = BasicColorFactory.getInstance().YELLOW;
    this.COLOR_INT = this.YELLOW.intValue();
}

this()
{
    this.jfields_ColorFromEventUtil();
}
    

    static ColorFromEventUtil getInstance()
    {
        return ColorFromEventUtil.instance;
    }
    

    BasicColor getForegroundColor(AllBinaryGameCanvas gameCanvasInterface)
    {
        BasicColor color = this.YELLOW;
        GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(gameCanvasInterface.getLayerManager());
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        if (geographicMapInterface !is null) {
            BasicColor foregroundBasicColor = geographicMapInterface.getForegroundBasicColor();
            color = foregroundBasicColor;
        }
        return color;
    }
}

