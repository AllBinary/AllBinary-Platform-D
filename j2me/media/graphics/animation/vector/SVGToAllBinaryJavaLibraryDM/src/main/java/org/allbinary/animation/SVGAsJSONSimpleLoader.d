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
module org_allbinary_animation_SVGAsJSONSimpleLoader;

import jall;
static import org_allbinary_graphics_GraphicsStrings;
static import org_allbinary_logic_math_PrimitiveIntUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_math_PositionStrings;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_json_me_JSONArray;
static import org_json_me_JSONException;
static import org_json_me_JSONObject;
static import org_allbinary_animation_ShapeTypeFactory;
static import org_allbinary_animation_ShapeType;

class SVGAsJSONSimpleLoader : JObjectBase
{
    alias GraphicsStrings = org_allbinary_graphics_GraphicsStrings.GraphicsStrings;
    alias PrimitiveIntUtil = org_allbinary_logic_math_PrimitiveIntUtil.PrimitiveIntUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias PositionStrings = org_allbinary_math_PositionStrings.PositionStrings;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias JSONArray = org_json_me_JSONArray.JSONArray;
    alias JSONException = org_json_me_JSONException.JSONException;
    alias JSONObject = org_json_me_JSONObject.JSONObject;
    alias ShapeTypeFactory = org_allbinary_animation_ShapeTypeFactory.ShapeTypeFactory;
    alias ShapeType = org_allbinary_animation_ShapeType.ShapeType;
    private GraphicsStrings graphicsStrings;
    private ShapeTypeFactory shapeTypeFactory;
    private string KEY_SVG = "svg";
    private string KEY_X1 = "x1";
    private string KEY_Y1 = "y1";
    private string KEY_X2 = "x2";
    private string KEY_Y2 = "y2";
    private string KEY_CX = "cx";
    private string KEY_CY = "cy";
    private string KEY_R = "r";
    private string KEY_X;
    private string KEY_Y;
    private string ERROR_PARSE_SVG_JSON = "Unable to parse SVG JSON";
    private string ERROR_MISSING_KEY_PREFIX = "Missing key: ";
    private string ERROR_INVALID_NUMBER_PREFIX = "Invalid number for key: ";
    private string ERROR_EXPECTED_OBJECT_PREFIX = "Expected object for: ";
    private int[][] EMPTY_POINTS;
    private int[] SHAPE_SEPARATOR;
    private int CIRCLE_SEGMENTS = 16;
    private static __gshared SVGAsJSONSimpleLoader jcell_instance;
    private static ref SVGAsJSONSimpleLoader instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new SVGAsJSONSimpleLoader();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_SVGAsJSONSimpleLoader()
{
    this.graphicsStrings = GraphicsStrings.getInstance();
    this.shapeTypeFactory = ShapeTypeFactory.getInstance();
    this.KEY_X = PositionStrings.getInstance().X;
    this.KEY_Y = PositionStrings.getInstance().Y;
    this.EMPTY_POINTS = PrimitiveIntUtil.getTwoDimensionalArrayInstance();
    this.SHAPE_SEPARATOR = jtyped(cast(int[])[1000, 1000]);
}

this()
{
    this.jfields_SVGAsJSONSimpleLoader();
}
    

    static SVGAsJSONSimpleLoader getInstance()
    {
        return SVGAsJSONSimpleLoader.instance;
    }
    

    int[][] load(string svgAsJson)
    {
        if (svgAsJson is null) {
            return EMPTY_POINTS;
        }
        try {
            JSONObject root = new JSONObject(svgAsJson);
            JObject svgValue = root.opt(KEY_SVG);
            JSONObject svg = (svgValue is null ? root : this.asObject(svgValue, KEY_SVG));
            BasicArrayList pointVector = new BasicArrayListD();
            JObject[] objectArray = svg.keysAsArray();
            int size = cast(int) objectArray.length;
            for (int index = 0; index < size; index++) {
                string key = jstringOf(objectArray[index]);
                JObject value = svg.opt(key);
                if (jstring_equals(this.shapeTypeFactory.KEY_LINE, key)) {
                    this.addShapes(pointVector, value, this.shapeTypeFactory.LINE);
                } else if (this.shapeTypeFactory.equals(jbox(key))) {
                    this.addShapes(pointVector, value, this.shapeTypeFactory.CIRCLE);
                } else if (jstring_equals(this.shapeTypeFactory.KEY_RECT, key) || jstring_equals(this.shapeTypeFactory.KEY_RECTANGLE, key)) {
                    this.addShapes(pointVector, value, this.shapeTypeFactory.RECTANGLE);
                }
            }
            return this.toPoints(pointVector);
        } catch (JSONException e) {
            throw jthrowable(new JIllegalArgumentException(ERROR_PARSE_SVG_JSON, e));
        }
        return null;
    }
    

    private void addShapes(BasicArrayList pointVector, JObject value, ShapeType shapeType)
    {
        if ((jcast!(JSONArray)(value) !is null)) {
            JSONArray array = jcast!(JSONArray)(value);
            int size = array.length();
            for (int index = 0; index < size; index++) {
                this.addShape(pointVector, array.opt(index), shapeType);
            }
        } else {
            this.addShape(pointVector, value, shapeType);
        }
    }
    

    private void addShape(BasicArrayList pointVector, JObject value, ShapeType shapeType)
    {
        JSONObject shape = this.asObject(value, shapeType.getName());
        if (shapeType is this.shapeTypeFactory.LINE) {
            this.addLine(pointVector, shape);
        } else if (shapeType is this.shapeTypeFactory.CIRCLE) {
            this.addCircle(pointVector, shape);
        } else {
            this.addRectangle(pointVector, shape);
        }
    }
    

    private void addLine(BasicArrayList pointVector, JSONObject line)
    {
        this.addPoint(pointVector, this.readInt(line, KEY_X1), this.readInt(line, KEY_Y1));
        this.addPoint(pointVector, this.readInt(line, KEY_X2), this.readInt(line, KEY_Y2));
        this.addSeparator(pointVector);
    }
    

    private void addCircle(BasicArrayList pointVector, JSONObject circle)
    {
        int cx = this.readInt(circle, KEY_CX);
        int cy = this.readInt(circle, KEY_CY);
        int radius = this.readInt(circle, KEY_R);
        for (int index = 0; index <= CIRCLE_SEGMENTS; index++) {
            double angle = (Math.PI * 2.0 * index) / CIRCLE_SEGMENTS;
            int x = cast(int) (Math.round(cast(double) (cx) + (Math.cos(angle) * cast(double) (radius))));
            int y = cast(int) (Math.round(cast(double) (cy) + (Math.sin(angle) * cast(double) (radius))));
            this.addPoint(pointVector, x, y);
        }
        this.addSeparator(pointVector);
    }
    

    private void addRectangle(BasicArrayList pointVector, JSONObject rectangle)
    {
        int x = this.readInt(rectangle, KEY_X, 0);
        int y = this.readInt(rectangle, KEY_Y, 0);
        int width = this.readInt(rectangle, graphicsStrings.WIDTH);
        int height = this.readInt(rectangle, graphicsStrings.HEIGHT);
        this.addPoint(pointVector, x, y);
        this.addPoint(pointVector, x + width, y);
        this.addPoint(pointVector, x + width, y + height);
        this.addPoint(pointVector, x, y + height);
        this.addPoint(pointVector, x, y);
        this.addSeparator(pointVector);
    }
    

    private void addPoint(BasicArrayList pointVector, int x, int y)
    {
        pointVector.add(jbox(jtyped(cast(int[])[x, y])));
    }
    

    private void addSeparator(BasicArrayList pointVector)
    {
        pointVector.add(jbox(jtyped(cast(int[])[SHAPE_SEPARATOR[0], SHAPE_SEPARATOR[1]])));
    }
    

    private int readInt(JSONObject anyType, string key)
    {
        JObject value = anyType.get(key);
        if (value is null) {
            throw jthrowable(new JIllegalArgumentException(ERROR_MISSING_KEY_PREFIX ~ key));
        }
        return this.toInt(value, key);
    }
    

    private int readInt(JSONObject anyType, string key, int defaultValue)
    {
        try {
            if (anyType.has(key)) {
                JObject value = anyType.get(key);
                return this.toInt(value, key);
            }
        } catch (JException e) {
            e.printStackTrace();
        }
        return defaultValue;
    }
    

    private int toInt(JObject value, string key)
    {
        if ((jcast!(Number)(value) !is null)) {
            return cast(int) (Math.round((jcast!(Number)(value)).doubleValue()));
        }
        if ((jcast!(JString)(value) !is null)) {
            return cast(int) (Math.round(Double.parseDouble(jstringOf(value))));
        }
        throw jthrowable(new JIllegalArgumentException(ERROR_INVALID_NUMBER_PREFIX ~ key));
    }
    

    private JSONObject asObject(JObject value, string name)
    {
        if ((jcast!(JSONObject)(value) !is null)) {
            return jcast!(JSONObject)(value);
        }
        throw jthrowable(new JIllegalArgumentException(ERROR_EXPECTED_OBJECT_PREFIX ~ name));
    }
    

    private int[][] toPoints(BasicArrayList pointVector)
    {
        if (pointVector.size() == 0) {
            return EMPTY_POINTS;
        }
        int[][] points = new int[][](pointVector.size(), 2);
        for (int index = 0; index < pointVector.size(); index++) {
            int[] point = jarrayOf!(int[])(pointVector.get(index));
            points[index] = point;
        }
        return points;
    }
    

    static void main(string[] args)
    {
        string svgAsJson = "{\"svg\": {\n" ~ "    \"rect\": {\n" ~ "        \"width\": 20,\n" ~ "        \"fill\": \"#008c00\",\n" ~ "        \"height\": 20\n" ~ "    },\n" ~ "    \"xmlns\": \"http://www.w3.org/2000/svg\",\n" ~ "    \"width\": 20,\n" ~ "    \"height\": 20\n" ~ "}}\n";
        int[][] points = SVGAsJSONSimpleLoader.getInstance().load(svgAsJson);
        StringMaker stringBuilder = new StringMaker();
        int size = cast(int) points.length;
        for (int index = 0; index < size; index++) {
            int size2 = cast(int) points[index].length;
            for (int index2 = 0; index2 < size2; index2++) {
                stringBuilder.appendint(cast(int) (points[index][index2]));
                stringBuilder.append(CommonSeps.getInstance().COMMA);
            }
        }
        System.out_println(jstr(stringBuilder));
    }
}

