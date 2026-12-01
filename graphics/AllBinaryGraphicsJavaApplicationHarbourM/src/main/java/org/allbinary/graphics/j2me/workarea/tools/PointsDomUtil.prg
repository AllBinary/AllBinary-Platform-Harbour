// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.tools
#include "hbclass.ch"

CREATE CLASS PointsDomUtil INHERIT JObject
   VAR f_LINES
   VAR f_POINTONE
   VAR f_POINTTWO
   VAR f_ROTATEDPOINTONE
   VAR f_ROTATEDPOINTTWO
   VAR f_LINE
   METHOD initFields_PointsDomUtil()
   METHOD jinit_PointsDomUtil_0()
   METHOD toDom_2(l_canvasDom, l_pointVector)
   METHOD getPointNode_2(l_point, l_pointName)
ENDCLASS

CREATE CLASS PointsDomUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PointsDomUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PointsDomUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PointsDomUtil_jstatics
    ::f_instance := PointsDomUtil():jinit_PointsDomUtil_0()
   RETURN Self

METHOD initFields_PointsDomUtil() CLASS PointsDomUtil
   PointsDomUtil_jcls()
    ::f_LINES := e"lines"
    ::f_POINTONE := e"pointOne"
    ::f_POINTTWO := e"pointTwo"
    ::f_ROTATEDPOINTONE := e"rotatedPointOne"
    ::f_ROTATEDPOINTTWO := e"rotatedPointTwo"
    ::f_LINE := e"line"
   RETURN Self

METHOD jinit_PointsDomUtil_0() CLASS PointsDomUtil
   ::JObject:jinit_JObject_0()
   ::initFields_PointsDomUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS PointsDomUtil_jstatics
        RETURN PointsDomUtil_jcls():f_instance

    
METHOD toDom_2(l_canvasDom, l_pointVector) CLASS PointsDomUtil
   LOCAL l_tempPointVector, l_document, l_linesNode, l_size2, l_size, l_firstPoint, l_rotatedFirstPoint, l_index, l_lineNode, l_rotatedSecondPoint, l_secondPoint, l_pointOneNode, l_pointTwoNode, l_rotatedPointOneNode, l_rotatedPointTwoNode
        l_tempPointVector := PointsUtil_jcls():getInstance_0():doTransforms_3( l_pointVector, l_canvasDom:getAngle_0(), PointFactory_jcls():getInstance_0():createXY_2( l_canvasDom:getDimension_0():getWidth_0(), l_canvasDom:getDimension_0():getHeight_0() ) )
        l_document := WorkAreaJPanel_jcls():getDocument_0()
        l_linesNode := l_document:createElement_1( Self:f_LINES )
        l_size2 := l_tempPointVector:size_0()
        l_size := l_pointVector:size_0()
        l_firstPoint := NIL
        l_rotatedFirstPoint := NIL
        l_index := 0
        IF ( ( l_index < l_size ) .AND. ( l_index < l_size2 ) )
            l_rotatedFirstPoint := l_tempPointVector:get_1( l_index )
            l_firstPoint := l_pointVector:get_1( l_index )
            l_index++
        ENDIF
        DO WHILE ( ( l_index < l_size ) .AND. ( l_index < l_size2 ) )
            l_lineNode := l_document:createElement_1( Self:f_LINE )
            l_rotatedSecondPoint := l_tempPointVector:get_1( l_index )
            l_secondPoint := l_pointVector:get_1( l_index )
            l_pointOneNode := ::getPointNode_2( l_firstPoint, Self:f_POINTONE )
            l_pointTwoNode := ::getPointNode_2( l_secondPoint, Self:f_POINTTWO )
            l_rotatedPointOneNode := ::getPointNode_2( l_rotatedFirstPoint, Self:f_ROTATEDPOINTONE )
            l_rotatedPointTwoNode := ::getPointNode_2( l_rotatedSecondPoint, Self:f_ROTATEDPOINTTWO )
            l_lineNode:appendChild_1( l_pointOneNode )
            l_lineNode:appendChild_1( l_pointTwoNode )
            l_lineNode:appendChild_1( l_rotatedPointOneNode )
            l_lineNode:appendChild_1( l_rotatedPointTwoNode )
            l_firstPoint := l_secondPoint
            l_rotatedFirstPoint := l_rotatedSecondPoint
            l_linesNode:appendChild_1( l_lineNode )
            l_index++
        ENDDO
        RETURN l_linesNode

    
METHOD getPointNode_2(l_point, l_pointName) CLASS PointsDomUtil
   LOCAL l_document, l_pointNode, l_xNode, l_xTextNode, l_yNode, l_yTextNode
        l_document := WorkAreaJPanel_jcls():getDocument_0()
        l_pointNode := l_document:createElement_1( l_pointName )
        l_xNode := l_document:createElement_1( PositionStrings_jcls():getInstance_0():f_X )
        l_xTextNode := l_document:createTextNode_1( Integer_jcls():toString_1( l_point:getX_0() ) )
        l_xNode:appendChild_1( l_xTextNode )
        l_yNode := l_document:createElement_1( PositionStrings_jcls():getInstance_0():f_Y )
        l_yTextNode := l_document:createTextNode_1( Integer_jcls():toString_1( l_point:getY_0() ) )
        l_yNode:appendChild_1( l_yTextNode )
        l_pointNode:appendChild_1( l_xNode )
        l_pointNode:appendChild_1( l_yNode )
        RETURN l_pointNode



