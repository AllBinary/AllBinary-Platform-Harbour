// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.tools
#include "hbclass.ch"

CREATE CLASS SelectionTool INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_canvasJPanel
   VAR f_active INIT .F.
   VAR f_controlIdDown INIT .F.
   VAR f_rectColor
   VAR f_startPoint
   VAR f_endPoint
   METHOD initFields_SelectionTool()
   METHOD jifaces()
   METHOD jinit_SelectionTool_1(l_canvasJPanel)
   METHOD setColor_1(l_color)
   METHOD getTreeNode_0()
   METHOD getPointsInterface_0()
   METHOD setPointsInterface_1(l_points)
   METHOD isValid_0()
   METHOD isActive_0()
   METHOD deactivate_0()
   METHOD activate_0()
   METHOD setFulcrumPoint_1(l_point)
   METHOD translate_2(l_x, l_y)
   METHOD setRotate_1(l_theta)
   METHOD addRotate_1(l_theta)
   METHOD setAngle_1(l_angle)
   METHOD addAngle_1(l_angle)
   METHOD getAngle_0()
   METHOD makeSelection_0()
   METHOD getXRect_0()
   METHOD getYRect_0()
   METHOD paint_5(l_g, l_canvasAngle, l_dimension, l_x, l_y)
   METHOD toDom_1(l_canvasDom)
   METHOD removePoint_0()
   METHOD addPoint_1(l_point)
   METHOD getName_0()
   METHOD mouseClicked_3(l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell)
   METHOD mouseMoved_3(l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell)
   METHOD mouseEntered_1(l_mouseEvent)
   METHOD mouseExited_1(l_mouseEvent)
   METHOD mousePressed_3(l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell)
   METHOD mouseReleased_3(l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell)
   METHOD mouseDragged_3(l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell)
   METHOD keyPressed_1(l_keyEvent)
   METHOD keyReleased_1(l_keyEvent)
   METHOD keyTyped_1(l_keyEvent)
   METHOD duplicate_0()
ENDCLASS

CREATE CLASS SelectionTool_jstatics
   VAR f_NAME INIT e"Selection Tool"
   METHOD jclinit()
   METHOD getStaticName_0()
ENDCLASS

FUNCTION SelectionTool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SelectionTool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SelectionTool_jstatics
   RETURN Self

METHOD initFields_SelectionTool() CLASS SelectionTool
   SelectionTool_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_active := .T.
    ::f_rectColor := Color():jinit_Color_1( BasicColorFactory_jcls():getInstance_0():f_RED:intValue_0() )
    ::f_startPoint := PointFactory_jcls():getInstance_0():f_ZERO_ZERO
    ::f_endPoint := Self:f_startPoint
   RETURN Self

METHOD jifaces() CLASS SelectionTool
   RETURN " GraphicItemInterface " + ::JObject:jifaces()

    
METHOD jinit_SelectionTool_1(l_canvasJPanel) CLASS SelectionTool
   ::JObject:jinit_JObject_0()
   ::initFields_SelectionTool()
        Self:f_canvasJPanel := l_canvasJPanel
   RETURN Self

    
METHOD setColor_1(l_color) CLASS SelectionTool
    RETURN NIL

    
METHOD getTreeNode_0() CLASS SelectionTool
        RETURN NIL

    
METHOD getPointsInterface_0() CLASS SelectionTool
        RETURN NIL

    
METHOD setPointsInterface_1(l_points) CLASS SelectionTool
    RETURN NIL

    
METHOD isValid_0() CLASS SelectionTool
        RETURN .T.

    
METHOD isActive_0() CLASS SelectionTool
        RETURN Self:f_active

    
METHOD deactivate_0() CLASS SelectionTool
    RETURN NIL

    
METHOD activate_0() CLASS SelectionTool
    RETURN NIL

    
METHOD setFulcrumPoint_1(l_point) CLASS SelectionTool
    RETURN NIL

    
METHOD translate_2(l_x, l_y) CLASS SelectionTool
    RETURN NIL

    
METHOD setRotate_1(l_theta) CLASS SelectionTool
    RETURN NIL

    
METHOD addRotate_1(l_theta) CLASS SelectionTool
    RETURN NIL

    
METHOD setAngle_1(l_angle) CLASS SelectionTool
    RETURN NIL

    
METHOD addAngle_1(l_angle) CLASS SelectionTool
    RETURN NIL

    
METHOD getAngle_0() CLASS SelectionTool
        RETURN 0.0

    
METHOD makeSelection_0() CLASS SelectionTool
   LOCAL l_xRect, l_xRect2, l_yRect, l_yRect2, l_hashMap, l_graphicItemArray, l_size, l_index, jvforN77282, l_item
        l_xRect := ::getXRect_0()
        l_xRect2 := ( Math_jcls():abs_1( JR_I32( Self:f_endPoint:getX_0() - Self:f_startPoint:getX_0() ) ) + l_xRect )
        l_yRect := ::getYRect_0()
        l_yRect2 := ( Math_jcls():abs_1( JR_I32( Self:f_endPoint:getY_0() - Self:f_startPoint:getY_0() ) ) + l_yRect )
        l_hashMap := Self:f_canvasJPanel:getGraphicItemHashMap_0()
        l_graphicItemArray := l_hashMap:keySet_0():toArray_0()
        l_size := Len( l_graphicItemArray )
        l_index := 0
        jvforN77282 := .T.
        DO WHILE IIF( jvforN77282, ( jvforN77282 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_item := l_hashMap:get_1( l_graphicItemArray[ l_index + 1 ] )
            IF ( JR_Eq( l_item:getName_0(), LinesGraphicItem_jcls():getStaticName_0() ) )
                IF RectangleCollisionPointUtil_jcls():allPointsInsideCell_7( l_xRect, l_yRect, l_xRect2, l_yRect2, l_item:getPointsInterface_0():getPoints_0(), Self:f_canvasJPanel:getXPixelsPerWorkAreaPixel_0(), Self:f_canvasJPanel:getYPixelsPerWorkAreaPixel_0() )
                    l_item:setColor_1( Color_jcls():f_YELLOW )
                    l_item:activate_0()
                ELSEIF ( ! Self:f_controlIdDown )
                    l_item:setColor_1( Color_jcls():f_WHITE )
                    l_item:deactivate_0()
                ENDIF
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD getXRect_0() CLASS SelectionTool
   LOCAL l_xDiff, l_xRect
        l_xDiff := JR_I32( Self:f_endPoint:getX_0() - Self:f_startPoint:getX_0() )
        l_xRect := Self:f_startPoint:getX_0()
        IF ( l_xDiff < 0 )
            l_xRect := Self:f_endPoint:getX_0()
        ENDIF
        RETURN l_xRect

    
METHOD getYRect_0() CLASS SelectionTool
   LOCAL l_yDiff, l_yRect
        l_yDiff := JR_I32( Self:f_endPoint:getY_0() - Self:f_startPoint:getY_0() )
        l_yRect := Self:f_startPoint:getY_0()
        IF ( l_yDiff < 0 )
            l_yRect := Self:f_endPoint:getY_0()
        ENDIF
        RETURN l_yRect

    
METHOD paint_5(l_g, l_canvasAngle, l_dimension, l_x, l_y) CLASS SelectionTool
   LOCAL l_xRect, l_width, l_yRect, l_height
        l_g:setColor_1( Self:f_rectColor )
        l_xRect := ::getXRect_0()
        l_width := Math_jcls():abs_1( JR_I32( Self:f_endPoint:getX_0() - Self:f_startPoint:getX_0() ) )
        l_yRect := ::getYRect_0()
        l_height := Math_jcls():abs_1( JR_I32( Self:f_endPoint:getY_0() - Self:f_startPoint:getY_0() ) )
        l_g:drawRect_4( l_xRect, l_yRect, l_width, l_height )
    RETURN NIL

    
METHOD toDom_1(l_canvasDom) CLASS SelectionTool
        RETURN NIL

    
METHOD removePoint_0() CLASS SelectionTool
        RETURN NIL

    
METHOD addPoint_1(l_point) CLASS SelectionTool
    RETURN NIL

    
METHOD getName_0() CLASS SelectionTool
        RETURN SelectionTool_jcls():f_NAME

    
METHOD getStaticName_0() CLASS SelectionTool_jstatics
        RETURN SelectionTool_jcls():f_NAME

    
METHOD mouseClicked_3(l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell) CLASS SelectionTool
    RETURN NIL

    
METHOD mouseMoved_3(l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell) CLASS SelectionTool
    RETURN NIL

    
METHOD mouseEntered_1(l_mouseEvent) CLASS SelectionTool
    RETURN NIL

    
METHOD mouseExited_1(l_mouseEvent) CLASS SelectionTool
    RETURN NIL

    
METHOD mousePressed_3(l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell) CLASS SelectionTool
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, MouseStrings_jcls():getInstance_0():f_MOUSE_PRESSED )
        Self:f_startPoint := PointFactory_jcls():getInstance_0():createXY_2( l_mouseEvent:getX_0(), l_mouseEvent:getY_0() )
        Self:f_endPoint := Self:f_startPoint
    RETURN NIL

    
METHOD mouseReleased_3(l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell) CLASS SelectionTool
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, MouseStrings_jcls():getInstance_0():f_MOUSE_RELEASED )
        Self:f_endPoint := PointFactory_jcls():getInstance_0():createXY_2( l_mouseEvent:getX_0(), l_mouseEvent:getY_0() )
        Self:f_active := .F.
        ::makeSelection_0()
    RETURN NIL

    
METHOD mouseDragged_3(l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell) CLASS SelectionTool
        Self:f_endPoint := PointFactory_jcls():getInstance_0():createXY_2( l_mouseEvent:getX_0(), l_mouseEvent:getY_0() )
    RETURN NIL

    
METHOD keyPressed_1(l_keyEvent) CLASS SelectionTool
        IF ( JR_Eq( l_keyEvent:getKeyCode_0(), l_keyEvent:f_VK_CONTROL ) )
            Self:f_controlIdDown := .T.
        ENDIF
    RETURN NIL

    
METHOD keyReleased_1(l_keyEvent) CLASS SelectionTool
        IF ( JR_Eq( l_keyEvent:getKeyCode_0(), l_keyEvent:f_VK_CONTROL ) )
            Self:f_controlIdDown := .F.
        ENDIF
    RETURN NIL

    
METHOD keyTyped_1(l_keyEvent) CLASS SelectionTool
    RETURN NIL

    
METHOD duplicate_0() CLASS SelectionTool
        RETURN NIL



