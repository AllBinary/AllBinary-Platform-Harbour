// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.canvas
#include "hbclass.ch"

CREATE CLASS CanvasJPanel INHERIT JPanel
   VAR f_logUtil
   VAR f_guiLog
   VAR f_gameInputStrings
   VAR f_selectedTool
   VAR f_graphicItemHashMap
   VAR f_canvasDimension
   VAR f_angle INIT 0.0
   VAR f_canvasTreeNode
   VAR f_frameLabel
   VAR f_workAreaJTreeJPanel
   VAR f_grid
   METHOD initFields_CanvasJPanel()
   METHOD jifaces()
   METHOD jinit_CanvasJPanel_4(l_workAreaJTreeJPanel, l_dimension, l_x, l_y)
   METHOD jinit_CanvasJPanel_3(l_workAreaJTreeJPanel, l_dimension, l_canvasDom)
   METHOD initMyComponents_0()
   METHOD getTreeNode_0()
   METHOD initComponents_0()
   METHOD setCanvasSize_2(l_x, l_y)
   METHOD setGrid_1(l_point)
   METHOD setGrid_2(l_xSize, l_ySize)
   METHOD setDefaultGrid_0()
   METHOD getAngle_0()
   METHOD setAngle_1(l_angle)
   METHOD addAngle_1(l_angle)
   METHOD explodeAll_0()
   METHOD explode_2(l_howMuch, l_explosionType)
   METHOD mirror_0()
   METHOD center_0()
   METHOD setNewTool_0()
   METHOD duplicateGraphicItem_1(l_graphicItem)
   METHOD duplicateGraphicItemHashMap_1(l_hashMap)
   METHOD getGraphicItemHashMap_0()
   METHOD getXPixelsPerWorkAreaPixel_0()
   METHOD getYPixelsPerWorkAreaPixel_0()
   METHOD getSelectedTool_0()
   METHOD drawItems_1(l_graphics)
   METHOD drawGrid_1(l_graphics)
   METHOD paint_1(l_graphics)
   METHOD repaint_0()
   METHOD toDom_0()
   METHOD changed_0()
   METHOD mouseClicked_1(l_mouseEvent)
   METHOD mouseEntered_1(l_mouseEvent)
   METHOD mouseExited_1(l_mouseEvent)
   METHOD mousePressed_1(l_mouseEvent)
   METHOD mouseReleased_1(l_mouseEvent)
   METHOD mouseDragged_1(l_mouseEvent)
   METHOD mouseMoved_1(l_mouseEvent)
   METHOD logMouseEvent_1(l_mouseEvent)
   METHOD keyPressed_1(l_keyEvent)
   METHOD keyReleased_1(l_keyEvent)
   METHOD keyTyped_1(l_keyEvent)
   METHOD delete_1(l_evt)
   METHOD deselect_1(l_evt)
   METHOD highlight_1(l_evt)
   METHOD duplicate_0()
   METHOD duplicate_1(l_event)
   METHOD rotate_1(l_event)
   METHOD getCanvasDimension_0()
   METHOD setCanvasDimension_1(l_canvasDimension)
   METHOD getGrid_0()
ENDCLASS

CREATE CLASS CanvasJPanel_jstatics
   VAR f_frame INIT 0
   VAR f_gridColor
   VAR f_backgroundColor
   METHOD jclinit()
ENDCLASS

FUNCTION CanvasJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CanvasJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CanvasJPanel_jstatics
    ::f_gridColor := Color():jinit_Color_1( BasicColorFactory_jcls():getInstance_0():f_WHITE:intValue_0() )
    ::f_backgroundColor := Color():jinit_Color_1( BasicColorFactory_jcls():getInstance_0():f_CLEAR_COLOR:intValue_0() )
   RETURN Self

METHOD initFields_CanvasJPanel() CLASS CanvasJPanel
   CanvasJPanel_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_guiLog := GuiLog_jcls():getInstance_0()
    ::f_gameInputStrings := GameInputStrings_jcls():getInstance_0()
    ::f_selectedTool := NIL
    ::f_angle := 0.0
   RETURN Self

METHOD jifaces() CLASS CanvasJPanel
   RETURN " MouseListener MouseMotionListener KeyListener MyGraphicItemEventListener " + ::JPanel:jifaces()

    
METHOD jinit_CanvasJPanel_4(l_workAreaJTreeJPanel, l_dimension, l_x, l_y) CLASS CanvasJPanel
   LOCAL jvcN79478, l_e
   ::JPanel:jinit_JPanel_0()
   ::initFields_CanvasJPanel()
        Self:f_grid := Grid():jinit_Grid_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_workAreaJTreeJPanel := l_workAreaJTreeJPanel
            ::initComponents_0()
            ::initMyComponents_0()
            ::setSize_1( l_dimension )
            ::setCanvasSize_2( l_x, l_y )
        RECOVER USING jvcN79478
            IF ValType( jvcN79478 ) != "C"
                jvcN79478 := JR_Caught( jvcN79478 )
                IF JR_InstanceOf( jvcN79478, "Exception" )
                l_e := jvcN79478
            IF LOGGING_jcls():contains_1( LOGGING_jcls():f_GRAPHICSCREATION )
                Self:f_guiLog:put_4( e"Constructor Error", Self, e"contructor", l_e )
            ENDIF
                ELSE
                    Break( jvcN79478 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD jinit_CanvasJPanel_3(l_workAreaJTreeJPanel, l_dimension, l_canvasDom) CLASS CanvasJPanel
   LOCAL l_graphicItemArray, l_size, l_index, jvforN80172, l_graphicItemTreeNode, jvcN79866, l_e
   ::JPanel:jinit_JPanel_0()
   ::initFields_CanvasJPanel()
        Self:f_grid := Grid():jinit_Grid_1( l_canvasDom:getGrid_0() )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_workAreaJTreeJPanel := l_workAreaJTreeJPanel
            ::initComponents_0()
            ::initMyComponents_0()
            ::setSize_1( l_dimension )
            ::setCanvasSize_2( l_canvasDom:getDimension_0():getWidth_0(), l_canvasDom:getDimension_0():getHeight_0() )
            Self:f_graphicItemHashMap := l_canvasDom:getGraphicItemHashMap_0()
            l_graphicItemArray := Self:f_graphicItemHashMap:keySet_0():toArray_0()
            l_size := Len( l_graphicItemArray )
            l_index := 0
            jvforN80172 := .T.
            DO WHILE IIF( jvforN80172, ( jvforN80172 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_graphicItemTreeNode := l_graphicItemArray[ l_index + 1 ]
                Self:f_canvasTreeNode:add_1( l_graphicItemTreeNode )
            ENDDO
            ::repaint_0()
            ::setAngle_1( l_canvasDom:getAngle_0() )
            Self:f_workAreaJTreeJPanel:updateTree_0()
            Self:f_workAreaJTreeJPanel:expand_0()
            Self:f_workAreaJTreeJPanel:repaint_0()
        RECOVER USING jvcN79866
            IF ValType( jvcN79866 ) != "C"
                jvcN79866 := JR_Caught( jvcN79866 )
                IF JR_InstanceOf( jvcN79866, "Exception" )
                l_e := jvcN79866
            IF LOGGING_jcls():contains_1( LOGGING_jcls():f_GRAPHICSCREATION )
                Self:f_guiLog:put_4( e"Constructor Error", Self, e"contructor", l_e )
            ENDIF
                ELSE
                    Break( jvcN79866 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD initMyComponents_0() CLASS CanvasJPanel
        Self:f_frameLabel := CanvasTreeLabel():jinit_CanvasTreeLabel_1( ( e"FrameLabel" + CanvasJPanel_jcls():f_frame:toString_0() ) )
        Self:f_canvasTreeNode := DefaultMutableTreeNode():jinit_DefaultMutableTreeNode_1( Self:f_frameLabel )
        CanvasJPanel_jcls():f_frame++
        Self:f_workAreaJTreeJPanel:add_1( ::getTreeNode_0() )
        Self:f_graphicItemHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        Self:f_grid:f_grid := PointFactory_jcls():getInstance_0():createXY_2( 0, 0 )
        ::setCanvasDimension_1( IntegerDimension():jinit_IntegerDimension_2( 0, 0 ) )
        Self:f_selectedTool := NIL
        ::addKeyListener_1( Self )
        ::addMouseListener_1( Self )
        ::addMouseMotionListener_1( Self )
        MyGraphicItemEventService_jcls():addListener_1( Self )
    RETURN NIL

    
METHOD getTreeNode_0() CLASS CanvasJPanel
        RETURN Self:f_canvasTreeNode

    
METHOD initComponents_0() CLASS CanvasJPanel
        ::setLayout_1( GridLayout():jinit_GridLayout_2( 1, 1 ) )
    RETURN NIL

    
METHOD setCanvasSize_2(l_x, l_y) CLASS CanvasJPanel
        Self:f_grid:f_isGridPossible := .T.
        IF ( l_x <= 0 )
            Self:f_grid:f_isGridPossible := .F.
            Break( JR_Throwable( GraphicsException():jinit_GraphicsException_3( ( e"X Size Error: " + JR_Str( l_x ) ), Self, e"setWorkAreaSize" ) ) )
        ENDIF
        IF ( l_y <= 0 )
            Self:f_grid:f_isGridPossible := .F.
            Break( JR_Throwable( GraphicsException():jinit_GraphicsException_3( ( e"Y Size Error: " + JR_Str( l_y ) ), Self, e"setWorkAreaSize" ) ) )
        ENDIF
        IF ( l_x > ::getWidth_0() )
            Self:f_grid:f_isGridPossible := .F.
        ENDIF
        IF ( l_y > ::getHeight_0() )
            Self:f_grid:f_isGridPossible := .F.
        ENDIF
        ::setCanvasDimension_1( IntegerDimension():jinit_IntegerDimension_2( l_x, l_y ) )
        Self:f_grid:f_isChanged := .T.
    RETURN NIL

    
METHOD setGrid_1(l_point) CLASS CanvasJPanel
        ::setGrid_2( l_point:getX_0(), l_point:getY_0() )
    RETURN NIL

    
METHOD setGrid_2(l_xSize, l_ySize) CLASS CanvasJPanel
   LOCAL jvcN81886, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ( l_xSize >= JR_IDiv( ::getCanvasDimension_0():getWidth_0(), 2 ) ) .OR. ( l_xSize < 1 ) )
                Break( JR_Throwable( GraphicsException():jinit_GraphicsException_3( ( ( ( e"X Size Error: " + JR_Str( l_xSize ) ) + e" WorkArea X: " ) + JR_Str( ::getCanvasDimension_0():getWidth_0() ) ), Self, e"setGrid" ) ) )
            ENDIF
            IF ( ( l_ySize >= JR_IDiv( ::getCanvasDimension_0():getHeight_0(), 2 ) ) .OR. ( l_ySize < 1 ) )
                Break( JR_Throwable( GraphicsException():jinit_GraphicsException_3( ( ( ( e"Y Size Error" + JR_Str( l_ySize ) ) + e" WorkArea Y: " ) + JR_Str( ::getCanvasDimension_0():getHeight_0() ) ), Self, e"setGrid" ) ) )
            ENDIF
            Self:f_grid:f_grid := PointFactory_jcls():getInstance_0():createXY_2( l_xSize, l_ySize )
            Self:f_grid:f_isChanged := .T.
        RECOVER USING jvcN81886
            IF ValType( jvcN81886 ) != "C"
                jvcN81886 := JR_Caught( jvcN81886 )
                IF JR_InstanceOf( jvcN81886, "Exception" )
                l_e := jvcN81886
                ELSE
                    Break( jvcN81886 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD setDefaultGrid_0() CLASS CanvasJPanel
   LOCAL l_xPixelsPerWorkAreaPixel, l_yPixelsPerWorkAreaPixel
        l_xPixelsPerWorkAreaPixel := JR_Div( ::getWidth_0(), ::getCanvasDimension_0():getWidth_0() )
        l_yPixelsPerWorkAreaPixel := JR_Div( ::getHeight_0(), ::getCanvasDimension_0():getHeight_0() )
        ::setGrid_2( 1, 1 )
        Self:f_grid:f_isChanged := .T.
    RETURN NIL

    
METHOD getAngle_0() CLASS CanvasJPanel
        RETURN Self:f_angle

    
METHOD setAngle_1(l_angle) CLASS CanvasJPanel
        Self:f_angle := l_angle
    RETURN NIL

    
METHOD addAngle_1(l_angle) CLASS CanvasJPanel
        ::setAngle_1( ( Self:f_angle + l_angle ) )
    RETURN NIL

    
METHOD explodeAll_0() CLASS CanvasJPanel
   LOCAL l_newPoints, l_graphicItemArray, l_size, l_index, jvforN82940, l_graphicItemNode, l_graphicItem, l_newGraphicItem, l_pointOne, l_pointTwo, l_size2, jvforN83633
        l_newPoints := BasicArrayListD():jinit_BasicArrayListD_0()
        l_graphicItemArray := ::getGraphicItemHashMap_0():keySet_0():toArray_0()
        l_size := Len( l_graphicItemArray )
        l_index := 0
        jvforN82940 := .T.
        DO WHILE IIF( jvforN82940, ( jvforN82940 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_graphicItemNode := l_graphicItemArray[ l_index + 1 ]
            l_graphicItem := ::getGraphicItemHashMap_0():get_1( l_graphicItemNode )
            IF ( JR_Eq( l_graphicItem:getName_0(), LinesGraphicItem_jcls():getStaticName_0() ) )
                DO WHILE ( l_graphicItem:getPointsInterface_0():getSize_0() > 2 )
                    l_newGraphicItem := GraphicItemFactory_jcls():getInstance_0():getInstance_1( l_graphicItem:getName_0() ):getInstance_1( Self )
                    l_pointOne := GPoint_jcls():getInstance_1( l_graphicItem:removePoint_0() )
                    l_pointTwo := GPoint_jcls():getInstance_1( l_graphicItem:removePoint_0() )
                    IF ( ( l_pointOne != NIL ) .AND. ( l_pointTwo != NIL ) )
                        l_newGraphicItem:addPoint_1( l_pointOne )
                        l_newGraphicItem:addPoint_1( l_pointTwo )
                    ENDIF
                    l_newPoints:add_1( l_newGraphicItem )
                ENDDO
            ENDIF
        ENDDO
        l_size2 := l_newPoints:size_0()
        l_index := 0
        jvforN83633 := .T.
        DO WHILE IIF( jvforN83633, ( jvforN83633 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size2 ) )
            l_newGraphicItem := l_newPoints:get_1( l_index )
            Self:f_canvasTreeNode:add_1( l_newGraphicItem:getTreeNode_0() )
            ::getGraphicItemHashMap_0():put_2( l_newGraphicItem:getTreeNode_0(), l_newGraphicItem )
        ENDDO
        Self:f_workAreaJTreeJPanel:updateTree_0()
        Self:f_workAreaJTreeJPanel:expand_0()
        Self:f_workAreaJTreeJPanel:repaint_0()
    RETURN NIL

    
METHOD explode_2(l_howMuch, l_explosionType) CLASS CanvasJPanel
   LOCAL l_graphicItemArray, l_size, l_index, jvforN84080, l_item, l_basicArrayList, l_newPoints, l_angleDelta
        l_graphicItemArray := ::getGraphicItemHashMap_0():keySet_0():toArray_0()
        l_size := Len( l_graphicItemArray )
        l_index := 0
        jvforN84080 := .T.
        DO WHILE IIF( jvforN84080, ( jvforN84080 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_item := ::getGraphicItemHashMap_0():get_1( l_graphicItemArray[ l_index + 1 ] )
            l_basicArrayList := VectorExplosionGenerator_jcls():getInstance_0():createList_3( l_item:getPointsInterface_0():getPoints_0(), l_howMuch, VectorExplosionGenerator_jcls():getInstance_0():f_RANDOM )
            l_newPoints := Points():jinit_Points_0()
            l_newPoints:addPoints_1( l_basicArrayList )
            l_item:setPointsInterface_1( l_newPoints )
            l_angleDelta := RandomRotationFactory_jcls():getInstance_0():getNextRandomAngle_1( l_howMuch )
            l_item:setAngle_1( l_angleDelta )
        ENDDO
        ::repaint_0()
    RETURN NIL

    
METHOD mirror_0() CLASS CanvasJPanel
   LOCAL l_width, l_graphicItemArray, l_size, l_index, jvforN84778, l_item, l_basicArrayList, l_newPoints
        l_width := ::getCanvasDimension_0():getWidth_0()
        l_graphicItemArray := ::getGraphicItemHashMap_0():keySet_0():toArray_0()
        l_size := Len( l_graphicItemArray )
        l_index := 0
        jvforN84778 := .T.
        DO WHILE IIF( jvforN84778, ( jvforN84778 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_item := ::getGraphicItemHashMap_0():get_1( l_graphicItemArray[ l_index + 1 ] )
            l_basicArrayList := VectorMirrorGenerator_jcls():getInstance_0():getInstance_2( l_item:getPointsInterface_0():getPoints_0(), l_width )
            l_newPoints := Points():jinit_Points_0()
            l_newPoints:addPoints_1( l_basicArrayList )
            l_item:setPointsInterface_1( l_newPoints )
        ENDDO
        ::repaint_0()
    RETURN NIL

    
METHOD center_0() CLASS CanvasJPanel
        VectorCenterGenerator():jinit_VectorCenterGenerator_0():transform_1( ::getGraphicItemHashMap_0() )
        ::repaint_0()
    RETURN NIL

    
METHOD setNewTool_0() CLASS CanvasJPanel
   LOCAL l_newNode, jvcN85262, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            StatusFactory_jcls():getInstance_0():setStatus_1( e"Tool Selected" )
            Self:f_selectedTool := ToolFactory_jcls():getInstance_0():getSelectedToolFactory_0():getInstance_1( Self )
            l_newNode := Self:f_selectedTool:getTreeNode_0()
            ::getGraphicItemHashMap_0():put_2( l_newNode, Self:f_selectedTool )
            Self:f_canvasTreeNode:add_1( l_newNode )
            IF ( ::getSelectedTool_0() == NIL )
                Break( JR_Throwable( GraphicsException():jinit_GraphicsException_3( e"No Tool Selected", Self, e"setSelectedTool" ) ) )
            ENDIF
        RECOVER USING jvcN85262
            IF ValType( jvcN85262 ) != "C"
                jvcN85262 := JR_Caught( jvcN85262 )
                IF JR_InstanceOf( jvcN85262, "Exception" )
                l_e := jvcN85262
                ELSE
                    Break( jvcN85262 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD duplicateGraphicItem_1(l_graphicItem) CLASS CanvasJPanel
   LOCAL l_graphicItemClone
        l_graphicItemClone := l_graphicItem:duplicate_0()
        ::getGraphicItemHashMap_0():put_2( l_graphicItemClone:getTreeNode_0(), l_graphicItemClone )
        Self:f_canvasTreeNode:add_1( l_graphicItemClone:getTreeNode_0() )
    RETURN NIL

    
METHOD duplicateGraphicItemHashMap_1(l_hashMap) CLASS CanvasJPanel
   LOCAL l_mutableTreeNodeArray, l_size, l_index, jvforN85921, l_treeNode, l_graphicItem
        l_mutableTreeNodeArray := l_hashMap:keySet_0():toArray_0()
        l_size := Len( l_mutableTreeNodeArray )
        l_index := 0
        jvforN85921 := .T.
        DO WHILE IIF( jvforN85921, ( jvforN85921 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_treeNode := l_mutableTreeNodeArray[ l_index + 1 ]
            l_graphicItem := l_hashMap:get_1( l_treeNode )
            ::duplicateGraphicItem_1( l_graphicItem )
        ENDDO
    RETURN NIL

    
METHOD getGraphicItemHashMap_0() CLASS CanvasJPanel
        RETURN Self:f_graphicItemHashMap

    
METHOD getXPixelsPerWorkAreaPixel_0() CLASS CanvasJPanel
   LOCAL l_x
        l_x := JR_Div( ( ::getGrid_0():f_grid:getX_0() * (( ::getWidth_0() - 10 )) ), ::getCanvasDimension_0():getWidth_0() )
        IF ( ::getGrid_0():getZoom_0() == 1 )
            RETURN 1
        ELSE
            RETURN l_x
        ENDIF
    RETURN NIL

    
METHOD getYPixelsPerWorkAreaPixel_0() CLASS CanvasJPanel
   LOCAL l_y
        l_y := JR_Div( ( ::getGrid_0():f_grid:getY_0() * (( ::getHeight_0() - 10 )) ), ::getCanvasDimension_0():getHeight_0() )
        IF ( ::getGrid_0():getZoom_0() == 1 )
            RETURN 1
        ELSE
            RETURN l_y
        ENDIF
    RETURN NIL

    
METHOD getSelectedTool_0() CLASS CanvasJPanel
        RETURN Self:f_selectedTool

    
METHOD drawItems_1(l_graphics) CLASS CanvasJPanel
   LOCAL l_angleDouble, l_graphicItemArray, l_size, l_index, jvforN86860, l_item
        l_angleDouble := Self:f_angle
        l_graphicItemArray := ::getGraphicItemHashMap_0():keySet_0():toArray_0()
        l_size := Len( l_graphicItemArray )
        l_index := 0
        jvforN86860 := .T.
        DO WHILE IIF( jvforN86860, ( jvforN86860 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_item := ::getGraphicItemHashMap_0():get_1( l_graphicItemArray[ l_index + 1 ] )
            l_item:paint_5( l_graphics, l_angleDouble, ::getCanvasDimension_0(), ::getXPixelsPerWorkAreaPixel_0(), ::getYPixelsPerWorkAreaPixel_0() )
        ENDDO
    RETURN NIL

    
METHOD drawGrid_1(l_graphics) CLASS CanvasJPanel
   LOCAL l_xAdjust, l_yAdjust, l_xLeft, l_yUpper, l_xRight, l_yLower, l_value, jvforN87454, jvforN87614
        l_xAdjust := JR_Div( (JR_Rem( ::getWidth_0(), ::getXPixelsPerWorkAreaPixel_0() )), 2 )
        l_yAdjust := JR_Div( (JR_Rem( ::getHeight_0(), ::getYPixelsPerWorkAreaPixel_0() )), 2 )
        l_xLeft := l_xAdjust
        l_yUpper := l_yAdjust
        l_xRight := ( ::getWidth_0() - l_xAdjust )
        l_yLower := ( ::getHeight_0() - l_yAdjust )
        l_graphics:setColor_1( CanvasJPanel_jcls():f_gridColor )
        l_value := l_yAdjust
        jvforN87454 := .T.
        DO WHILE IIF( jvforN87454, ( jvforN87454 := .F., .T. ), ( l_value := JR_I32( l_value + ::getYPixelsPerWorkAreaPixel_0() ), .T. ) ) .AND. ( ( l_value <= ( ::getHeight_0() - l_yAdjust ) ) )
            l_graphics:drawLine_4( l_xLeft, l_value, l_xRight, l_value )
        ENDDO
        l_value := l_xAdjust
        jvforN87614 := .T.
        DO WHILE IIF( jvforN87614, ( jvforN87614 := .F., .T. ), ( l_value := JR_I32( l_value + ::getYPixelsPerWorkAreaPixel_0() ), .T. ) ) .AND. ( ( l_value <= ( ::getWidth_0() - l_xAdjust ) ) )
            l_graphics:drawLine_4( l_value, l_yUpper, l_value, l_yLower )
        ENDDO
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS CanvasJPanel
   LOCAL jvcN87820, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ::getGrid_0():f_isChanged
                l_graphics:setColor_1( CanvasJPanel_jcls():f_backgroundColor )
                l_graphics:fillRect_4( 0, 0, ::getWidth_0(), ::getHeight_0() )
                IF ( ( ( ::getGrid_0():getZoom_0() > 2 ) .AND. ::getGrid_0():f_isGridOn ) .AND. ::getGrid_0():f_isGridPossible )
                    ::setDefaultGrid_0()
                    ::drawGrid_1( l_graphics )
                ENDIF
                ::drawItems_1( l_graphics )
                l_graphics:drawString_3( ::getAngle_0():toString_0(), ( ::getWidth_0() - 75 ), ( ::getHeight_0() - 15 ) )
                Self:f_grid:f_isChanged := .F.
            ENDIF
        RECOVER USING jvcN87820
            IF ValType( jvcN87820 ) != "C"
                jvcN87820 := JR_Caught( jvcN87820 )
                IF JR_InstanceOf( jvcN87820, "Exception" )
                l_e := jvcN87820
                ELSE
                    Break( jvcN87820 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD repaint_0() CLASS CanvasJPanel
        IF ( Self:f_grid != NIL )
            Self:f_grid:f_isChanged := .T.
        ENDIF
        ::JPanel:repaint_0()
    RETURN NIL

    
METHOD toDom_0() CLASS CanvasJPanel
        RETURN CanvasDom():jinit_CanvasDom_1( Self ):toDom_0()

    
METHOD changed_0() CLASS CanvasJPanel
        Self:f_grid:f_isChanged := .T.
    RETURN NIL

    
METHOD mouseClicked_1(l_mouseEvent) CLASS CanvasJPanel
   LOCAL l_graphicItem
        StatusFactory_jcls():getInstance_0():setStatusNoLog_1( ( MouseStrings_jcls():getInstance_0():f_MOUSE_CLICKED_LABEL + JR_Str( ::logMouseEvent_1( l_mouseEvent ) ) ) )
        IF ( ( ::getSelectedTool_0() != NIL ) .AND. ::getSelectedTool_0():isActive_0() )
            l_graphicItem := ::getSelectedTool_0()
            l_graphicItem:mouseClicked_3( l_mouseEvent, ::getXPixelsPerWorkAreaPixel_0(), ::getYPixelsPerWorkAreaPixel_0() )
        ELSE
            ::setNewTool_0()
            l_graphicItem := ::getSelectedTool_0()
            IF ( l_graphicItem != NIL )
                l_graphicItem:mouseClicked_3( l_mouseEvent, ::getXPixelsPerWorkAreaPixel_0(), ::getYPixelsPerWorkAreaPixel_0() )
            ENDIF
        ENDIF
        Self:f_grid:f_isChanged := .T.
        ::repaint_0()
        Self:f_workAreaJTreeJPanel:updateTree_0()
        Self:f_workAreaJTreeJPanel:expand_0()
        Self:f_workAreaJTreeJPanel:repaint_0()
    RETURN NIL

    
METHOD mouseEntered_1(l_mouseEvent) CLASS CanvasJPanel
        StatusFactory_jcls():getInstance_0():setStatusNoLog_1( ::logMouseEvent_1( l_mouseEvent ) )
    RETURN NIL

    
METHOD mouseExited_1(l_mouseEvent) CLASS CanvasJPanel
        StatusFactory_jcls():getInstance_0():setStatusNoLog_1( ::logMouseEvent_1( l_mouseEvent ) )
    RETURN NIL

    
METHOD mousePressed_1(l_mouseEvent) CLASS CanvasJPanel
   LOCAL l_graphicItem
        StatusFactory_jcls():getInstance_0():setStatusNoLog_1( ( MouseStrings_jcls():getInstance_0():f_MOUSE_PRESSED_LABEL + JR_Str( ::logMouseEvent_1( l_mouseEvent ) ) ) )
        IF ( ::getSelectedTool_0() != NIL )
            l_graphicItem := ::getSelectedTool_0()
            l_graphicItem:mousePressed_3( l_mouseEvent, ::getXPixelsPerWorkAreaPixel_0(), ::getYPixelsPerWorkAreaPixel_0() )
        ENDIF
        ::requestFocus_0()
        Self:f_grid:f_isChanged := .T.
        ::repaint_0()
    RETURN NIL

    
METHOD mouseReleased_1(l_mouseEvent) CLASS CanvasJPanel
   LOCAL l_graphicItem
        StatusFactory_jcls():getInstance_0():setStatusNoLog_1( ( MouseStrings_jcls():getInstance_0():f_MOUSE_RELEASED_LABEL + JR_Str( ::logMouseEvent_1( l_mouseEvent ) ) ) )
        l_graphicItem := ::getSelectedTool_0()
        IF ( l_graphicItem != NIL )
            l_graphicItem:mouseReleased_3( l_mouseEvent, ::getXPixelsPerWorkAreaPixel_0(), ::getYPixelsPerWorkAreaPixel_0() )
        ENDIF
        ::requestFocus_0()
        Self:f_grid:f_isChanged := .T.
        ::repaint_0()
    RETURN NIL

    
METHOD mouseDragged_1(l_mouseEvent) CLASS CanvasJPanel
   LOCAL l_graphicItem
        StatusFactory_jcls():getInstance_0():setStatusNoLog_1( ( MouseStrings_jcls():getInstance_0():f_MOUSE_DRAGGED_LABEL + JR_Str( ::logMouseEvent_1( l_mouseEvent ) ) ) )
        l_graphicItem := ::getSelectedTool_0()
        IF ( l_graphicItem != NIL )
            l_graphicItem:mouseDragged_3( l_mouseEvent, ::getXPixelsPerWorkAreaPixel_0(), ::getYPixelsPerWorkAreaPixel_0() )
        ENDIF
        ::requestFocus_0()
        Self:f_grid:f_isChanged := .T.
        ::repaint_0()
    RETURN NIL

    
METHOD mouseMoved_1(l_mouseEvent) CLASS CanvasJPanel
   LOCAL l_graphicItem
        StatusFactory_jcls():getInstance_0():setStatusNoLog_1( ( MouseStrings_jcls():getInstance_0():f_MOUSE_MOVED_LABEL + JR_Str( ::logMouseEvent_1( l_mouseEvent ) ) ) )
        IF ( ( ::getSelectedTool_0() != NIL ) .AND. ::getSelectedTool_0():isActive_0() )
            l_graphicItem := ::getSelectedTool_0()
            l_graphicItem:mouseMoved_3( l_mouseEvent, ::getXPixelsPerWorkAreaPixel_0(), ::getYPixelsPerWorkAreaPixel_0() )
        ENDIF
        ::requestFocus_0()
        Self:f_grid:f_isChanged := .T.
        ::repaint_0()
    RETURN NIL

    
METHOD logMouseEvent_1(l_mouseEvent) CLASS CanvasJPanel
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( PositionStrings_jcls():getInstance_0():f_X_LABEL )
        l_stringBuffer:appendint_1( JR_IDiv( l_mouseEvent:getX_0(), ::getXPixelsPerWorkAreaPixel_0() ) )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
        l_stringBuffer:append_1( PositionStrings_jcls():getInstance_0():f_Y_LABEL )
        l_stringBuffer:appendint_1( JR_IDiv( l_mouseEvent:getY_0(), ::getYPixelsPerWorkAreaPixel_0() ) )
        RETURN l_stringBuffer:toString_0()

    
METHOD keyPressed_1(l_keyEvent) CLASS CanvasJPanel
   LOCAL l_graphicItemArray, l_size, l_index, jvforN91083, l_graphicItemInterface, l_keyCode, jvcN90963, l_e, l_commonStrings, l_graphicItem
        StatusFactory_jcls():getInstance_0():setStatus_1( e"Key Pressed" )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_graphicItemArray := Self:f_graphicItemHashMap:keySet_0():toArray_0()
            l_size := Len( l_graphicItemArray )
            l_index := 0
            jvforN91083 := .T.
            DO WHILE IIF( jvforN91083, ( jvforN91083 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_graphicItemInterface := Self:f_graphicItemHashMap:get_1( l_graphicItemArray[ l_index + 1 ] )
                l_keyCode := l_keyEvent:getKeyCode_0()
                IF l_graphicItemInterface:isActive_0()
                    IF ( JR_Eq( l_keyCode, l_keyEvent:f_VK_UP ) )
                        l_graphicItemInterface:translate_2( 0, JR_I32( - ( 1 ) ) )
                    ELSEIF ( JR_Eq( l_keyCode, l_keyEvent:f_VK_DOWN ) )
                        l_graphicItemInterface:translate_2( 0, 1 )
                    ELSEIF ( JR_Eq( l_keyCode, l_keyEvent:f_VK_LEFT ) )
                        l_graphicItemInterface:translate_2( JR_I32( - ( 1 ) ), 0 )
                    ELSEIF ( JR_Eq( l_keyCode, l_keyEvent:f_VK_RIGHT ) )
                        l_graphicItemInterface:translate_2( 1, 0 )
                    ENDIF
                ENDIF
            ENDDO
        RECOVER USING jvcN90963
            IF ValType( jvcN90963 ) != "C"
                jvcN90963 := JR_Caught( jvcN90963 )
                IF JR_InstanceOf( jvcN90963, "Exception" )
                l_e := jvcN90963
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, Self:f_gameInputStrings:f_KEY_PRESSED, l_e )
                ELSE
                    Break( jvcN90963 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF ( ( ::getSelectedTool_0() != NIL ) .AND. ::getSelectedTool_0():isActive_0() )
            StatusFactory_jcls():getInstance_0():setStatus_1( e"Key Pressed for Tool" )
            l_graphicItem := ::getSelectedTool_0()
            l_graphicItem:keyPressed_1( l_keyEvent )
        ELSE
            ::setNewTool_0()
        ENDIF
        Self:f_grid:f_isChanged := .T.
        ::repaint_0()
    RETURN NIL

    
METHOD keyReleased_1(l_keyEvent) CLASS CanvasJPanel
    RETURN NIL

    
METHOD keyTyped_1(l_keyEvent) CLASS CanvasJPanel
    RETURN NIL

    
METHOD delete_1(l_evt) CLASS CanvasJPanel
        ::getGraphicItemHashMap_0():remove_1( l_evt:getTreeNode_0() )
        Self:f_workAreaJTreeJPanel:updateTree_0()
        Self:f_workAreaJTreeJPanel:expand_0()
        Self:f_workAreaJTreeJPanel:repaint_0()
    RETURN NIL

    
METHOD deselect_1(l_evt) CLASS CanvasJPanel
   LOCAL l_graphicItemInterface
        l_graphicItemInterface := ::getGraphicItemHashMap_0():get_1( l_evt:getTreeNode_0() )
        IF ( l_graphicItemInterface != NIL )
            l_graphicItemInterface:setColor_1( Color_jcls():f_WHITE )
            l_graphicItemInterface:deactivate_0()
            Self:f_workAreaJTreeJPanel:repaint_0()
        ENDIF
    RETURN NIL

    
METHOD highlight_1(l_evt) CLASS CanvasJPanel
   LOCAL l_graphicItemInterface
        l_graphicItemInterface := ::getGraphicItemHashMap_0():get_1( l_evt:getTreeNode_0() )
        IF ( l_graphicItemInterface != NIL )
            l_graphicItemInterface:setColor_1( Color_jcls():f_YELLOW )
            l_graphicItemInterface:activate_0()
            Self:f_workAreaJTreeJPanel:repaint_0()
        ENDIF
    RETURN NIL

    
METHOD duplicate_0() CLASS CanvasJPanel
   LOCAL l_newCanvasJPanel
        l_newCanvasJPanel := CanvasJPanel():jinit_CanvasJPanel_4( Self:f_workAreaJTreeJPanel, ::getSize_0(), ::getCanvasDimension_0():getWidth_0(), ::getCanvasDimension_0():getHeight_0() )
        l_newCanvasJPanel:setGrid_1( ::getGrid_0():getGrid_0() )
        l_newCanvasJPanel:setAngle_1( ::getAngle_0() )
        l_newCanvasJPanel:duplicateGraphicItemHashMap_1( ::getGraphicItemHashMap_0() )
        Self:f_workAreaJTreeJPanel:updateTree_0()
        Self:f_workAreaJTreeJPanel:expand_0()
        Self:f_workAreaJTreeJPanel:repaint_0()
        RETURN l_newCanvasJPanel

    
METHOD duplicate_1(l_event) CLASS CanvasJPanel
   LOCAL l_treeNode, l_graphicItem
        l_treeNode := l_event:getTreeNode_0()
        l_graphicItem := ::getGraphicItemHashMap_0():get_1( l_treeNode )
        IF ( l_graphicItem != NIL )
            ::duplicateGraphicItem_1( l_graphicItem )
            Self:f_workAreaJTreeJPanel:updateTree_0()
            Self:f_workAreaJTreeJPanel:expand_0()
            Self:f_workAreaJTreeJPanel:repaint_0()
        ENDIF
    RETURN NIL

    
METHOD rotate_1(l_event) CLASS CanvasJPanel
   LOCAL l_treeNode, l_graphicItem
        l_treeNode := l_event:getTreeNode_0()
        l_graphicItem := ::getGraphicItemHashMap_0():get_1( l_treeNode )
        IF ( l_graphicItem != NIL )
            l_graphicItem:addAngle_1( l_event:getAngle_0() )
        ENDIF
    RETURN NIL

    
METHOD getCanvasDimension_0() CLASS CanvasJPanel
        RETURN Self:f_canvasDimension

    
METHOD setCanvasDimension_1(l_canvasDimension) CLASS CanvasJPanel
        Self:f_canvasDimension := l_canvasDimension
    RETURN NIL

    
METHOD getGrid_0() CLASS CanvasJPanel
        RETURN Self:f_grid



