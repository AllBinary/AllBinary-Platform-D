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
module org_allbinary_view_CenterStaticViewPositionFactory;

import jall;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_view_StaticViewPosition;
static import org_allbinary_view_ViewPositionBase;

class CenterStaticViewPositionFactory : JObjectBase
{
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias StaticViewPosition = org_allbinary_view_StaticViewPosition.StaticViewPosition;
    alias ViewPositionBase = org_allbinary_view_ViewPositionBase.ViewPositionBase;
    

    this()
    {
    }
    

    ViewPositionBase getInstance(int z)
    {
        DisplayInfoSingleton displayInfoSingleton = DisplayInfoSingleton.getInstance();
        return new StaticViewPosition((displayInfoSingleton.getLastWidth() >> 1), (displayInfoSingleton.getLastHeight() >> 1), z);
    }
}

