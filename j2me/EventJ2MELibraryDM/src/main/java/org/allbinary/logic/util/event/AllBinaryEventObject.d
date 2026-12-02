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
module org_allbinary_logic_util_event_AllBinaryEventObject;

import jall;
static import org_allbinary_logic_NullUtil;

class AllBinaryEventObject : JObjectBase
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    private JObject source;
    private static __gshared AllBinaryEventObject jcell_NULL_EVENT;
    static ref AllBinaryEventObject NULL_EVENT() { jclinit(); return jcell_NULL_EVENT; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_EVENT = new AllBinaryEventObject(NullUtil.getInstance().NULL_OBJECT);
}
    

    this(JObject anyType)
    {
        this.source = anyType;
    }
    

    JObject getSource()
    {
        return jboxAny(this.source);
    }
    

    void setSource(JObject source)
    {
        this.source = source;
    }
}

