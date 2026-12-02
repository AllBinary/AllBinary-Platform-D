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
module org_allbinary_game_ag_ai_ThrustAIVisitor;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_game_ai_BasicAI;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_java_bool_BooleanFactory;
static import org_allbinary_logic_util_visitor_Visitor;
static import org_allbinary_string_CommonStrings;

class ThrustAIVisitor : org_allbinary_logic_util_visitor_Visitor.Visitor
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias BasicAI = org_allbinary_game_ai_BasicAI.BasicAI;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias BooleanFactory = org_allbinary_logic_java_bool_BooleanFactory.BooleanFactory;
    alias Visitor = org_allbinary_logic_util_visitor_Visitor.Visitor;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    LogUtil logUtil;
    private Boolean TRUE;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ThrustAIVisitor()
{
    this.logUtil = LogUtil.getInstance();
    this.TRUE = BooleanFactory.getInstance().TRUE;
}
    static if (__traits(hasMember, org_allbinary_logic_util_visitor_Visitor.Visitor, "visit") && __traits(getOverloads, org_allbinary_logic_util_visitor_Visitor.Visitor, "visit").length > 0) alias visit = org_allbinary_logic_util_visitor_Visitor.Visitor.visit;
    

    this()
    {
        this.jfields_ThrustAIVisitor();
    }
    

    override JObject visit(JObject anyType)
    {
        try {
            BasicAI basicAI = jcast!(BasicAI)(anyType);
            basicAI.processKeyAI(Canvas.UP);
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.VISIT, e);
        }
        return jboxAny(this.TRUE);
    }
}

