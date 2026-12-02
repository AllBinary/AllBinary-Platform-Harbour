// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition
#include "hbclass.ch"

CREATE CLASS ColorAtActionScriptCondition INHERIT BasicProfileActionScriptCondition
   VAR f_logUtil
   VAR f_colorAtActionScriptConditionJPanel
   VAR f_point
   VAR f_colorRangeInterface
   MESSAGE initFields_ColorAtActionScriptCondition METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ColorAtActionScriptCondition_1 METHOD jm2(l_node)
   MESSAGE jinit_ColorAtActionScriptCondition_0 METHOD jm3()
   METHOD init_0()
   METHOD getPoint_0()
   METHOD setPoint_1(l_point)
   METHOD showDialog_0()
   METHOD toHashMap_0()
   METHOD toXmlNode_1(l_document)
   METHOD shouldProcess_1_long(l_frame)
   METHOD log_0()
   METHOD getColorRangeInterface_0()
   METHOD setColorRangeInterface_1(l_colorRangeInterface)
   METHOD shouldProcess_1_Long(a1)
   METHOD shouldProcess_1(a1)
ENDCLASS

CREATE CLASS ColorAtActionScriptCondition_jstatics
   VAR f_NAME INIT e"If Color At"
   METHOD jclinit()
ENDCLASS

FUNCTION ColorAtActionScriptCondition_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorAtActionScriptCondition_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorAtActionScriptCondition_jstatics
   RETURN Self

METHOD jm1() CLASS ColorAtActionScriptCondition
   ColorAtActionScriptCondition_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_colorRangeInterface := ColorRange():jinit_ColorRange_0()
   RETURN Self

METHOD jifaces() CLASS ColorAtActionScriptCondition
   RETURN " ColorAtActionScriptConditionInterface " + ::BasicProfileActionScriptCondition:jifaces()

    
METHOD jm2(l_node) CLASS ColorAtActionScriptCondition
   LOCAL l_actionNode, l_nodeList, l_index, jvforN72224, l_childNode, l_locationX, l_locationY, l_string
        ::BasicProfileActionScriptCondition:jinit_BasicProfileActionScriptCondition_2( ColorAtActionScriptCondition_jcls():f_NAME, l_node )
        ::initFields_ColorAtActionScriptCondition()
        Self:f_point := Point():jinit_Point_2( 0, 0 )
        l_actionNode := DomSearchHelper_jcls():getNode_2( ColorAtActionScriptConditionData_jcls():f_NAME, l_node:getChildNodes_0() )
        IF ( l_actionNode != NIL )
            l_nodeList := l_actionNode:getChildNodes_0()
            l_index := 0
            jvforN72224 := .T.
            DO WHILE IIF( jvforN72224, ( jvforN72224 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nodeList:getLength_0() ) )
                l_childNode := l_nodeList:item_1( l_index )
                IF ( l_childNode:getNodeName_0():compareTo_1( ColorAtActionScriptConditionData_jcls():f_LOCATION_X ) == 0 )
                    l_locationX := DomNodeHelper_jcls():getTextNodeValue_1( l_childNode )
                    Self:f_point:f_x := Integer_jcls():valueOf_1( l_locationX )
                ELSEIF ( l_childNode:getNodeName_0():compareTo_1( ColorAtActionScriptConditionData_jcls():f_LOCATION_Y ) == 0 )
                    l_locationY := DomNodeHelper_jcls():getTextNodeValue_1( l_childNode )
                    Self:f_point:f_y := Integer_jcls():valueOf_1( l_locationY )
                ELSEIF ( l_childNode:getNodeName_0():compareTo_1( ColorAtActionScriptConditionData_jcls():f_MIN_RED ) == 0 )
                    l_string := DomNodeHelper_jcls():getTextNodeValue_1( l_childNode )
                    ::getColorRangeInterface_0():setMinRed_1( Integer_jcls():valueOf_1( l_string ) )
                ELSEIF ( l_childNode:getNodeName_0():compareTo_1( ColorAtActionScriptConditionData_jcls():f_MAX_RED ) == 0 )
                    l_string := DomNodeHelper_jcls():getTextNodeValue_1( l_childNode )
                    ::getColorRangeInterface_0():setMaxRed_1( Integer_jcls():valueOf_1( l_string ) )
                ELSEIF ( l_childNode:getNodeName_0():compareTo_1( ColorAtActionScriptConditionData_jcls():f_MIN_GREEN ) == 0 )
                    l_string := DomNodeHelper_jcls():getTextNodeValue_1( l_childNode )
                    ::getColorRangeInterface_0():setMinGreen_1( Integer_jcls():valueOf_1( l_string ) )
                ELSEIF ( l_childNode:getNodeName_0():compareTo_1( ColorAtActionScriptConditionData_jcls():f_MAX_GREEN ) == 0 )
                    l_string := DomNodeHelper_jcls():getTextNodeValue_1( l_childNode )
                    ::getColorRangeInterface_0():setMaxGreen_1( Integer_jcls():valueOf_1( l_string ) )
                ELSEIF ( l_childNode:getNodeName_0():compareTo_1( ColorAtActionScriptConditionData_jcls():f_MIN_BLUE ) == 0 )
                    l_string := DomNodeHelper_jcls():getTextNodeValue_1( l_childNode )
                    ::getColorRangeInterface_0():setMinBlue_1( Integer_jcls():valueOf_1( l_string ) )
                ELSEIF ( l_childNode:getNodeName_0():compareTo_1( ColorAtActionScriptConditionData_jcls():f_MAX_BLUE ) == 0 )
                    l_string := DomNodeHelper_jcls():getTextNodeValue_1( l_childNode )
                    ::getColorRangeInterface_0():setMaxBlue_1( Integer_jcls():valueOf_1( l_string ) )
                ENDIF
            ENDDO
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Color At Action Script Condition Node Null" ) ) )
        ENDIF
        ::init_0()
   RETURN Self

    
METHOD jm3() CLASS ColorAtActionScriptCondition
        ::BasicProfileActionScriptCondition:jinit_BasicProfileActionScriptCondition_1( ColorAtActionScriptCondition_jcls():f_NAME )
        ::initFields_ColorAtActionScriptCondition()
        Self:f_point := Point():jinit_Point_2( 0, 0 )
        ::init_0()
   RETURN Self

    
METHOD init_0() CLASS ColorAtActionScriptCondition
        Self:f_colorAtActionScriptConditionJPanel := ColorAtActionScriptConditionJPanel():jinit_ColorAtActionScriptConditionJPanel_1( Self )
    RETURN NIL

    
METHOD getPoint_0() CLASS ColorAtActionScriptCondition
        RETURN Self:f_point

    
METHOD setPoint_1(l_point) CLASS ColorAtActionScriptCondition
        Self:f_point := l_point
    RETURN NIL

    
METHOD showDialog_0() CLASS ColorAtActionScriptCondition
        Self:f_colorAtActionScriptConditionJPanel:getColorAtActionJDialog_0():setVisible_1( .T. )
    RETURN NIL

    
METHOD toHashMap_0() CLASS ColorAtActionScriptCondition
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( ColorAtActionScriptConditionData_jcls():f_LOCATION_X, Integer_jcls():toString_1( ::getPoint_0():f_x ) )
        l_hashMap:put_2( ColorAtActionScriptConditionData_jcls():f_LOCATION_Y, Integer_jcls():toString_1( ::getPoint_0():f_y ) )
        l_hashMap:put_2( ColorAtActionScriptConditionData_jcls():f_MIN_RED, Integer_jcls():toString_1( ::getColorRangeInterface_0():getMinRed_0() ) )
        l_hashMap:put_2( ColorAtActionScriptConditionData_jcls():f_MAX_RED, Integer_jcls():toString_1( ::getColorRangeInterface_0():getMaxRed_0() ) )
        l_hashMap:put_2( ColorAtActionScriptConditionData_jcls():f_MIN_GREEN, Integer_jcls():toString_1( ::getColorRangeInterface_0():getMinGreen_0() ) )
        l_hashMap:put_2( ColorAtActionScriptConditionData_jcls():f_MAX_GREEN, Integer_jcls():toString_1( ::getColorRangeInterface_0():getMaxGreen_0() ) )
        l_hashMap:put_2( ColorAtActionScriptConditionData_jcls():f_MIN_BLUE, Integer_jcls():toString_1( ::getColorRangeInterface_0():getMinBlue_0() ) )
        l_hashMap:put_2( ColorAtActionScriptConditionData_jcls():f_MAX_BLUE, Integer_jcls():toString_1( ::getColorRangeInterface_0():getMaxBlue_0() ) )
        Self:f_logUtil:putF_3( ( e"HashMap: " + l_hashMap:toString_0() ), Self, e"toHashMap()" )
        RETURN l_hashMap

    
METHOD toXmlNode_1(l_document) CLASS ColorAtActionScriptCondition
   LOCAL l_node
        l_node := ::BasicProfileActionScriptCondition:toXmlNode_1( l_document )
        l_node:appendChild_1( ModDomHelper_jcls():createNodeWithValueNodes_3( l_document, ColorAtActionScriptConditionData_jcls():f_NAME, ::toHashMap_0() ) )
        RETURN l_node

    
METHOD shouldProcess_1_long(l_frame) CLASS ColorAtActionScriptCondition
   LOCAL l_capturedBufferedImageCacheable, l_bufferedImage, l_automaticCacheInterface, l_colorInteger, l_colorCacheable, l_color
        l_capturedBufferedImageCacheable := (CapturedBufferedImagesCacheSingleton_jcls():getInstance_0()):get_1( Long_jcls():valueOf_1( l_frame ) )
        l_bufferedImage := l_capturedBufferedImageCacheable:getBufferedImage_0()
        l_automaticCacheInterface := ColorCacheFactory_jcls():getInstance_0()
        l_colorInteger := Integer_jcls():valueOf_1( l_bufferedImage:getRGB_2( ::getPoint_0():f_x, ::getPoint_0():f_y ) )
        l_colorCacheable := l_automaticCacheInterface:get_1( l_colorInteger )
        l_color := l_colorCacheable:getColor_0()
        IF Self:f_colorRangeInterface:isInRange_1( l_color )
            RETURN ::BasicProfileActionScriptCondition:shouldProcess_1( l_frame )
        ENDIF
        RETURN .F.

    
METHOD log_0() CLASS ColorAtActionScriptCondition
   LOCAL l_message
        l_message := StringMaker():jinit_StringMaker_0():append_1( e"getPoint(): " ):append_1( ::getPoint_0():toString_0() ):append_1( CommonSeps_jcls():getInstance_0():f_NEW_LINE ):append_1( ::getColorRangeInterface_0():toString_0() ):toString_0()
        Self:f_logUtil:putF_3( l_message, Self, e"log" )
    RETURN NIL

    
METHOD getColorRangeInterface_0() CLASS ColorAtActionScriptCondition
        RETURN Self:f_colorRangeInterface

    
METHOD setColorRangeInterface_1(l_colorRangeInterface) CLASS ColorAtActionScriptCondition
        Self:f_colorRangeInterface := l_colorRangeInterface
    RETURN NIL


METHOD shouldProcess_1_Long(a1) CLASS ColorAtActionScriptCondition
    RETURN __objSendMsg( ::BasicProfileActionScriptCondition, "shouldProcess_1", a1 )

METHOD shouldProcess_1(a1) CLASS ColorAtActionScriptCondition
    IF JR_IsInt(a1)
        RETURN ::shouldProcess_1_long(a1)
    ENDIF
    IF JR_IsInt(a1)
        RETURN ::shouldProcess_1_Long(a1)
    ENDIF
    RETURN ::shouldProcess_1_long(a1)


