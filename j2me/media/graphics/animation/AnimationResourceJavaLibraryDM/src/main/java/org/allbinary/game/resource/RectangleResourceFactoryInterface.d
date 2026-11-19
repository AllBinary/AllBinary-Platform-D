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
module org_allbinary_game_resource_RectangleResourceFactoryInterface;

import jall;
static import org_allbinary_graphics_Rectangle;

interface RectangleResourceFactoryInterface : JObject
{
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    Rectangle getRectangle(string resource);
    Rectangle[][] getRectangleArrayOfArrays(string resource);
}

