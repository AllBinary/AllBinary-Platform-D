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
module org_allbinary_init_Init;

import jall;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_init_InitInterface;

class Init : JObjectBase, org_allbinary_init_InitInterface.InitInterface
{
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias InitInterface = org_allbinary_init_InitInterface.InitInterface;
    CommonStrings commonStrings;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_Init()
{
    this.commonStrings = CommonStrings.getInstance();
}

this()
{
    this.jfields_Init();
}
    

    void init_()
    {
    }
}

