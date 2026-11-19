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
module org_allbinary_logic_util_cache_ImageCacheable;

import jall;
static import org_allbinary_logic_string_StringUtil;

class ImageCacheable : JObjectBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    private string name;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ImageCacheable()
{
    this.name = StringUtil.getInstance().EMPTY_STRING;
}
    

    this(string name, JObject anyType)
    {
        this.jfields_ImageCacheable();
    }
    

    JObject getKey()
    {
        return jbox(this.name);
    }
    

    override string toString()
    {
        return this.name;
    }
}

