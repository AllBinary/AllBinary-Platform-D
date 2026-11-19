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
module org_allbinary_graphics_color_ColorTemperatureUtil;

import jall;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_color_BasicColor;

class ColorTemperatureUtil : JObjectBase
{
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    private BasicColorFactory basicColorFactory;
    private static __gshared ColorTemperatureUtil jcell_instance;
    private static ref ColorTemperatureUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ColorTemperatureUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ColorTemperatureUtil()
{
    this.basicColorFactory = BasicColorFactory.getInstance();
}

this()
{
    this.jfields_ColorTemperatureUtil();
}
    

    static ColorTemperatureUtil getInstance()
    {
        return ColorTemperatureUtil.instance;
    }
    

    BasicColor getBasicColor(int thirdTemp)
    {
        BasicColor basicColor = this.basicColorFactory.RED;
        if (thirdTemp > 3700) {
            basicColor = this.basicColorFactory.PURPLE;
        } else if (thirdTemp > 3200) {
            basicColor = this.basicColorFactory.BLUE;
        } else if (thirdTemp > 2700) {
            basicColor = this.basicColorFactory.PUCE;
        } else if (thirdTemp > 2200) {
            basicColor = this.basicColorFactory.WHITE;
        } else if (thirdTemp > 1700) {
            basicColor = this.basicColorFactory.GREEN;
        } else if (thirdTemp > 1200) {
            basicColor = this.basicColorFactory.YELLOW;
        } else if (thirdTemp > 700) {
            basicColor = this.basicColorFactory.ORANGE;
        }
        return basicColor;
    }
}

