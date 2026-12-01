// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.canvas
#include "hbclass.ch"

CREATE CLASS CanvasDom INHERIT JObject
   VAR f_graphicsStrings
   VAR f_graphicItemHashMap
   VAR f_angle INIT 0.0
   VAR f_dimension
   VAR f_grid_0
   METHOD initFields_CanvasDom()
   METHOD jinit_CanvasDom_1_Node(l_canvasNode)
   METHOD jinit_CanvasDom_1_CanvasJPanel(l_canvasJPanel)
   METHOD getAngle_0()
   METHOD getGraphicItemHashMap_0()
   METHOD setAngle_1(l_angle)
   METHOD setWorkArea_2(l_x, l_y)
   METHOD setGrid_2(l_gridX, l_gridY)
   METHOD getPointNode_2(l_point, l_pointName)
   METHOD toDom_0()
   METHOD getDimension_0()
   METHOD setDimension_1(l_dimension)
   METHOD getGrid_0()
   METHOD jinit_CanvasDom_1(a1)
ENDCLASS

CREATE CLASS CanvasDom_jstatics
   VAR f_FRAME INIT e"frame"
   VAR f_ROTATE INIT e"rotate"
   VAR f_SIZE INIT e"size"
   VAR f_X INIT e"X"
   VAR f_Y INIT e"Y"
   VAR f_ZOOM INIT e"zoom"
   VAR f_GRID_4 INIT e"grid"
   VAR f_ENABLED INIT e"enabled"
   VAR f_POSSIBLE INIT e"possible"
   VAR f_GRAPHICITEMS INIT e"graphicItems"
   VAR f_REAL_SIZE INIT e"realSize"
   METHOD jclinit()
ENDCLASS

FUNCTION CanvasDom_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CanvasDom_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CanvasDom_jstatics
   RETURN Self

METHOD initFields_CanvasDom() CLASS CanvasDom
   CanvasDom_jcls()
    ::f_graphicsStrings := GraphicsStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_CanvasDom_1_Node(l_canvasNode) CLASS CanvasDom
   LOCAL l_name, l_angleNode, l_angleTextNode, l_angle, l_sizeNode, l_xNode, l_xTextNode, l_x, l_yNode, l_yTextNode, l_y, l_zoomNode, l_zoomTextNode, l_gridNode, l_gridSizeNode, l_gridXNode, l_gridXTextNode, l_gridX, l_gridYNode, l_gridYTextNode, l_gridY, l_enableNode, l_enableTextNode, l_possibleNode, l_possibleTextNode, l_graphicItemNodeList
   ::JObject:jinit_JObject_0()
   ::initFields_CanvasDom()
        Self:f_grid_0 := Grid():jinit_Grid_0()
        Self:f_grid_0:f_grid := PointFactory_jcls():getInstance_0():createXY_2( 0, 0 )
        Self:f_dimension := IntegerDimension():jinit_IntegerDimension_2( 0, 0 )
        l_name := l_canvasNode:getNodeName_0()
        IF ( l_name:compareTo_1( CanvasDom_jcls():f_FRAME ) == 0 )
            Self:f_graphicItemHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_angleNode := DomHelper_jcls():getInstance_0():searchNodeList_2( CanvasDom_jcls():f_ROTATE, l_canvasNode:getChildNodes_0() )
            l_angleTextNode := l_angleNode:getFirstChild_0()
            l_angle := l_angleTextNode:getNodeValue_0():doubleValue_0()
            ::setAngle_1( l_angle )
            l_sizeNode := DomHelper_jcls():getInstance_0():searchNodeList_2( CanvasDom_jcls():f_SIZE, l_canvasNode:getChildNodes_0() )
            l_xNode := DomHelper_jcls():getInstance_0():searchNodeList_2( CanvasDom_jcls():f_X, l_sizeNode:getChildNodes_0() )
            l_xTextNode := l_xNode:getFirstChild_0()
            l_x := l_xTextNode:getNodeValue_0():intValue_0()
            l_yNode := DomHelper_jcls():getInstance_0():searchNodeList_2( CanvasDom_jcls():f_Y, l_sizeNode:getChildNodes_0() )
            l_yTextNode := l_yNode:getFirstChild_0()
            l_y := l_yTextNode:getNodeValue_0():intValue_0()
            ::setWorkArea_2( l_x, l_y )
            l_zoomNode := DomHelper_jcls():getInstance_0():searchNodeList_2( CanvasDom_jcls():f_ZOOM, l_canvasNode:getChildNodes_0() )
            l_zoomTextNode := l_zoomNode:getFirstChild_0()
            Self:f_grid_0:setZoom_1( l_zoomTextNode:getNodeValue_0():intValue_0() )
            l_gridNode := DomHelper_jcls():getInstance_0():searchNodeList_2( CanvasDom_jcls():f_GRID_4, l_canvasNode:getChildNodes_0() )
            l_gridSizeNode := DomHelper_jcls():getInstance_0():searchNodeList_2( CanvasDom_jcls():f_SIZE, l_gridNode:getChildNodes_0() )
            l_gridXNode := DomHelper_jcls():getInstance_0():searchNodeList_2( CanvasDom_jcls():f_X, l_gridSizeNode:getChildNodes_0() )
            l_gridXTextNode := l_gridXNode:getFirstChild_0()
            l_gridX := l_gridXTextNode:getNodeValue_0():intValue_0()
            l_gridYNode := DomHelper_jcls():getInstance_0():searchNodeList_2( CanvasDom_jcls():f_Y, l_gridSizeNode:getChildNodes_0() )
            l_gridYTextNode := l_gridYNode:getFirstChild_0()
            l_gridY := l_gridYTextNode:getNodeValue_0():intValue_0()
            ::setGrid_2( l_gridX, l_gridY )
            l_enableNode := DomHelper_jcls():getInstance_0():searchNodeList_2( CanvasDom_jcls():f_ENABLED, l_gridNode:getChildNodes_0() )
            l_enableTextNode := l_enableNode:getFirstChild_0()
            Self:f_grid_0:showGrid_1( l_enableTextNode:getNodeValue_0():booleanValue_0() )
            l_possibleNode := DomHelper_jcls():getInstance_0():searchNodeList_2( CanvasDom_jcls():f_POSSIBLE, l_gridNode:getChildNodes_0() )
            l_possibleTextNode := l_possibleNode:getFirstChild_0()
            Self:f_grid_0:f_isGridPossible := l_possibleTextNode:getNodeValue_0():booleanValue_0()
            l_graphicItemNodeList := DomHelper_jcls():getInstance_0():getChildrenWithoutTextNodes_2( CanvasDom_jcls():f_GRAPHICITEMS, l_canvasNode:getChildNodes_0() )
            IF ( l_graphicItemNodeList != NIL )
                Self:f_graphicItemHashMap := GraphicItemFactory_jcls():getInstance_0():getInstance_1( l_graphicItemNodeList )
            ENDIF
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Frame Element Not Found but Found: " + l_name ) ) ) )
        ENDIF
   RETURN Self

    
METHOD jinit_CanvasDom_1_CanvasJPanel(l_canvasJPanel) CLASS CanvasDom
   ::JObject:jinit_JObject_0()
   ::initFields_CanvasDom()
        Self:f_angle := l_canvasJPanel:getAngle_0()
        Self:f_graphicItemHashMap := l_canvasJPanel:getGraphicItemHashMap_0()
        Self:f_dimension := l_canvasJPanel:getCanvasDimension_0()
        Self:f_grid_0 := Grid():jinit_Grid_1( l_canvasJPanel:getGrid_0() )
        Self:f_angle := l_canvasJPanel:getAngle_0()
   RETURN Self

    
METHOD getAngle_0() CLASS CanvasDom
        RETURN Self:f_angle

    
METHOD getGraphicItemHashMap_0() CLASS CanvasDom
        RETURN Self:f_graphicItemHashMap

    
METHOD setAngle_1(l_angle) CLASS CanvasDom
        Self:f_angle := l_angle
    RETURN NIL

    
METHOD setWorkArea_2(l_x, l_y) CLASS CanvasDom
        ::setDimension_1( IntegerDimension():jinit_IntegerDimension_2( l_x, l_y ) )
    RETURN NIL

    
METHOD setGrid_2(l_gridX, l_gridY) CLASS CanvasDom
        Self:f_grid_0:f_grid := PointFactory_jcls():getInstance_0():createXY_2( l_gridX, l_gridY )
    RETURN NIL

    
METHOD getPointNode_2(l_point, l_pointName) CLASS CanvasDom
   LOCAL l_document, l_pointNode, l_xNode, l_xTextNode, l_yNode, l_yTextNode
        l_document := WorkAreaJPanel_jcls():getDocument_0()
        l_pointNode := l_document:createElement_1( l_pointName )
        l_xNode := l_document:createElement_1( CanvasDom_jcls():f_X )
        l_xTextNode := l_document:createTextNode_1( Integer_jcls():toString_1( l_point:getX_0() ) )
        l_xNode:appendChild_1( l_xTextNode )
        l_yNode := l_document:createElement_1( CanvasDom_jcls():f_Y )
        l_yTextNode := l_document:createTextNode_1( Integer_jcls():toString_1( l_point:getY_0() ) )
        l_yNode:appendChild_1( l_yTextNode )
        l_pointNode:appendChild_1( l_xNode )
        l_pointNode:appendChild_1( l_yNode )
        RETURN l_pointNode

    
METHOD toDom_0() CLASS CanvasDom
   LOCAL l_document, l_frameNode, l_angleNode, l_angleTextNode, l_sizeNode, l_zoomNode, l_zoomTextNode, l_gridNode, l_gridSizeNode, l_enableNode, l_enableTextNode, l_possibleNode, l_possibleTextNode, l_realSizeNode, l_vectorCenterGenerator, l_widthNode, l_widthTextNode, l_heightNode, l_heightTextNode, l_graphicItemNode, l_graphicItemArray, l_size, l_index, jvforN78442, l_item
        l_document := WorkAreaJPanel_jcls():getDocument_0()
        l_frameNode := l_document:createElement_1( CanvasDom_jcls():f_FRAME )
        l_angleNode := l_document:createElement_1( CanvasDom_jcls():f_ROTATE )
        l_angleTextNode := l_document:createTextNode_1( ::getAngle_0():toString_0() )
        l_angleNode:appendChild_1( l_angleTextNode )
        l_sizeNode := ::getPointNode_2( PointFactory_jcls():getInstance_0():createXY_2( ::getDimension_0():getWidth_0(), ::getDimension_0():getHeight_0() ), CanvasDom_jcls():f_SIZE )
        l_zoomNode := l_document:createElement_1( CanvasDom_jcls():f_ZOOM )
        l_zoomTextNode := l_document:createTextNode_1( ::getGrid_0():getZoom_0():toString_0() )
        l_zoomNode:appendChild_1( l_zoomTextNode )
        l_gridNode := l_document:createElement_1( CanvasDom_jcls():f_GRID_4 )
        l_gridSizeNode := ::getPointNode_2( ::getGrid_0():f_grid, CanvasDom_jcls():f_SIZE )
        l_gridNode:appendChild_1( l_gridSizeNode )
        l_enableNode := l_document:createElement_1( CanvasDom_jcls():f_ENABLED )
        l_enableTextNode := l_document:createTextNode_1( ::getGrid_0():isGridOn_0():toString_0() )
        l_enableNode:appendChild_1( l_enableTextNode )
        l_gridNode:appendChild_1( l_enableNode )
        l_possibleNode := l_document:createElement_1( CanvasDom_jcls():f_POSSIBLE )
        l_possibleTextNode := l_document:createTextNode_1( ::getGrid_0():isGridPossible_0():toString_0() )
        l_possibleNode:appendChild_1( l_possibleTextNode )
        l_gridNode:appendChild_1( l_possibleNode )
        l_realSizeNode := l_document:createElement_1( CanvasDom_jcls():f_REAL_SIZE )
        l_vectorCenterGenerator := VectorCenterGenerator():jinit_VectorCenterGenerator_0()
        l_vectorCenterGenerator:calculate_1( ::getGraphicItemHashMap_0() )
        l_widthNode := l_document:createElement_1( Self:f_graphicsStrings:f_WIDTH )
        l_widthTextNode := l_document:createTextNode_1( Integer_jcls():toString_1( l_vectorCenterGenerator:getWidth_0() ) )
        l_widthNode:appendChild_1( l_widthTextNode )
        l_realSizeNode:appendChild_1( l_widthNode )
        l_heightNode := l_document:createElement_1( Self:f_graphicsStrings:f_HEIGHT )
        l_heightTextNode := l_document:createTextNode_1( Integer_jcls():toString_1( l_vectorCenterGenerator:getHeight_0() ) )
        l_heightNode:appendChild_1( l_heightTextNode )
        l_realSizeNode:appendChild_1( l_heightNode )
        l_frameNode:appendChild_1( l_angleNode )
        l_frameNode:appendChild_1( l_sizeNode )
        l_frameNode:appendChild_1( l_zoomNode )
        l_frameNode:appendChild_1( l_gridNode )
        l_frameNode:appendChild_1( l_realSizeNode )
        l_graphicItemNode := l_document:createElement_1( CanvasDom_jcls():f_GRAPHICITEMS )
        l_graphicItemArray := ::getGraphicItemHashMap_0():keySet_0():toArray_0()
        l_size := Len( l_graphicItemArray )
        l_index := 0
        jvforN78442 := .T.
        DO WHILE IIF( jvforN78442, ( jvforN78442 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_item := Self:f_graphicItemHashMap:get_1( l_graphicItemArray[ l_index + 1 ] )
            IF ( JR_Eq( l_item:getName_0(), LinesGraphicItem_jcls():getStaticName_0() ) )
                IF l_item:isValid_0()
                    l_graphicItemNode:appendChild_1( l_item:toDom_1( Self ) )
                ENDIF
            ENDIF
        ENDDO
        l_frameNode:appendChild_1( l_graphicItemNode )
        RETURN l_frameNode

    
METHOD getDimension_0() CLASS CanvasDom
        RETURN Self:f_dimension

    
METHOD setDimension_1(l_dimension) CLASS CanvasDom
        Self:f_dimension := l_dimension
    RETURN NIL

    
METHOD getGrid_0() CLASS CanvasDom
        RETURN Self:f_grid_0


METHOD jinit_CanvasDom_1(a1) CLASS CanvasDom
    IF JR_IsA(a1, "Node")
        RETURN ::jinit_CanvasDom_1_Node(a1)
    ENDIF
    IF JR_IsA(a1, "CanvasJPanel")
        RETURN ::jinit_CanvasDom_1_CanvasJPanel(a1)
    ENDIF
    RETURN ::jinit_CanvasDom_1_Node(a1)


