/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_util_BasicArrayListS;

import jall;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_util_BasicArrayList;

class BasicArrayListS : org_allbinary_util_BasicArrayList.BasicArrayList
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    

    this(int size)
    {
        super(NullUtil.getInstance().NULL_OBJECT_ARRAY);
        if (size < 0) {
            throw jthrowable(new JIllegalArgumentException(jstr(new StringMaker().append("Init Size Exception: ").appendint(size))));
        }
        this.objectArray = new JObject[](size);
    }
}

