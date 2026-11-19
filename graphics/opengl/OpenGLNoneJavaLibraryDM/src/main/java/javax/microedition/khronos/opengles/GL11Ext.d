// Generated Code Do Not Modify
module javax_microedition_khronos_opengles_GL11Ext;

import jall;
static import java_nio_Buffer;
static import java_nio_FloatBuffer;
static import java_nio_IntBuffer;
static import java_nio_ShortBuffer;
static import javax_microedition_khronos_opengles_GL;

interface GL11Ext : JObject, javax_microedition_khronos_opengles_GL.GL
{
    alias Buffer = java_nio_Buffer.Buffer;
    alias FloatBuffer = java_nio_FloatBuffer.FloatBuffer;
    alias IntBuffer = java_nio_IntBuffer.IntBuffer;
    alias ShortBuffer = java_nio_ShortBuffer.ShortBuffer;
    alias GL = javax_microedition_khronos_opengles_GL.GL;
    enum int GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OES = 35742;
    enum int GL_MATRIX_INDEX_ARRAY_OES = 34884;
    enum int GL_MATRIX_INDEX_ARRAY_POINTER_OES = 34889;
    enum int GL_MATRIX_INDEX_ARRAY_SIZE_OES = 34886;
    enum int GL_MATRIX_INDEX_ARRAY_STRIDE_OES = 34888;
    enum int GL_MATRIX_INDEX_ARRAY_TYPE_OES = 34887;
    enum int GL_MATRIX_PALETTE_OES = 34880;
    enum int GL_MAX_PALETTE_MATRICES_OES = 34882;
    enum int GL_MAX_VERTEX_UNITS_OES = 34468;
    enum int GL_TEXTURE_CROP_RECT_OES = 35741;
    enum int GL_WEIGHT_ARRAY_BUFFER_BINDING_OES = 34974;
    enum int GL_WEIGHT_ARRAY_OES = 34477;
    enum int GL_WEIGHT_ARRAY_POINTER_OES = 34476;
    enum int GL_WEIGHT_ARRAY_SIZE_OES = 34475;
    enum int GL_WEIGHT_ARRAY_STRIDE_OES = 34474;
    enum int GL_WEIGHT_ARRAY_TYPE_OES = 34473;
    void glTexParameterfv(int target, int pname, float[] param, int offset);
    void glCurrentPaletteMatrixOES(int matrixpaletteindex);
    void glDrawTexfOES(float x, float y, float z, float width, float height);
    void glDrawTexfvOES(float[] coords, int offset);
    void glDrawTexfvOES(FloatBuffer coords);
    void glDrawTexiOES(int x, int y, int z, int width, int height);
    void glDrawTexivOES(int[] coords, int offset);
    void glDrawTexivOES(IntBuffer coords);
    void glDrawTexsOES(short x, short y, short z, short width, short height);
    void glDrawTexsvOES(short[] coords, int offset);
    void glDrawTexsvOES(ShortBuffer coords);
    void glDrawTexxOES(int x, int y, int z, int width, int height);
    void glDrawTexxvOES(int[] coords, int offset);
    void glDrawTexxvOES(IntBuffer coords);
    void glEnable(int cap);
    void glEnableClientState(int array);
    void glLoadPaletteFromModelViewMatrixOES();
    void glMatrixIndexPointerOES(int size, int type, int stride, Buffer pointer);
    void glMatrixIndexPointerOES(int size, int type, int stride, int offset);
    void glWeightPointerOES(int size, int type, int stride, Buffer pointer);
    void glWeightPointerOES(int size, int type, int stride, int offset);
}

