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
module org_allbinary_input_motion_button_BaseTouchInput;

import jall;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListUtil;

class BaseTouchInput : JObjectBase
{
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    CommonStrings commonStrings;
    private BasicArrayListUtil basicArrayListUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BaseTouchInput()
{
    this.commonStrings = CommonStrings.getInstance();
    this.basicArrayListUtil = BasicArrayListUtil.getInstance();
}
    

    this()
    {
        this.jfields_BaseTouchInput();
    }
    

    BasicArrayList getList()
    {
        return this.basicArrayListUtil.getImmutableInstance();
    }
    

    override string toString()
    {
        return jclassName(this);
    }
}

