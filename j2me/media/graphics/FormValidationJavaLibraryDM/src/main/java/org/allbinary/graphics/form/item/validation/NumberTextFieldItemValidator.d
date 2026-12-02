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
module org_allbinary_graphics_form_item_validation_NumberTextFieldItemValidator;

import jall;
static import org_allbinary_graphics_form_item_ABTextFieldItem;
static import org_allbinary_logic_control_validate_ValidatorBase;
static import org_allbinary_logic_java_bool_BooleanFactory;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class NumberTextFieldItemValidator : org_allbinary_logic_control_validate_ValidatorBase.ValidatorBase
{
    alias ABTextFieldItem = org_allbinary_graphics_form_item_ABTextFieldItem.ABTextFieldItem;
    alias ValidatorBase = org_allbinary_logic_control_validate_ValidatorBase.ValidatorBase;
    alias BooleanFactory = org_allbinary_logic_java_bool_BooleanFactory.BooleanFactory;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    private ABTextFieldItem textFieldItem;
    private int min;
    private int max;
    private int maxChars;
    static if (__traits(hasMember, org_allbinary_logic_control_validate_ValidatorBase.ValidatorBase, "isValid") && __traits(getOverloads, org_allbinary_logic_control_validate_ValidatorBase.ValidatorBase, "isValid").length > 0) alias isValid = org_allbinary_logic_control_validate_ValidatorBase.ValidatorBase.isValid;
    static if (__traits(hasMember, org_allbinary_logic_control_validate_ValidatorBase.ValidatorBase, "toList") && __traits(getOverloads, org_allbinary_logic_control_validate_ValidatorBase.ValidatorBase, "toList").length > 0) alias toList = org_allbinary_logic_control_validate_ValidatorBase.ValidatorBase.toList;
    

    this(ABTextFieldItem textFieldItem, int maxChars, int min, int max)
    {
        this.textFieldItem = textFieldItem;
        this.min = min;
        this.max = max;
        this.maxChars = maxChars;
    }
    

    Boolean isNumberValid(Integer value)
    {
        return BooleanFactory.getInstance().TRUE;
    }
    

    BasicArrayList toNumberVector(Integer value)
    {
        return new BasicArrayListD();
    }
    

    override Boolean isValid()
    {
        Boolean result = BooleanFactory.getInstance().TRUE;
        string string_ = this.textFieldItem.getString();
        int textLength = jlength(string_);
        if (textLength > 0 && textLength < this.maxChars) {
            try {
                Integer.parseInt(this.textFieldItem.getString());
            } catch (JNumberFormatException e) {
                result = BooleanFactory.getInstance().FALSE;
            }
        } else {
            if (textLength < 1) {
                result = BooleanFactory.getInstance().FALSE;
            } else if (textLength > this.maxChars) {
                result = BooleanFactory.getInstance().FALSE;
            }
        }
        return result;
    }
    

    override BasicArrayList toList()
    {
        BasicArrayList list = new BasicArrayListD();
        string string_ = this.textFieldItem.getString();
        int textLength = jlength(string_);
        string label = this.textFieldItem.getLabel();
        string name = jstring_substring(label, 0, jlength(label) - 2);
        SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        StringMaker stringMaker = new StringMaker();
        if (textLength > 0 && textLength < this.maxChars) {
            try {
                Integer number = smallIntegerSingletonFactory.createInstance(Integer.parseInt(this.textFieldItem.getString()));
                if (number.intValue() > this.min) {
                    stringMaker.delete_(0, stringMaker.length());
                    list.add(jbox(jstr(stringMaker.append(name).append(" is to small"))));
                } else if (number.intValue() > this.max) {
                    stringMaker.delete_(0, stringMaker.length());
                    list.add(jbox(jstr(stringMaker.append(name).append(" is to large"))));
                }
            } catch (JNumberFormatException e) {
                stringMaker.delete_(0, stringMaker.length());
                list.add(jbox(jstr(stringMaker.append(name).append(" is not a number"))));
            }
        } else {
            if (textLength < 1) {
                stringMaker.delete_(0, stringMaker.length());
                list.add(jbox(jstr(stringMaker.append(name).append(" is to short"))));
            } else if (textLength > this.maxChars) {
                stringMaker.delete_(0, stringMaker.length());
                list.add(jbox(jstr(stringMaker.append(name).append(" is to long"))));
            }
        }
        return list;
    }
}

