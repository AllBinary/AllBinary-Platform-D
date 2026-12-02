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
module org_allbinary_graphics_form_item_validation_TextItemUserIdentifierVisitor;

import jall;
static import org_allbinary_game_input_TextNotificationUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_java_bool_BooleanFactory;
static import org_allbinary_logic_string_StringValidationUtil;
static import org_allbinary_logic_util_visitor_Visitor;
static import org_allbinary_string_CommonStrings;

class TextItemUserIdentifierVisitor : org_allbinary_logic_util_visitor_Visitor.Visitor
{
    alias TextNotificationUtil = org_allbinary_game_input_TextNotificationUtil.TextNotificationUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias BooleanFactory = org_allbinary_logic_java_bool_BooleanFactory.BooleanFactory;
    alias StringValidationUtil = org_allbinary_logic_string_StringValidationUtil.StringValidationUtil;
    alias Visitor = org_allbinary_logic_util_visitor_Visitor.Visitor;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    LogUtil logUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TextItemUserIdentifierVisitor()
{
    this.logUtil = LogUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_logic_util_visitor_Visitor.Visitor, "visit") && __traits(getOverloads, org_allbinary_logic_util_visitor_Visitor.Visitor, "visit").length > 0) alias visit = org_allbinary_logic_util_visitor_Visitor.Visitor.visit;
    

    this()
    {
        this.jfields_TextItemUserIdentifierVisitor();
    }
    

    override JObject visit(JObject anyType)
    {
        string value = jstringOf(anyType);
        if (jlength(value) < 2) {
            wchar charValue = jstring_charAt(value, 0);
            StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
            if (stringValidationUtil.isNumber(value)) {
                return jboxAny(BooleanFactory.getInstance().TRUE);
            } else if (this.isLetter(charValue)) {
                return jboxAny(BooleanFactory.getInstance().TRUE);
            } else {
                try {
                    TextNotificationUtil.getInstance().fireError("Only Letters & Numbers Allowed");
                } catch (JException e) {
                    CommonStrings commonStrings = CommonStrings.getInstance();
                    this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.VISIT, e);
                }
                return jboxAny(BooleanFactory.getInstance().FALSE);
            }
        } else {
            return jboxAny(BooleanFactory.getInstance().FALSE);
        }
        return null;
    }
    

    bool isLetter(wchar charValue)
    {
        int value = cast(int) (charValue);
        return (value > 64 && value < 91) || (value > 96 && value < 123);
    }
}

