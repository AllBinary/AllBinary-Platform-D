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
module org_allbinary_game_ai_ArtificialIntelligenceInterfaceFactoryInterfaceFactory;

import jall;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_game_ai_BasicAI;
static import org_allbinary_game_ai_ArtificialIntelligenceInterfaceFactoryInterface;

class ArtificialIntelligenceInterfaceFactoryInterfaceFactory : JObjectBase
{
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias BasicAI = org_allbinary_game_ai_BasicAI.BasicAI;
    alias ArtificialIntelligenceInterfaceFactoryInterface = org_allbinary_game_ai_ArtificialIntelligenceInterfaceFactoryInterface.ArtificialIntelligenceInterfaceFactoryInterface;
    private BasicArrayList list;
    private static __gshared ArtificialIntelligenceInterfaceFactoryInterfaceFactory jcell_SINGLETON;
    private static ref ArtificialIntelligenceInterfaceFactoryInterfaceFactory SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new ArtificialIntelligenceInterfaceFactoryInterfaceFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ArtificialIntelligenceInterfaceFactoryInterfaceFactory()
{
    this.list = BasicArrayListUtil.getInstance().getImmutableInstance();
}

this()
{
    this.jfields_ArtificialIntelligenceInterfaceFactoryInterfaceFactory();
}
    

    void clear()
    {
        this.list = new BasicArrayListD();
    }
    

    static ArtificialIntelligenceInterfaceFactoryInterfaceFactory getInstance()
    {
        return ArtificialIntelligenceInterfaceFactoryInterfaceFactory.SINGLETON;
    }
    

    ArtificialIntelligenceInterfaceFactoryInterface getInstanceFromCollection(ABHashtable hashtable)
    {
        Integer typeInteger = jcast!(Integer)(hashtable.get(BasicAI.ID));
        int type = typeInteger.intValue();
        ArtificialIntelligenceInterfaceFactoryInterface artificialIntelligenceInterfaceFactoryInterface = jcast!(ArtificialIntelligenceInterfaceFactoryInterface)(this.list.objectArray[type - 1]);
        return artificialIntelligenceInterfaceFactoryInterface;
    }
    

    void add(ArtificialIntelligenceInterfaceFactoryInterface artificialIntelligenceInterfaceFactoryInterface)
    {
        this.list.add(artificialIntelligenceInterfaceFactoryInterface);
    }
}

