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
module org_allbinary_device_GraphicsInterface;

import jall;
static import javax_microedition_lcdui_Font;
static import org_allbinary_graphics_font_FontDebugBase;

interface GraphicsInterface : JObject
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias FontDebugBase = org_allbinary_graphics_font_FontDebugBase.FontDebugBase;
    void setFontDebug(Font font, FontDebugBase fontDebug);
}

