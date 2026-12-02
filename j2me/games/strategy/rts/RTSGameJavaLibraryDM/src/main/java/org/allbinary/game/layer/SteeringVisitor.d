/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
module org_allbinary_game_layer_SteeringVisitor;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_logic_util_visitor_Visitor;

class SteeringVisitor : org_allbinary_logic_util_visitor_Visitor.Visitor
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias Visitor = org_allbinary_logic_util_visitor_Visitor.Visitor;
    private BasicArrayList list;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_SteeringVisitor()
{
    this.list = new BasicArrayListD();
}

this()
{
    this.jfields_SteeringVisitor();
}
    

    BasicArrayList getList()
    {
        return this.list;
    }
}

