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
module org_allbinary_graphics_font_UpdateMyFontProcessor;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;

class UpdateMyFontProcessor : org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    private UpdateMyFontInterface updateMeasurementProcessor;
    static if (__traits(hasMember, org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor, "process") && __traits(getOverloads, org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor, "process").length > 0) alias process = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor.process;
    

    this(UpdateMyFontInterface keyValueDrawCharArray)
    {
        this.updateMeasurementProcessor = keyValueDrawCharArray;
    }
    

    override void process(Graphics graphics)
    {
        this.updateMeasurementProcessor.updateMeasurement(graphics);
    }
}

