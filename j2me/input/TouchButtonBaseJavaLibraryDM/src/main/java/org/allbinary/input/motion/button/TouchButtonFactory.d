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
module org_allbinary_input_motion_button_TouchButtonFactory;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListUtil;

class TouchButtonFactory : JObjectBase
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    private BasicArrayList LIST;
    private BasicArrayList list;
    private BasicArrayList savedList;
    private bool saved = false;
    private static __gshared TouchButtonFactory jcell_SINGLETON;
    private static ref TouchButtonFactory SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new TouchButtonFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TouchButtonFactory()
{
    this.LIST = BasicArrayListUtil.getInstance().getImmutableInstance();
    this.list = this.LIST;
    this.savedList = this.LIST;
}
    

    static TouchButtonFactory getInstance()
    {
        return TouchButtonFactory.SINGLETON;
    }
    

    this()
    {
        this.jfields_TouchButtonFactory();
    }
    

    void defaultList()
    {
        this.list = this.LIST;
        this.toggle(false, this.LIST);
    }
    

    void toggle(bool save, BasicArrayList list)
    {
        if (list !is BasicArrayListUtil.getInstance().getImmutableInstance()) {
            this.savedList = list;
            if (!this.saved) {
                this.list = this.savedList;
            }
        } else {
            if (save) {
                if (!this.saved) {
                    this.saved = true;
                    this.savedList = this.list;
                    this.list = this.LIST;
                } else {
                }
            } else {
                this.list = this.savedList;
                this.saved = false;
            }
        }
    }
    

    void setList(BasicArrayList list)
    {
        if (list is null) {
            throw jthrowable(new JException("Null List"));
        }
        this.list = list;
    }
    

    BasicArrayList getList()
    {
        return this.list;
    }
}

