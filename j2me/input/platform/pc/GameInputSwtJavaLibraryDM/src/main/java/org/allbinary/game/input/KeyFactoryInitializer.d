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
module org_allbinary_game_input_KeyFactoryInitializer;

import jall;
static import org_allbinary_init_Init;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;

class KeyFactoryInitializer : org_allbinary_init_Init.Init
{
    alias Init = org_allbinary_init_Init.Init;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    LogUtil logUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_KeyFactoryInitializer()
{
    this.logUtil = LogUtil.getInstance();
}

this()
{
    this.jfields_KeyFactoryInitializer();
}
    static if (__traits(hasMember, org_allbinary_init_Init.Init, "init_") && __traits(getOverloads, org_allbinary_init_Init.Init, "init_").length > 0) alias init_ = org_allbinary_init_Init.Init.init_;
    

    override void init_()
    {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.INIT);
        SmallIntegerSingletonFactory.getInstance().initWithRange(0x2D0, 6);
    }
}

