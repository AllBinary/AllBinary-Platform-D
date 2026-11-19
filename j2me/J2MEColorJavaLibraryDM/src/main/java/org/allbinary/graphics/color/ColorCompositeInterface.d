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
module org_allbinary_graphics_color_ColorCompositeInterface;

import jall;
static import org_allbinary_graphics_color_BasicColorCompositeSetterInterface;
static import org_allbinary_graphics_color_BasicColor;

interface ColorCompositeInterface : JObject, org_allbinary_graphics_color_BasicColorCompositeSetterInterface.BasicColorCompositeSetterInterface
{
    alias BasicColorCompositeSetterInterface = org_allbinary_graphics_color_BasicColorCompositeSetterInterface.BasicColorCompositeSetterInterface;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    BasicColor getBasicColorP();
}

