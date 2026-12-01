// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS SVGAsJSONSimpleLoader INHERIT JObject
   VAR f_graphicsStrings
   VAR f_shapeTypeFactory
   VAR f_KEY_SVG
   VAR f_KEY_X1
   VAR f_KEY_Y1
   VAR f_KEY_X2
   VAR f_KEY_Y2
   VAR f_KEY_CX
   VAR f_KEY_CY
   VAR f_KEY_R
   VAR f_KEY_X
   VAR f_KEY_Y
   VAR f_ERROR_PARSE_SVG_JSON
   VAR f_ERROR_MISSING_KEY_PREFIX
   VAR f_ERROR_INVALID_NUMBER_PREFIX
   VAR f_ERROR_EXPECTED_OBJECT_PREFIX
   VAR f_EMPTY_POINTS
   VAR f_SHAPE_SEPARATOR
   VAR f_CIRCLE_SEGMENTS INIT 0
   METHOD initFields_SVGAsJSONSimpleLoader()
   METHOD jinit_SVGAsJSONSimpleLoader_0()
   METHOD load_1(l_svgAsJson)
   METHOD addShapes_3(l_pointVector, l_value, l_shapeType)
   METHOD addShape_3(l_pointVector, l_value, l_shapeType)
   METHOD addLine_2(l_pointVector, l_line)
   METHOD addCircle_2(l_pointVector, l_circle)
   METHOD addRectangle_2(l_pointVector, l_rectangle)
   METHOD addPoint_3(l_pointVector, l_x, l_y)
   METHOD addSeparator_1(l_pointVector)
   METHOD readInt_2(l_anyType, l_key)
   METHOD readInt_3(l_anyType, l_key, l_defaultValue)
   METHOD toInt_2(l_value, l_key)
   METHOD asObject_2(l_value, l_name)
   METHOD toPoints_1(l_pointVector)
ENDCLASS

CREATE CLASS SVGAsJSONSimpleLoader_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD main_1(l_args)
ENDCLASS

FUNCTION SVGAsJSONSimpleLoader_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SVGAsJSONSimpleLoader_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SVGAsJSONSimpleLoader_jstatics
    ::f_instance := SVGAsJSONSimpleLoader():jinit_SVGAsJSONSimpleLoader_0()
   RETURN Self

METHOD initFields_SVGAsJSONSimpleLoader() CLASS SVGAsJSONSimpleLoader
   SVGAsJSONSimpleLoader_jcls()
    ::f_graphicsStrings := GraphicsStrings_jcls():getInstance_0()
    ::f_shapeTypeFactory := ShapeTypeFactory_jcls():getInstance_0()
    ::f_KEY_SVG := e"svg"
    ::f_KEY_X1 := e"x1"
    ::f_KEY_Y1 := e"y1"
    ::f_KEY_X2 := e"x2"
    ::f_KEY_Y2 := e"y2"
    ::f_KEY_CX := e"cx"
    ::f_KEY_CY := e"cy"
    ::f_KEY_R := e"r"
    ::f_KEY_X := PositionStrings_jcls():getInstance_0():f_X
    ::f_KEY_Y := PositionStrings_jcls():getInstance_0():f_Y
    ::f_ERROR_PARSE_SVG_JSON := e"Unable to parse SVG JSON"
    ::f_ERROR_MISSING_KEY_PREFIX := e"Missing key: "
    ::f_ERROR_INVALID_NUMBER_PREFIX := e"Invalid number for key: "
    ::f_ERROR_EXPECTED_OBJECT_PREFIX := e"Expected object for: "
    ::f_EMPTY_POINTS := PrimitiveIntUtil_jcls():getTwoDimensionalArrayInstance_0()
    ::f_SHAPE_SEPARATOR := { 1000, 1000 }
    ::f_CIRCLE_SEGMENTS := 16
   RETURN Self

METHOD jinit_SVGAsJSONSimpleLoader_0() CLASS SVGAsJSONSimpleLoader
   ::JObject:jinit_JObject_0()
   ::initFields_SVGAsJSONSimpleLoader()
   RETURN Self

    
METHOD getInstance_0() CLASS SVGAsJSONSimpleLoader_jstatics
        RETURN SVGAsJSONSimpleLoader_jcls():f_instance

    
METHOD load_1(l_svgAsJson) CLASS SVGAsJSONSimpleLoader
   LOCAL l_root, l_svgValue, l_svg, l_pointVector, l_objectArray, l_size, l_index, jvforN70538, l_key, l_value, jvrv, jvx := "", jvcN70173, l_e
        IF ( l_svgAsJson == NIL )
            RETURN ::f_EMPTY_POINTS
        ENDIF
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_root := JSONObject():jinit_JSONObject_1( l_svgAsJson )
            l_svgValue := l_root:opt_1( ::f_KEY_SVG )
            l_svg := IIF( ( l_svgValue == NIL ), l_root, ::asObject_2( l_svgValue, ::f_KEY_SVG ) )
            l_pointVector := BasicArrayListD():jinit_BasicArrayListD_0()
            l_objectArray := l_svg:keysAsArray_0()
            l_size := Len( l_objectArray )
            l_index := 0
            jvforN70538 := .T.
            DO WHILE IIF( jvforN70538, ( jvforN70538 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_key := l_objectArray[ l_index + 1 ]
                l_value := l_svg:opt_1( l_key )
                IF Self:f_shapeTypeFactory:f_KEY_LINE:equals_1( l_key )
                    ::addShapes_3( l_pointVector, l_value, Self:f_shapeTypeFactory:f_LINE )
                ELSEIF Self:f_shapeTypeFactory:equals_1( l_key )
                    ::addShapes_3( l_pointVector, l_value, Self:f_shapeTypeFactory:f_CIRCLE )
                ELSEIF ( Self:f_shapeTypeFactory:f_KEY_RECT:equals_1( l_key ) .OR. Self:f_shapeTypeFactory:f_KEY_RECTANGLE:equals_1( l_key ) )
                    ::addShapes_3( l_pointVector, l_value, Self:f_shapeTypeFactory:f_RECTANGLE )
                ENDIF
            ENDDO
            jvrv := ::toPoints_1( l_pointVector )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70173
            IF ValType( jvcN70173 ) != "C"
                jvcN70173 := JR_Caught( jvcN70173 )
                IF JR_InstanceOf( jvcN70173, "JSONException" )
                l_e := jvcN70173
            Break( JR_Throwable( IllegalArgumentException():jinit_IllegalArgumentException_2( ::f_ERROR_PARSE_SVG_JSON, l_e ) ) )
                ELSE
                    Break( jvcN70173 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addShapes_3(l_pointVector, l_value, l_shapeType) CLASS SVGAsJSONSimpleLoader
   LOCAL l_array, l_size, l_index, jvforN71434
        IF JR_InstanceOf( l_value, "JSONArray" )
            l_array := l_value
            l_size := l_array:length_0()
            l_index := 0
            jvforN71434 := .T.
            DO WHILE IIF( jvforN71434, ( jvforN71434 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                ::addShape_3( l_pointVector, l_array:opt_1( l_index ), l_shapeType )
            ENDDO
        ELSE
            ::addShape_3( l_pointVector, l_value, l_shapeType )
        ENDIF
    RETURN NIL

    
METHOD addShape_3(l_pointVector, l_value, l_shapeType) CLASS SVGAsJSONSimpleLoader
   LOCAL l_shape
        l_shape := ::asObject_2( l_value, l_shapeType:getName_0() )
        IF ( JR_Eq( l_shapeType, Self:f_shapeTypeFactory:f_LINE ) )
            ::addLine_2( l_pointVector, l_shape )
        ELSEIF ( JR_Eq( l_shapeType, Self:f_shapeTypeFactory:f_CIRCLE ) )
            ::addCircle_2( l_pointVector, l_shape )
        ELSE
            ::addRectangle_2( l_pointVector, l_shape )
        ENDIF
    RETURN NIL

    
METHOD addLine_2(l_pointVector, l_line) CLASS SVGAsJSONSimpleLoader
        ::addPoint_3( l_pointVector, ::readInt_2( l_line, ::f_KEY_X1 ), ::readInt_2( l_line, ::f_KEY_Y1 ) )
        ::addPoint_3( l_pointVector, ::readInt_2( l_line, ::f_KEY_X2 ), ::readInt_2( l_line, ::f_KEY_Y2 ) )
        ::addSeparator_1( l_pointVector )
    RETURN NIL

    
METHOD addCircle_2(l_pointVector, l_circle) CLASS SVGAsJSONSimpleLoader
   LOCAL l_cx, l_cy, l_radius, l_index, jvforN72529, l_angle, l_x, l_y
        l_cx := ::readInt_2( l_circle, ::f_KEY_CX )
        l_cy := ::readInt_2( l_circle, ::f_KEY_CY )
        l_radius := ::readInt_2( l_circle, ::f_KEY_R )
        l_index := 0
        jvforN72529 := .T.
        DO WHILE IIF( jvforN72529, ( jvforN72529 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index <= ::f_CIRCLE_SEGMENTS ) )
            l_angle := JR_FDiv( (( ( Math_jcls():f_PI * 2.0 ) * JR_D( l_index ) )), JR_D( ::f_CIRCLE_SEGMENTS ) )
            l_x := JR_D2I( Math_jcls():round_1( ( JR_D( l_cx ) + (( Math_jcls():cos_1( l_angle ) * JR_D( l_radius ) )) ) ) )
            l_y := JR_D2I( Math_jcls():round_1( ( JR_D( l_cy ) + (( Math_jcls():sin_1( l_angle ) * JR_D( l_radius ) )) ) ) )
            ::addPoint_3( l_pointVector, l_x, l_y )
        ENDDO
        ::addSeparator_1( l_pointVector )
    RETURN NIL

    
METHOD addRectangle_2(l_pointVector, l_rectangle) CLASS SVGAsJSONSimpleLoader
   LOCAL l_x, l_y, l_width, l_height
        l_x := ::readInt_3( l_rectangle, ::f_KEY_X, 0 )
        l_y := ::readInt_3( l_rectangle, ::f_KEY_Y, 0 )
        l_width := ::readInt_2( l_rectangle, ::f_graphicsStrings:f_WIDTH )
        l_height := ::readInt_2( l_rectangle, ::f_graphicsStrings:f_HEIGHT )
        ::addPoint_3( l_pointVector, l_x, l_y )
        ::addPoint_3( l_pointVector, JR_I32( l_x + l_width ), l_y )
        ::addPoint_3( l_pointVector, JR_I32( l_x + l_width ), JR_I32( l_y + l_height ) )
        ::addPoint_3( l_pointVector, l_x, JR_I32( l_y + l_height ) )
        ::addPoint_3( l_pointVector, l_x, l_y )
        ::addSeparator_1( l_pointVector )
    RETURN NIL

    
METHOD addPoint_3(l_pointVector, l_x, l_y) CLASS SVGAsJSONSimpleLoader
        l_pointVector:add_1( { l_x, l_y } )
    RETURN NIL

    
METHOD addSeparator_1(l_pointVector) CLASS SVGAsJSONSimpleLoader
        l_pointVector:add_1( { ::f_SHAPE_SEPARATOR[ 1 ], ::f_SHAPE_SEPARATOR[ 2 ] } )
    RETURN NIL

    
METHOD readInt_2(l_anyType, l_key) CLASS SVGAsJSONSimpleLoader
   LOCAL l_value
        l_value := l_anyType:get_1( l_key )
        IF ( l_value == NIL )
            Break( JR_Throwable( IllegalArgumentException():jinit_IllegalArgumentException_1( ( ::f_ERROR_MISSING_KEY_PREFIX + l_key ) ) ) )
        ENDIF
        RETURN ::toInt_2( l_value, l_key )

    
METHOD readInt_3(l_anyType, l_key, l_defaultValue) CLASS SVGAsJSONSimpleLoader
   LOCAL l_value, jvrv, jvx := "", jvcN74245, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF l_anyType:has_1( l_key )
                l_value := l_anyType:get_1( l_key )
                jvrv := ::toInt_2( l_value, l_key )
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN74245
            IF ValType( jvcN74245 ) != "C"
                jvcN74245 := JR_Caught( jvcN74245 )
                IF JR_InstanceOf( jvcN74245, "Exception" )
                l_e := jvcN74245
            l_e:printStackTrace_0()
                ELSE
                    Break( jvcN74245 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        RETURN l_defaultValue

    
METHOD toInt_2(l_value, l_key) CLASS SVGAsJSONSimpleLoader
        IF JR_InstanceOf( l_value, "Number" )
            RETURN JR_D2I( Math_jcls():round_1( (l_value):doubleValue_0() ) )
        ENDIF
        IF JR_InstanceOf( l_value, "String" )
            RETURN JR_D2I( Math_jcls():round_1( Double_jcls():parseDouble_1( l_value ) ) )
        ENDIF
        Break( JR_Throwable( IllegalArgumentException():jinit_IllegalArgumentException_1( ( ::f_ERROR_INVALID_NUMBER_PREFIX + l_key ) ) ) )

    
METHOD asObject_2(l_value, l_name) CLASS SVGAsJSONSimpleLoader
        IF JR_InstanceOf( l_value, "JSONObject" )
            RETURN l_value
        ENDIF
        Break( JR_Throwable( IllegalArgumentException():jinit_IllegalArgumentException_1( ( ::f_ERROR_EXPECTED_OBJECT_PREFIX + l_name ) ) ) )

    
METHOD toPoints_1(l_pointVector) CLASS SVGAsJSONSimpleLoader
   LOCAL l_points, l_index, jvforN75167, l_point
        IF ( l_pointVector:size_0() == 0 )
            RETURN ::f_EMPTY_POINTS
        ENDIF
        l_points := JR_NewArray2( l_pointVector:size_0(), 2, 0 )
        l_index := 0
        jvforN75167 := .T.
        DO WHILE IIF( jvforN75167, ( jvforN75167 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_pointVector:size_0() ) )
            l_point := l_pointVector:get_1( l_index )
            l_points[ l_index + 1 ] := l_point
        ENDDO
        RETURN l_points

    
METHOD main_1(l_args) CLASS SVGAsJSONSimpleLoader_jstatics
   LOCAL l_svgAsJson, l_points, l_stringBuilder, l_size, l_index, jvforN75727, l_size2, l_index2, jvforN75793
        l_svgAsJson := ( ( ( ( ( ( ( ( ( e"{\"svg\": {\n" + e"    \"rect\": {\n" ) + e"        \"width\": 20,\n" ) + e"        \"fill\": \"#008c00\",\n" ) + e"        \"height\": 20\n" ) + e"    },\n" ) + e"    \"xmlns\": \"http://www.w3.org/2000/svg\",\n" ) + e"    \"width\": 20,\n" ) + e"    \"height\": 20\n" ) + e"}}\n" )
        l_points := SVGAsJSONSimpleLoader_jcls():getInstance_0():load_1( l_svgAsJson )
        l_stringBuilder := StringMaker():jinit_StringMaker_0()
        l_size := Len( l_points )
        l_index := 0
        jvforN75727 := .T.
        DO WHILE IIF( jvforN75727, ( jvforN75727 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_size2 := Len( l_points[ l_index + 1 ] )
            l_index2 := 0
            jvforN75793 := .T.
            DO WHILE IIF( jvforN75793, ( jvforN75793 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_size2 ) )
                l_stringBuilder:appendint_1( JR_D2I( l_points[ l_index + 1 ][ l_index2 + 1 ] ) )
                l_stringBuilder:append_1( CommonSeps_jcls():getInstance_0():f_COMMA )
            ENDDO
        ENDDO
        System_jcls():f_out:println_1( l_stringBuilder:toString_0() )
    RETURN NIL



