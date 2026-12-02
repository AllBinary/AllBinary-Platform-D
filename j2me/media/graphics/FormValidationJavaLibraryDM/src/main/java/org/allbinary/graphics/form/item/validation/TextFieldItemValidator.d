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
module org_allbinary_graphics_form_item_validation_TextFieldItemValidator;

import jall;
static import org_allbinary_graphics_form_item_ABTextFieldItem;
static import org_allbinary_logic_control_validate_ValidatorBase;
static import org_allbinary_logic_java_bool_BooleanFactory;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class TextFieldItemValidator : org_allbinary_logic_control_validate_ValidatorBase.ValidatorBase
{
    alias ABTextFieldItem = org_allbinary_graphics_form_item_ABTextFieldItem.ABTextFieldItem;
    alias ValidatorBase = org_allbinary_logic_control_validate_ValidatorBase.ValidatorBase;
    alias BooleanFactory = org_allbinary_logic_java_bool_BooleanFactory.BooleanFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    private ABTextFieldItem textFieldItem;
    private int min;
    private int max;
    private bool allowOnEmpty;
    static if (__traits(hasMember, org_allbinary_logic_control_validate_ValidatorBase.ValidatorBase, "isValid") && __traits(getOverloads, org_allbinary_logic_control_validate_ValidatorBase.ValidatorBase, "isValid").length > 0) alias isValid = org_allbinary_logic_control_validate_ValidatorBase.ValidatorBase.isValid;
    static if (__traits(hasMember, org_allbinary_logic_control_validate_ValidatorBase.ValidatorBase, "toList") && __traits(getOverloads, org_allbinary_logic_control_validate_ValidatorBase.ValidatorBase, "toList").length > 0) alias toList = org_allbinary_logic_control_validate_ValidatorBase.ValidatorBase.toList;
    

    this(ABTextFieldItem textFieldItem, int min, int max, bool allowOnEmpty)
    {
        this.textFieldItem = textFieldItem;
        this.min = min;
        this.max = max;
        this.allowOnEmpty = allowOnEmpty;
    }
    

    override Boolean isValid()
    {
        BooleanFactory booleanFactory = BooleanFactory.getInstance();
        Boolean result = booleanFactory.TRUE;
        string string_ = this.textFieldItem.getString();
        int textLength = jlength(string_);
        if ((textLength == 0 && this.allowOnEmpty) || textLength > this.min && textLength < this.max) {
        } else {
            if (textLength < this.min) {
                result = booleanFactory.FALSE;
            } else if (textLength > this.max) {
                result = booleanFactory.FALSE;
            }
        }
        return result;
    }
    

    override BasicArrayList toList()
    {
        BasicArrayList list = new BasicArrayListD();
        string string_ = this.textFieldItem.getString();
        int textLength = jlength(string_);
        if (textLength > this.min && textLength < this.max) {
        } else {
            string label = this.textFieldItem.getLabel();
            string name = jstring_substring(label, 0, jlength(label) - 2);
            if (textLength < this.min) {
                list.add(jbox(jstr(new StringMaker().append(name).append(" is to short"))));
            } else if (textLength > this.max) {
                list.add(jbox(jstr(new StringMaker().append(name).append(" is to long"))));
            }
        }
        return list;
    }
}

