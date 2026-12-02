// Generated Code Do Not Modify
module org_allbinary_logic_math_permutations_ObjectPermutationVisitor;

import jall;
static import org_allbinary_TsUtil;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_util_visitor_Visitor;
static import org_allbinary_string_CommonSeps;

class ObjectPermutationVisitor : org_allbinary_logic_util_visitor_Visitor.Visitor
{
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias Visitor = org_allbinary_logic_util_visitor_Visitor.Visitor;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    JObject[] data;
    private StringMaker stringBuilder;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ObjectPermutationVisitor()
{
    this.stringBuilder = new StringMaker();
}
    static if (__traits(hasMember, org_allbinary_logic_util_visitor_Visitor.Visitor, "visit") && __traits(getOverloads, org_allbinary_logic_util_visitor_Visitor.Visitor, "visit").length > 0) alias visit = org_allbinary_logic_util_visitor_Visitor.Visitor.visit;
    

    this(JObject[] data)
    {
        this.jfields_ObjectPermutationVisitor();
        this.data = data;
    }
    

    override JObject visit(JObject anyType)
    {
        this.stringBuilder.delete_(0, stringBuilder.length());
        this.print(this.data, stringBuilder);
        return jboxAny(NullUtil.getInstance().NULL_OBJECT);
    }
    

    void print(JObject[] data)
    {
        StringMaker stringBuilder = new StringMaker();
        this.print(data, stringBuilder);
    }
    

    void print(JObject[] data, StringMaker stringBuilder)
    {
        TsUtil tsUtil = TsUtil.getInstance();
        int size = cast(int) data.length;
        for (int i = 0; i < size; i++) {
            stringBuilder.appendint(tsUtil.hashCode(data[i]));
            stringBuilder.append(CommonSeps.getInstance().SPACE);
        }
        System.out_println(jstr(stringBuilder));
    }
}

