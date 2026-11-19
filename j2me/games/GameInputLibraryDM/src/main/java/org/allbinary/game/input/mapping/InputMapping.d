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
module org_allbinary_game_input_mapping_InputMapping;

import jall;
static import org_allbinary_game_input_Input;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_game_input_mapping_InputToGameKeyMapping;

class InputMapping : JObjectBase
{
    alias Input = org_allbinary_game_input_Input.Input;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias InputToGameKeyMapping = org_allbinary_game_input_mapping_InputToGameKeyMapping.InputToGameKeyMapping;
    LogUtil logUtil;
    CommonStrings commonStrings;
    private ABHashtable hashtable;
    private BasicArrayList mappedList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_InputMapping()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.hashtable = StdUtil.getInstance().createHashtable();
    this.mappedList = new BasicArrayListD();
}
    

    this()
    {
        this.jfields_InputMapping();
    }
    

    int getTotalMapped()
    {
        return this.hashtable.size();
    }
    

    bool isDefaultNew()
    {
        return false;
    }
    

    InputToGameKeyMapping getDefault()
    {
        return InputToGameKeyMapping.getNullInstance();
    }
    

    void removeAll()
    {
        this.hashtable.clear();
        this.mappedList.clear();
    }
    

    void remove(Input input, Input mappedToInput)
    {
        StringMaker stringBuffer = new StringMaker();
        StringUtil stringUtil = StringUtil.getInstance();
        stringBuffer.append(CommonLabels.getInstance().START_LABEL);
        stringBuffer.append(stringUtil.toString(input));
        stringBuffer.append(" == ");
        stringBuffer.append(stringUtil.toString(mappedToInput));
        this.logUtil.putF(jstr(stringBuffer), this, "InputMapping::remove");
        BasicArrayList list = this.getMappedInput(input);
        if (list.contains(mappedToInput)) {
            list.remove(mappedToInput);
            this.mappedList.remove(mappedToInput);
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append("Removed: ");
            stringBuffer.append(stringUtil.toString(input));
            stringBuffer.append(" == ");
            stringBuffer.append(stringUtil.toString(mappedToInput));
            this.logUtil.putF(jstr(stringBuffer), this, "InputMapping::remove");
        } else {
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append("Not Deleted: ");
            stringBuffer.append(stringUtil.toString(input));
            stringBuffer.append(" == ");
            stringBuffer.append(stringUtil.toString(mappedToInput));
            this.logUtil.putF(jstr(stringBuffer), this, "InputMapping::remove");
        }
    }
    

    void addMapping(InputToGameKeyMapping inputToGameKeyMapping)
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
    

    void add(Input input, Input mappedToInput)
    {
        BasicArrayList list = this.getMappedInput(input);
        if (!list.contains(mappedToInput)) {
            list.add(mappedToInput);
            this.mappedList.add(mappedToInput);
        }
    }
    

    bool isMapped(Input input)
    {
        return this.mappedList.contains(input);
    }
    

    BasicArrayList getMappedInput(Input id)
    {
        JObject mappingInputCanBeNullList = this.hashtable.get(id);
        if (mappingInputCanBeNullList is null) {
            BasicArrayList list = new BasicArrayListD();
            this.hashtable.put(id, list);
            return list;
        }
        return jcast!(BasicArrayList)(mappingInputCanBeNullList);
    }
    

    ABHashtable getHashtable()
    {
        return this.hashtable;
    }
}

