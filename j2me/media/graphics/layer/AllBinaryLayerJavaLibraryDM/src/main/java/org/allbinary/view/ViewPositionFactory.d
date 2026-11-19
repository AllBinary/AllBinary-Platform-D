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
module org_allbinary_view_ViewPositionFactory;

import jall;
static import org_allbinary_view_ViewPositionFactoryInterface;
static import org_allbinary_view_ViewPosition;
static import org_allbinary_view_ViewPositionBase;

class ViewPositionFactory : JObjectBase, org_allbinary_view_ViewPositionFactoryInterface.ViewPositionFactoryInterface
{
    alias ViewPositionFactoryInterface = org_allbinary_view_ViewPositionFactoryInterface.ViewPositionFactoryInterface;
    alias ViewPosition = org_allbinary_view_ViewPosition.ViewPosition;
    alias ViewPositionBase = org_allbinary_view_ViewPositionBase.ViewPositionBase;
    

    ViewPositionBase getInstance()
    {
        return ViewPosition.getInstanceD();
    }
}

