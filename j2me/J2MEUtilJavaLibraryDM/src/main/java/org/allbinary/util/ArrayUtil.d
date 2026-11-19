// Generated Code Do Not Modify
module org_allbinary_util_ArrayUtil;

import jall;
static import org_allbinary_logic_math_MathUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonSeps;

class ArrayUtil : JObjectBase
{
    alias MathUtil = org_allbinary_logic_math_MathUtil.MathUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    private MathUtil mathUtil;
    private static __gshared ArrayUtil jcell_instance;
    private static ref ArrayUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ArrayUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ArrayUtil()
{
    this.mathUtil = MathUtil.getInstance();
}

this()
{
    this.jfields_ArrayUtil();
}
    

    static ArrayUtil getInstance()
    {
        return ArrayUtil.instance;
    }
    

    JObject[] copyOf(JObject[] original, int newLength)
    {
        return this.copyOfType(original, newLength, jclassName(original));
    }
    

    JObject[] copyOfType(JObject[] original, int newLength, string newType)
    {
        JObject[] copy = new JObject[](newLength);
        System.arraycopy(original, 0, copy, 0, this.mathUtil.min(cast(int) original.length, newLength));
        return copy;
    }
    

    byte[] copyOfbyte(byte[] original, int newLength)
    {
        byte[] copy = new byte[](newLength);
        System.arraycopy(original, 0, copy, 0, this.mathUtil.min(cast(int) original.length, newLength));
        return copy;
    }
    

    short[] copyOfshort(short[] original, int newLength)
    {
        short[] copy = new short[](newLength);
        System.arraycopy(original, 0, copy, 0, this.mathUtil.min(cast(int) original.length, newLength));
        return copy;
    }
    

    int[] copyOfint(int[] original, int newLength)
    {
        int[] copy = new int[](newLength);
        System.arraycopy(original, 0, copy, 0, this.mathUtil.min(cast(int) original.length, newLength));
        return copy;
    }
    

    long[] copyOflong(long[] original, int newLength)
    {
        long[] copy = new long[](newLength);
        System.arraycopy(original, 0, copy, 0, this.mathUtil.min(cast(int) original.length, newLength));
        return copy;
    }
    

    wchar[] copyOfchar(wchar[] original, int newLength)
    {
        wchar[] copy = jnewArray!(wchar[])(newLength);
        System.arraycopy(original, 0, copy, 0, this.mathUtil.min(cast(int) original.length, newLength));
        return copy;
    }
    

    float[] copyOffloat(float[] original, int newLength)
    {
        float[] copy = jnewArray!(float[])(newLength);
        System.arraycopy(original, 0, copy, 0, this.mathUtil.min(cast(int) original.length, newLength));
        return copy;
    }
    

    double[] copyOfdouble(double[] original, int newLength)
    {
        double[] copy = jnewArray!(double[])(newLength);
        System.arraycopy(original, 0, copy, 0, this.mathUtil.min(cast(int) original.length, newLength));
        return copy;
    }
    

    bool[] copyOfboolean(bool[] original, int newLength)
    {
        bool[] copy = new bool[](newLength);
        System.arraycopy(original, 0, copy, 0, this.mathUtil.min(cast(int) original.length, newLength));
        return copy;
    }
    

    void reverse(int[] intArray)
    {
        int length = cast(int) intArray.length - 1;
        int temp;
        int size = length / 2;
        for (int index = 0; index <= size; index++) {
            temp = intArray[index];
            intArray[index] = intArray[length - index];
            intArray[length - index] = temp;
        }
    }
    

    void flip(int[] intArray, int width, int height)
    {
        int length = height - 1;
        int temp;
        int index;
        int rowIndex;
        for (int y = 0; y <= length / 2; y++) {
            for (int x = 0; x < width; x++) {
                rowIndex = ((length - y) * width);
                index = x + (y * width);
                temp = intArray[index];
                intArray[index] = intArray[rowIndex + x];
                intArray[rowIndex + x] = temp;
            }
        }
    }
    

    string toStringFromTwoDimensionaArray(int[][] twoDimensionalIntArray)
    {
        StringMaker stringBuffer = new StringMaker();
        CommonSeps commonSeps = CommonSeps.getInstance();
        int endIndex = cast(int) twoDimensionalIntArray.length;
        int endIndex2 = cast(int) twoDimensionalIntArray[0].length;
        for (int index = 0; index < endIndex; index++) {
            stringBuffer.append(commonSeps.BRACE_OPEN);
            for (int index2 = 0; index2 < endIndex2; index2++) {
                stringBuffer.appendint(cast(int) (twoDimensionalIntArray[index][index2]));
                stringBuffer.append(commonSeps.COMMA_SEP);
            }
            stringBuffer.append(commonSeps.BRACE_CLOSE);
            stringBuffer.append(commonSeps.NEW_LINE);
        }
        return jstr(stringBuffer);
    }
    

    string toStringFromObjectArray(JObject[] objectArray)
    {
        StringMaker stringBuffer = new StringMaker();
        CommonSeps commonSeps = CommonSeps.getInstance();
        for (int index = 0; index < cast(int) objectArray.length; index++) {
            stringBuffer.append(StringUtil.getInstance().toString(objectArray[index]));
            stringBuffer.append(commonSeps.COMMA_SEP);
        }
        return jstr(stringBuffer);
    }
    

    string toStringFromByteArray(byte[] byteArray)
    {
        StringMaker stringBuffer = new StringMaker();
        CommonSeps commonSeps = CommonSeps.getInstance();
        for (int index = 0; index < cast(int) byteArray.length; index++) {
            stringBuffer.appendbyte(byteArray[index]);
            stringBuffer.append(commonSeps.COMMA_SEP);
        }
        return jstr(stringBuffer);
    }
}

