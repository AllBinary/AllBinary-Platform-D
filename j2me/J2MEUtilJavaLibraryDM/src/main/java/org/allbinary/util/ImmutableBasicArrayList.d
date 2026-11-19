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
module org_allbinary_util_ImmutableBasicArrayList;

import jall;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_util_BasicArrayListS;

class ImmutableBasicArrayList : org_allbinary_util_BasicArrayListS.BasicArrayListS
{
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias BasicArrayListS = org_allbinary_util_BasicArrayListS.BasicArrayListS;
    private string name;
    static if (__traits(hasMember, org_allbinary_util_BasicArrayListS.BasicArrayListS, "add")) alias add = org_allbinary_util_BasicArrayListS.BasicArrayListS.add;
    static if (__traits(hasMember, org_allbinary_util_BasicArrayListS.BasicArrayListS, "addAt")) alias addAt = org_allbinary_util_BasicArrayListS.BasicArrayListS.addAt;
    static if (__traits(hasMember, org_allbinary_util_BasicArrayListS.BasicArrayListS, "toString")) alias toString = org_allbinary_util_BasicArrayListS.BasicArrayListS.toString;
    

    this(string name, int size)
    {
        super(size);
        this.name = name;
    }
    

    override bool add(JObject e)
    {
        ForcedLogUtil.log(this.name, this);
        return true;
    }
    

    override void addAt(int index, JObject element)
    {
        ForcedLogUtil.log(this.name, this);
    }
    

    override string toString()
    {
        return this.name;
    }
}

