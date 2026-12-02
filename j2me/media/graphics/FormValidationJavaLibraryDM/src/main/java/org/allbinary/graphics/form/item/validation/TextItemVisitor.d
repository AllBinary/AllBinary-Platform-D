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
module org_allbinary_graphics_form_item_validation_TextItemVisitor;

import jall;
static import org_allbinary_logic_java_bool_BooleanFactory;
static import org_allbinary_logic_util_visitor_Visitor;

class TextItemVisitor : org_allbinary_logic_util_visitor_Visitor.Visitor
{
    alias BooleanFactory = org_allbinary_logic_java_bool_BooleanFactory.BooleanFactory;
    alias Visitor = org_allbinary_logic_util_visitor_Visitor.Visitor;
    static if (__traits(hasMember, org_allbinary_logic_util_visitor_Visitor.Visitor, "visit") && __traits(getOverloads, org_allbinary_logic_util_visitor_Visitor.Visitor, "visit").length > 0) alias visit = org_allbinary_logic_util_visitor_Visitor.Visitor.visit;
    

    this()
    {
    }
    

    override JObject visit(JObject anyType)
    {
        string value = jstringOf(anyType);
        if (jlength(value) < 2) {
            return jboxAny(BooleanFactory.getInstance().TRUE);
        } else {
            return jboxAny(BooleanFactory.getInstance().FALSE);
        }
        return null;
    }
}

