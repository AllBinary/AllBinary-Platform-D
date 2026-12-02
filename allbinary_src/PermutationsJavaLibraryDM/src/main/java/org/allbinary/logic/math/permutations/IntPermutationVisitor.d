// Generated Code Do Not Modify
module org_allbinary_logic_math_permutations_IntPermutationVisitor;

import jall;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_util_visitor_Visitor;
static import org_allbinary_string_CommonSeps;

class IntPermutationVisitor : org_allbinary_logic_util_visitor_Visitor.Visitor
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias Visitor = org_allbinary_logic_util_visitor_Visitor.Visitor;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    int[] data;
    private StringMaker stringBuilder;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_IntPermutationVisitor()
{
    this.stringBuilder = new StringMaker();
}
    static if (__traits(hasMember, org_allbinary_logic_util_visitor_Visitor.Visitor, "visit") && __traits(getOverloads, org_allbinary_logic_util_visitor_Visitor.Visitor, "visit").length > 0) alias visit = org_allbinary_logic_util_visitor_Visitor.Visitor.visit;
    

    this(int[] data)
    {
        this.jfields_IntPermutationVisitor();
        this.data = data;
    }
    

    override JObject visit(JObject anyType)
    {
        this.stringBuilder.delete_(0, stringBuilder.length());
        this.print(this.data, stringBuilder);
        return jboxAny(NullUtil.getInstance().NULL_OBJECT);
    }
    

    void print(int[] data)
    {
        StringMaker stringBuilder = new StringMaker();
        this.print(data, stringBuilder);
    }
    

    void print(int[] data, StringMaker stringBuilder)
    {
        CommonSeps commonSeps = CommonSeps.getInstance();
        int size = cast(int) data.length;
        for (int i = 0; i < size; i++) {
            stringBuilder.appendint(data[i]);
            stringBuilder.append(commonSeps.SPACE);
        }
        System.out_println(jstr(stringBuilder));
    }
}

