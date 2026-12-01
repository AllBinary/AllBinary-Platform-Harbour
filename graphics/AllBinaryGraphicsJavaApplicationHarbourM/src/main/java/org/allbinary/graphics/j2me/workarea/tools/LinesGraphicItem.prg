// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.tools
#include "hbclass.ch"

CREATE CLASS LinesGraphicItem INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_gameInputStrings
   VAR f_treeNode
   VAR f_pointTreeNodeVector
   VAR f_currentMousePoint
   VAR f_fulcrumPoint
   VAR f_active INIT .F.
   VAR f_theta INIT 0.0
   VAR f_color
   VAR f_points
   METHOD initFields_LinesGraphicItem()
   METHOD jifaces()
   METHOD jinit_LinesGraphicItem_0()
   METHOD jinit_LinesGraphicItem_1(l_linesNode)
   METHOD init_0()
   METHOD translate_2(l_x, l_y)
   METHOD setRotate_1(l_theta)
   METHOD addRotate_1(l_theta)
   METHOD setAngle_1(l_angle)
   METHOD addAngle_1(l_angle)
   METHOD getTreeNode_0()
   METHOD getName_0()
   METHOD addPoint_1_NodeList(l_pointNodes)
   METHOD addPoint_1_GPoint(l_point)
   METHOD removePoint_0()
   METHOD isActive_0()
   METHOD deactivate_0()
   METHOD activate_0()
   METHOD duplicatePoints_1(l_list)
   METHOD duplicate_0()
   METHOD getAngle_0()
   METHOD setFulcrumPoint_1(l_point)
   METHOD paint_5(l_g, l_canvasAngle, l_dimension, l_x, l_y)
   METHOD toDom_1(l_canvasDom)
   METHOD isValid_0()
   METHOD getPointsInterface_0()
   METHOD setPointsInterface_1(l_points)
   METHOD getColor_0()
   METHOD setColor_1(l_color)
   METHOD mouseClicked_3(l_mouseEvent, l_x, l_y)
   METHOD mouseEntered_1(l_mouseEvent)
   METHOD mouseExited_1(l_mouseEvent)
   METHOD mousePressed_3(l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell)
   METHOD mouseReleased_3(l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell)
   METHOD mouseDragged_3(l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell)
   METHOD mouseMoved_3(l_mouseEvent, l_x, l_y)
   METHOD keyPressed_1(l_keyEvent)
   METHOD keyReleased_1(l_keyEvent)
   METHOD keyTyped_1(l_keyEvent)
   METHOD addPoint_1(a1)
ENDCLASS

CREATE CLASS LinesGraphicItem_jstatics
   VAR f_RECT INIT e"rect"
   VAR f_ARC INIT e"arc"
   VAR f_STRING INIT e"string"
   VAR f_CHAR INIT e"char"
   VAR f_IMAGE INIT e"image"
   VAR f_item INIT 0
   VAR f_NAME INIT e"Line Tool"
   METHOD jclinit()
   METHOD getStaticName_0()
ENDCLASS

FUNCTION LinesGraphicItem_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LinesGraphicItem_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LinesGraphicItem_jstatics
   RETURN Self

METHOD initFields_LinesGraphicItem() CLASS LinesGraphicItem
   LinesGraphicItem_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_gameInputStrings := GameInputStrings_jcls():getInstance_0()
    ::f_active := .F.
    ::f_theta := 0.0
    ::f_color := Color():jinit_Color_1( BasicColorFactory_jcls():getInstance_0():f_WHITE:intValue_0() )
   RETURN Self

METHOD jifaces() CLASS LinesGraphicItem
   RETURN " GraphicItemInterface " + ::JObject:jifaces()

    
METHOD jinit_LinesGraphicItem_0() CLASS LinesGraphicItem
   LOCAL jvcN77277, l_e
   ::JObject:jinit_JObject_0()
   ::initFields_LinesGraphicItem()
        Self:f_points := Points():jinit_Points_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::init_0()
            Self:f_active := .T.
        RECOVER USING jvcN77277
            IF ValType( jvcN77277 ) != "C"
                jvcN77277 := JR_Caught( jvcN77277 )
                IF JR_InstanceOf( jvcN77277, "Exception" )
                l_e := jvcN77277
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_CONSTRUCTOR, l_e )
                ELSE
                    Break( jvcN77277 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD jinit_LinesGraphicItem_1(l_linesNode) CLASS LinesGraphicItem
   LOCAL l_lineNodes, l_numberOfLines, l_index, jvforN77641, l_lineNode, l_pointNodes, l_pointOneNode, l_pointTwoNode
   ::JObject:jinit_JObject_0()
   ::initFields_LinesGraphicItem()
        Self:f_points := Points():jinit_Points_0()
        ::init_0()
        Self:f_active := .F.
        l_lineNodes := DomHelper_jcls():getInstance_0():getWithoutTextNodes_1( l_linesNode:getChildNodes_0() )
        l_numberOfLines := l_lineNodes:size_0()
        l_index := 0
        jvforN77641 := .T.
        DO WHILE IIF( jvforN77641, ( jvforN77641 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_numberOfLines ) )
            l_lineNode := l_lineNodes:get_1( l_index )
            l_pointNodes := DomHelper_jcls():getInstance_0():getWithoutTextNodes_1( l_lineNode:getChildNodes_0() )
            l_pointOneNode := DomHelper_jcls():getInstance_0():searchNodeList_2( PointsDomUtil_jcls():getInstance_0():f_POINTONE, l_pointNodes )
            ::addPoint_1( l_pointOneNode:getChildNodes_0() )
            IF ( l_index == JR_I32( l_numberOfLines - 1 ) )
                l_pointTwoNode := DomHelper_jcls():getInstance_0():searchNodeList_2( PointsDomUtil_jcls():getInstance_0():f_POINTTWO, l_pointNodes )
                ::addPoint_1( l_pointTwoNode:getChildNodes_0() )
            ENDIF
        ENDDO
        IF ( l_numberOfLines == 0 )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Lines node does not contain a line" ) ) )
        ENDIF
   RETURN Self

    
METHOD init_0() CLASS LinesGraphicItem
        Self:f_treeNode := DefaultMutableTreeNode():jinit_DefaultMutableTreeNode_1( ( PointsDomUtil_jcls():getInstance_0():f_LINES + JR_Str( LinesGraphicItem_jcls():f_item ) ) )
        LinesGraphicItem_jcls():f_item++
        Self:f_points:init_0()
        Self:f_pointTreeNodeVector := BasicArrayListD():jinit_BasicArrayListD_0()
        Self:f_fulcrumPoint := PointFactory_jcls():getInstance_0():createXY_2( 0, 0 )
    RETURN NIL

    
METHOD translate_2(l_x, l_y) CLASS LinesGraphicItem
   LOCAL l_basicGraphicsPipeline
        StatusFactory_jcls():getInstance_0():setStatus_1( ( e"Translating: " + JR_Str( Self:f_points:getPoints_0() ) ) )
        l_basicGraphicsPipeline := BasicGraphicsPipeline():jinit_BasicGraphicsPipeline_1( Self:f_points:getPoints_0() )
        l_basicGraphicsPipeline:translate_2( l_x, l_y )
        Self:f_points := Points():jinit_Points_0()
        Self:f_points:addPoints_1( l_basicGraphicsPipeline:getMatrix_0() )
    RETURN NIL

    
METHOD setRotate_1(l_theta) CLASS LinesGraphicItem
        DO WHILE ( l_theta > ( 2.0 * Math_jcls():f_PI ) )
            l_theta := ( l_theta - ( 2.0 * Math_jcls():f_PI ) )
        ENDDO
        DO WHILE ( l_theta < 0.0 )
            l_theta := ( l_theta + ( 2.0 * Math_jcls():f_PI ) )
        ENDDO
        Self:f_theta := l_theta
    RETURN NIL

    
METHOD addRotate_1(l_theta) CLASS LinesGraphicItem
        ::setRotate_1( ( Self:f_theta + l_theta ) )
    RETURN NIL

    
METHOD setAngle_1(l_angle) CLASS LinesGraphicItem
        ::setRotate_1( Math_jcls():toRadians_1( l_angle ) )
    RETURN NIL

    
METHOD addAngle_1(l_angle) CLASS LinesGraphicItem
        ::setRotate_1( ( Self:f_theta + Math_jcls():toRadians_1( l_angle ) ) )
    RETURN NIL

    
METHOD getTreeNode_0() CLASS LinesGraphicItem
        RETURN Self:f_treeNode

    
METHOD getName_0() CLASS LinesGraphicItem
        RETURN LinesGraphicItem_jcls():f_NAME

    
METHOD getStaticName_0() CLASS LinesGraphicItem_jstatics
        RETURN LinesGraphicItem_jcls():f_NAME

    
METHOD addPoint_1_NodeList(l_pointNodes) CLASS LinesGraphicItem
   LOCAL l_list, l_xNode, l_xTextNode, l_xInteger, l_yNode, l_yTextNode, l_yInteger, l_point
        l_list := DomHelper_jcls():getInstance_0():getWithoutTextNodes_1( l_pointNodes )
        l_xNode := DomHelper_jcls():getInstance_0():searchNodeList_2( PositionStrings_jcls():getInstance_0():f_X, l_list )
        l_xTextNode := l_xNode:getFirstChild_0()
        l_xInteger := l_xTextNode:getNodeValue_0()
        l_yNode := DomHelper_jcls():getInstance_0():searchNodeList_2( PositionStrings_jcls():getInstance_0():f_Y, l_list )
        l_yTextNode := l_yNode:getFirstChild_0()
        l_yInteger := l_yTextNode:getNodeValue_0()
        l_point := PointFactory_jcls():getInstance_0():createXY_2( l_xInteger:intValue_0(), l_yInteger:intValue_0() )
        ::addPoint_1( l_point )
    RETURN NIL

    
METHOD addPoint_1_GPoint(l_point) CLASS LinesGraphicItem
        Self:f_points:getPoints_0():add_1( l_point )
        Self:f_logUtil:putF_3( l_point:toString_0(), Self, e"addPoint" )
        Self:f_pointTreeNodeVector:add_1( DefaultMutableTreeNode():jinit_DefaultMutableTreeNode_1( l_point:toString_0() ) )
        Self:f_treeNode:add_1( Self:f_pointTreeNodeVector:get_1( JR_I32( Self:f_pointTreeNodeVector:size_0() - 1 ) ) )
    RETURN NIL

    
METHOD removePoint_0() CLASS LinesGraphicItem
   LOCAL l_point, l_lastPoint, l_index
        l_point := NIL
        IF ( Self:f_points:getSize_0() > 0 )
            l_lastPoint := JR_I32( Self:f_points:getSize_0() - 1 )
            l_point := Self:f_points:getPoints_0():removeAt_1( l_lastPoint )
            l_index := JR_I32( Self:f_pointTreeNodeVector:size_0() - 1 )
            IF ( l_index > 0 )
                Self:f_treeNode:remove_1( Self:f_pointTreeNodeVector:get_1( l_index ) )
                Self:f_pointTreeNodeVector:remove_1( l_index )
            ENDIF
        ENDIF
        RETURN l_point

    
METHOD isActive_0() CLASS LinesGraphicItem
        RETURN Self:f_active

    
METHOD deactivate_0() CLASS LinesGraphicItem
        Self:f_active := .F.
    RETURN NIL

    
METHOD activate_0() CLASS LinesGraphicItem
        Self:f_active := .T.
    RETURN NIL

    
METHOD duplicatePoints_1(l_list) CLASS LinesGraphicItem
   LOCAL l_size, l_index, jvforN80990, l_point
        l_size := l_list:size_0()
        l_index := 0
        jvforN80990 := .T.
        DO WHILE IIF( jvforN80990, ( jvforN80990 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_point := l_list:get_1( l_index )
            IF ( l_point != NIL )
                Self:f_points:getPoints_0():add_1( PointFactory_jcls():getInstance_0():createXY_2( l_point:getX_0(), l_point:getY_0() ) )
                Self:f_pointTreeNodeVector:add_1( DefaultMutableTreeNode():jinit_DefaultMutableTreeNode_1( l_point:toString_0() ) )
                Self:f_treeNode:add_1( Self:f_pointTreeNodeVector:get_1( JR_I32( Self:f_pointTreeNodeVector:size_0() - 1 ) ) )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD duplicate_0() CLASS LinesGraphicItem
   LOCAL l_linesGraphicItem
        l_linesGraphicItem := LinesGraphicItem():jinit_LinesGraphicItem_0()
        l_linesGraphicItem:duplicatePoints_1( Self:f_points:getPoints_0() )
        l_linesGraphicItem:deactivate_0()
        RETURN l_linesGraphicItem

    
METHOD getAngle_0() CLASS LinesGraphicItem
        RETURN Math_jcls():toDegrees_1( Self:f_theta )

    
METHOD setFulcrumPoint_1(l_point) CLASS LinesGraphicItem
        Self:f_fulcrumPoint := l_point
    RETURN NIL

    
METHOD paint_5(l_g, l_canvasAngle, l_dimension, l_x, l_y) CLASS LinesGraphicItem
   LOCAL l_graphics, l_tempPointVector, l_size, l_firstPoint, l_index, jvforN82390, l_secondPoint, jvcN81742, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_graphics := l_g
            l_graphics:setColor_1( ::getColor_0() )
            l_graphics:setStroke_1( BasicStroke():jinit_BasicStroke_1( l_x ) )
            IF ( ::isActive_0() .AND. ( Self:f_currentMousePoint != NIL ) )
                Self:f_points:getPoints_0():add_1( Self:f_currentMousePoint )
            ENDIF
            l_tempPointVector := PointsUtil_jcls():getInstance_0():doTransforms_3( Self:f_points:getPoints_0(), l_canvasAngle, PointFactory_jcls():getInstance_0():createXY_2( l_dimension:getWidth_0(), l_dimension:getHeight_0() ) )
            IF ( ::isActive_0() .AND. ( Self:f_currentMousePoint != NIL ) )
                Self:f_currentMousePoint := Self:f_points:getPoints_0():removeAt_1( JR_I32( Self:f_points:getSize_0() - 1 ) )
            ENDIF
            l_size := l_tempPointVector:size_0()
            l_firstPoint := NIL
            IF ( l_size > 0 )
                l_firstPoint := l_tempPointVector:get_1( 0 )
            ENDIF
            l_index := 1
            jvforN82390 := .T.
            DO WHILE IIF( jvforN82390, ( jvforN82390 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_secondPoint := l_tempPointVector:get_1( l_index )
                l_graphics:drawLine_4( JR_I32( (JR_I32( l_firstPoint:getX_0() * l_x )) - (JR_IDiv( l_x, 4 )) ), JR_I32( (JR_I32( l_firstPoint:getY_0() * l_y )) - (JR_IDiv( l_y, 4 )) ), JR_I32( (JR_I32( l_secondPoint:getX_0() * l_x )) - (JR_IDiv( l_x, 4 )) ), JR_I32( (JR_I32( l_secondPoint:getY_0() * l_y )) - (JR_IDiv( l_y, 4 )) ) )
                l_firstPoint := l_secondPoint
            ENDDO
        RECOVER USING jvcN81742
            IF ValType( jvcN81742 ) != "C"
                jvcN81742 := JR_Caught( jvcN81742 )
                IF JR_InstanceOf( jvcN81742, "Exception" )
                l_e := jvcN81742
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"mouseMoved", l_e )
                ELSE
                    Break( jvcN81742 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD toDom_1(l_canvasDom) CLASS LinesGraphicItem
        RETURN PointsDomUtil_jcls():getInstance_0():toDom_2( l_canvasDom, Self:f_points:getPoints_0() )

    
METHOD isValid_0() CLASS LinesGraphicItem
        RETURN Self:f_points:isValid_0()

    
METHOD getPointsInterface_0() CLASS LinesGraphicItem
        RETURN Self:f_points

    
METHOD setPointsInterface_1(l_points) CLASS LinesGraphicItem
        Self:f_points := l_points
    RETURN NIL

    
METHOD getColor_0() CLASS LinesGraphicItem
        RETURN Self:f_color

    
METHOD setColor_1(l_color) CLASS LinesGraphicItem
        Self:f_color := l_color
    RETURN NIL

    
METHOD mouseClicked_3(l_mouseEvent, l_x, l_y) CLASS LinesGraphicItem
   LOCAL l_mousePoint, l_point, jvcN83424, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_mousePoint := PointFactory_jcls():getInstance_0():createXY_2( l_mouseEvent:getPoint_0():f_x, l_mouseEvent:getPoint_0():f_y )
            IF ( JR_Eq( (hb_bitAnd( l_mouseEvent:getModifiers_0(), l_mouseEvent:f_BUTTON1_MASK )), l_mouseEvent:f_BUTTON1_MASK ) )
                l_point := PointFactory_jcls():getInstance_0():createXY_2( JR_IDiv( l_mousePoint:getX_0(), l_x ), JR_IDiv( l_mousePoint:getY_0(), l_y ) )
                StatusFactory_jcls():getInstance_0():setStatus_1( ( e"Line Point Added: " + l_point:toString_0() ) )
                ::addPoint_1( l_point )
            ELSEIF ( JR_Eq( (hb_bitAnd( l_mouseEvent:getModifiers_0(), l_mouseEvent:f_BUTTON3_MASK )), l_mouseEvent:f_BUTTON3_MASK ) )
                StatusFactory_jcls():getInstance_0():setStatus_1( e"Line Point Removed" )
                ::removePoint_0()
            ENDIF
            Self:f_currentMousePoint := l_mousePoint
        RECOVER USING jvcN83424
            IF ValType( jvcN83424 ) != "C"
                jvcN83424 := JR_Caught( jvcN83424 )
                IF JR_InstanceOf( jvcN83424, "Exception" )
                l_e := jvcN83424
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"mouseMoved", l_e )
                ELSE
                    Break( jvcN83424 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD mouseEntered_1(l_mouseEvent) CLASS LinesGraphicItem
    RETURN NIL

    
METHOD mouseExited_1(l_mouseEvent) CLASS LinesGraphicItem
    RETURN NIL

    
METHOD mousePressed_3(l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell) CLASS LinesGraphicItem
    RETURN NIL

    
METHOD mouseReleased_3(l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell) CLASS LinesGraphicItem
    RETURN NIL

    
METHOD mouseDragged_3(l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell) CLASS LinesGraphicItem
    RETURN NIL

    
METHOD mouseMoved_3(l_mouseEvent, l_x, l_y) CLASS LinesGraphicItem
   LOCAL l_mousePoint, l_point, jvcN84410, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_mousePoint := PointFactory_jcls():getInstance_0():createXY_2( l_mouseEvent:getPoint_0():f_x, l_mouseEvent:getPoint_0():f_y )
            l_point := PointFactory_jcls():getInstance_0():createXY_2( JR_IDiv( l_mousePoint:getX_0(), l_x ), JR_IDiv( l_mousePoint:getY_0(), l_y ) )
            Self:f_currentMousePoint := l_point
        RECOVER USING jvcN84410
            IF ValType( jvcN84410 ) != "C"
                jvcN84410 := JR_Caught( jvcN84410 )
                IF JR_InstanceOf( jvcN84410, "Exception" )
                l_e := jvcN84410
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"mouseMoved", l_e )
                ELSE
                    Break( jvcN84410 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD keyPressed_1(l_keyEvent) CLASS LinesGraphicItem
   LOCAL l_keyCode, jvcN84826, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_keyCode := l_keyEvent:getKeyCode_0()
            IF ( JR_Eq( l_keyCode, l_keyEvent:f_VK_ESCAPE ) )
                StatusFactory_jcls():getInstance_0():setStatus_1( e"Deactivated" )
                ::deactivate_0()
            ELSEIF ( JR_Eq( l_keyCode, l_keyEvent:f_VK_UP ) )
                ::translate_2( 0, JR_I32( - ( 1 ) ) )
            ELSEIF ( JR_Eq( l_keyCode, l_keyEvent:f_VK_DOWN ) )
                ::translate_2( 0, 1 )
            ELSEIF ( JR_Eq( l_keyCode, l_keyEvent:f_VK_LEFT ) )
                ::translate_2( JR_I32( - ( 1 ) ), 0 )
            ELSEIF ( JR_Eq( l_keyCode, l_keyEvent:f_VK_RIGHT ) )
                ::translate_2( 1, 0 )
            ENDIF
        RECOVER USING jvcN84826
            IF ValType( jvcN84826 ) != "C"
                jvcN84826 := JR_Caught( jvcN84826 )
                IF JR_InstanceOf( jvcN84826, "Exception" )
                l_e := jvcN84826
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, ::f_gameInputStrings:f_KEY_PRESSED, l_e )
                ELSE
                    Break( jvcN84826 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD keyReleased_1(l_keyEvent) CLASS LinesGraphicItem
    RETURN NIL

    
METHOD keyTyped_1(l_keyEvent) CLASS LinesGraphicItem
    RETURN NIL


METHOD addPoint_1(a1) CLASS LinesGraphicItem
    IF JR_IsA(a1, "NodeList")
        RETURN ::addPoint_1_NodeList(a1)
    ENDIF
    IF JR_IsA(a1, "GPoint")
        RETURN ::addPoint_1_GPoint(a1)
    ENDIF
    RETURN ::addPoint_1_NodeList(a1)


