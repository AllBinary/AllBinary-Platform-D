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
module org_allbinary_game_layer_identification_GroupLayerManagerListener;

import jall;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_identification_GroupInterfaceCompositeInterface;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_event_LayerManagerEvent;
static import org_allbinary_layer_event_LayerManagerEventHandler;
static import org_allbinary_layer_event_LayerManagerEventListener;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class GroupLayerManagerListener : org_allbinary_layer_event_LayerManagerEventListener.LayerManagerEventListener
{
    alias Group = org_allbinary_game_identification_Group.Group;
    alias GroupInterfaceCompositeInterface = org_allbinary_game_identification_GroupInterfaceCompositeInterface.GroupInterfaceCompositeInterface;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias LayerManagerEvent = org_allbinary_layer_event_LayerManagerEvent.LayerManagerEvent;
    alias LayerManagerEventHandler = org_allbinary_layer_event_LayerManagerEventHandler.LayerManagerEventHandler;
    alias LayerManagerEventListener = org_allbinary_layer_event_LayerManagerEventListener.LayerManagerEventListener;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    LogUtil logUtil;
    private BasicArrayList list;
    private static __gshared GroupLayerManagerListener jcell_SINGLETON;
    private static ref GroupLayerManagerListener SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new GroupLayerManagerListener();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GroupLayerManagerListener()
{
    this.logUtil = LogUtil.getInstance();
    this.list = new BasicArrayListD();
}
    static if (__traits(hasMember, org_allbinary_layer_event_LayerManagerEventListener.LayerManagerEventListener, "onEvent") && __traits(getOverloads, org_allbinary_layer_event_LayerManagerEventListener.LayerManagerEventListener, "onEvent").length > 0) alias onEvent = org_allbinary_layer_event_LayerManagerEventListener.LayerManagerEventListener.onEvent;
    static if (__traits(hasMember, org_allbinary_layer_event_LayerManagerEventListener.LayerManagerEventListener, "onCreateLayerManagerEvent") && __traits(getOverloads, org_allbinary_layer_event_LayerManagerEventListener.LayerManagerEventListener, "onCreateLayerManagerEvent").length > 0) alias onCreateLayerManagerEvent = org_allbinary_layer_event_LayerManagerEventListener.LayerManagerEventListener.onCreateLayerManagerEvent;
    static if (__traits(hasMember, org_allbinary_layer_event_LayerManagerEventListener.LayerManagerEventListener, "onDeleteLayerManagerEvent") && __traits(getOverloads, org_allbinary_layer_event_LayerManagerEventListener.LayerManagerEventListener, "onDeleteLayerManagerEvent").length > 0) alias onDeleteLayerManagerEvent = org_allbinary_layer_event_LayerManagerEventListener.LayerManagerEventListener.onDeleteLayerManagerEvent;
    

    static GroupLayerManagerListener getInstance()
    {
        return GroupLayerManagerListener.SINGLETON;
    }
    

    this()
    {
        this.jfields_GroupLayerManagerListener();
        LayerManagerEventHandler.getInstance().addListener(this);
    }
    

    void clear()
    {
        BasicArrayList groupList;
        int size = this.list.size();
        for (int index = size - 1; index >= 0; index--) {
            groupList = jcast!(BasicArrayList)(this.list.objectArray[index]);
            groupList.clear();
        }
    }
    

    int getGroupSizeFromInterface(GroupInterfaceCompositeInterface groupInterfaceCompositeInterface)
    {
        Group[] groupInterfaceArray = groupInterfaceCompositeInterface.getGroupInterface();
        return this.getGroupSize(groupInterfaceArray[0]);
    }
    

    int getGroupSize(Group groupInterface)
    {
        int id = cast(int) (groupInterface.getGroupId());
        return this.getGroupSizeById(id);
    }
    

    BasicArrayList getList(Group groupInterface)
    {
        int id = cast(int) (groupInterface.getGroupId());
        return this.getListById(id);
    }
    

    private BasicArrayList getListById(int groupId)
    {
        BasicArrayList groupList = jcast!(BasicArrayList)(this.list.objectArray[groupId]);
        return groupList;
    }
    

    private int getGroupSizeById(int groupId)
    {
        BasicArrayList groupList = jcast!(BasicArrayList)(this.list.objectArray[groupId]);
        int size = groupList.size();
        return size;
    }
    

    bool areAllOtherGroupsEmpty(Group groupInterface)
    {
        int id = cast(int) (groupInterface.getGroupId());
        int size = this.list.size();
        for (int index = size - 1; index >= 0; index--) {
            if (id != index) {
                int groupSize = this.getGroupSizeById(index);
                if (groupSize != 0) {
                    this.logUtil.putF(jstr(new StringMaker().append("Group Size: ").appendint(groupSize)), this, "areAllOtherGroupsEmpty");
                    return false;
                }
            }
        }
        return true;
    }
    

    private bool isIdInList(int id, BasicArrayList excludeGroupList)
    {
        int size = excludeGroupList.size();
        Group[] groupInterfaceArray;
        Group groupInterface;
        int groupId;
        for (int index = size - 1; index >= 0; index--) {
            groupInterfaceArray = jarrayOf!(Group[])(excludeGroupList.objectArray[index]);
            int size2 = cast(int) groupInterfaceArray.length;
            for (int index2 = 0; index2 < size2; index2++) {
                groupInterface = groupInterfaceArray[index2];
                groupId = cast(int) (groupInterface.getGroupId());
                if (groupId == id) {
                    return true;
                }
            }
        }
        return false;
    }
    

    bool areAllOtherGroupsLessThan(BasicArrayList excludeGroupList, int maxSize)
    {
        int size = this.list.size();
        for (int index = size - 1; index >= 0; index--) {
            if (!this.isIdInList(index, excludeGroupList)) {
                int groupSize = this.getGroupSizeById(index);
                if (groupSize >= maxSize) {
                    return false;
                }
            }
        }
        return true;
    }
    

    void init_(int total)
    {
        while (this.list.size() <= total + 1) {
            this.list.add(new BasicArrayListD());
        }
    }
    

    override void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    override void onCreateLayerManagerEvent(LayerManagerEvent layerManagerEvent)
    {
        AllBinaryLayer layerInterface = layerManagerEvent.getLayerInterface();
        Group[] groupInterfaceArray = layerInterface.getGroupInterface();
        int size = cast(int) groupInterfaceArray.length;
        int id;
        BasicArrayList groupList;
        for (int index = 0; index < size; index++) {
            id = cast(int) (groupInterfaceArray[index].getGroupId());
            groupList = jcast!(BasicArrayList)(this.list.objectArray[id]);
            if (groupList is null) {
                this.logUtil.putF(jstr(new StringMaker().append("id: ").appendint(id)), this, "onCreateLayerManagerEvent");
            }
            if (!groupList.contains(layerInterface)) {
                groupList.add(layerInterface);
            } else {
            }
        }
    }
    

    override void onDeleteLayerManagerEvent(LayerManagerEvent layerManagerEvent)
    {
        AllBinaryLayer layerInterface = layerManagerEvent.getLayerInterface();
        Group[] groupInterfaceArray = layerInterface.getGroupInterface();
        int size = cast(int) groupInterfaceArray.length;
        int id;
        BasicArrayList groupList;
        for (int index = 0; index < size; index++) {
            id = cast(int) (groupInterfaceArray[index].getGroupId());
            groupList = jcast!(BasicArrayList)(this.list.objectArray[id]);
            groupList.remove(layerInterface);
        }
    }
    

    void log()
    {
        StringMaker stringBuffer = new StringMaker();
        string GROUP = "Group: ";
        string SPACE = CommonSeps.getInstance().SPACE;
        string TOTAL_LABEL = CommonLabels.getInstance().TOTAL_LABEL;
        int size = this.list.size();
        for (int index = size - 1; index >= 0; index--) {
            BasicArrayList groupList = jcast!(BasicArrayList)(this.list.objectArray[index]);
            stringBuffer.append(GROUP);
            stringBuffer.appendint(index);
            stringBuffer.append(SPACE);
            stringBuffer.append(TOTAL_LABEL);
            stringBuffer.appendint(groupList.size());
            stringBuffer.append(SPACE);
        }
        this.logUtil.putF(jstr(stringBuffer), this, "log");
    }
}

