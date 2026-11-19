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
module org_allbinary_graphics_paint_InitUpdatePaintableInterface;

import jall;
static import org_allbinary_init_InitInterface;
static import org_allbinary_init_UpdateInterface;
static import org_allbinary_graphics_paint_PaintableInterface;

interface InitUpdatePaintableInterface : JObject, org_allbinary_init_InitInterface.InitInterface, org_allbinary_init_UpdateInterface.UpdateInterface, org_allbinary_graphics_paint_PaintableInterface.PaintableInterface
{
    alias InitInterface = org_allbinary_init_InitInterface.InitInterface;
    alias UpdateInterface = org_allbinary_init_UpdateInterface.UpdateInterface;
    alias PaintableInterface = org_allbinary_graphics_paint_PaintableInterface.PaintableInterface;
}

