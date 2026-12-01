// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea
#include "hbclass.ch"

CREATE CLASS WorkAreaJPanel INHERIT JPanel
   VAR f_logUtil
   VAR f_canvasJPanelList
   VAR f_canvasHolderJPanel
   VAR f_name
   VAR f_selectedFrame INIT 0
   VAR f_propertiesJPanel
   VAR f_workAreaJTreeJPanel
   VAR f_isPlaying INIT .F.
   VAR f_innerJPanel
   METHOD initFields_WorkAreaJPanel()
   METHOD jifaces()
   METHOD jinit_WorkAreaJPanel_4(l_name, l_dimension, l_x, l_y)
   METHOD jinit_WorkAreaJPanel_2(l_workAreaDom, l_dimension)
   METHOD initMyComponents_1(l_dimension)
   METHOD getCanvasHashMap_0()
   METHOD play_0()
   METHOD stop_0()
   METHOD isPlaying_0()
   METHOD getName_0()
   METHOD setName_1(l_value)
   METHOD disableCanvas_0()
   METHOD enableCanvas_0()
   METHOD deselect_0()
   METHOD select_0()
   METHOD changeZoom_1(l_factor)
   METHOD getCurrentFrame_0()
   METHOD initDuplicate_1(l_newCanvasJPanel)
   METHOD duplicate_1_MutableTreeNode(l_treeNode)
   METHOD autoRotate_2(l_increments, l_totalAngle)
   METHOD explodeAll_0()
   METHOD autoExplode_2(l_numberOfFrames, l_explodeType)
   METHOD autoMirror_0()
   METHOD select_1_int(l_index)
   METHOD select_1_MutableTreeNode(l_treeNode)
   METHOD toDocument_0()
   METHOD initComponents_0()
   METHOD innerJPanelKeyReleased_1(l_evt)
   METHOD innerJPanelKeyPressed_1(l_evt)
   METHOD innerJPanelKeyTyped_1(l_evt)
   METHOD keyPressed_1(l_keyEvent)
   METHOD keyReleased_1(l_keyEvent)
   METHOD keyTyped_1(l_keyEvent)
   METHOD delete_1(l_evt)
   METHOD duplicate_1_MyCanvasEvent(l_evt)
   METHOD select_1_MyCanvasEvent(l_evt)
   METHOD rotate_1(l_evt)
   METHOD explode_1(l_evt)
   METHOD autoExplode_1(l_evt)
   METHOD center_0()
   METHOD center_1(l_evt)
   METHOD run_0()
   METHOD duplicate_1(a1)
   METHOD select_1(a1)
ENDCLASS

CREATE CLASS WorkAreaJPanel_jstatics
   VAR f_document
   METHOD jclinit()
   METHOD getDocument_0()
ENDCLASS

FUNCTION WorkAreaJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkAreaJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkAreaJPanel_jstatics
   RETURN Self

METHOD initFields_WorkAreaJPanel() CLASS WorkAreaJPanel
   WorkAreaJPanel_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_isPlaying := .F.
   RETURN Self

METHOD jifaces() CLASS WorkAreaJPanel
   RETURN " WorkAreaJPanelInterface MyCanvasEventListener EventListener Runnable " + ::JPanel:jifaces()

    
METHOD jinit_WorkAreaJPanel_4(l_name, l_dimension, l_x, l_y) CLASS WorkAreaJPanel
   LOCAL l_canvasJPanel, jvcN78459, l_e
   ::JPanel:jinit_JPanel_0()
   ::initFields_WorkAreaJPanel()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::initComponents_0()
            Self:f_name := l_name
            ::initMyComponents_1( l_dimension )
            Self:f_workAreaJTreeJPanel := WorkAreaJTreeJPanel():jinit_WorkAreaJTreeJPanel_1( Self:f_name )
            l_canvasJPanel := CanvasJPanel():jinit_CanvasJPanel_4( Self:f_workAreaJTreeJPanel, ::getSize_0(), l_x, l_y )
            Self:f_canvasJPanelList:add_1( l_canvasJPanel )
            Self:f_selectedFrame := 0
            Self:f_propertiesJPanel:set_1( Self:f_workAreaJTreeJPanel )
            Self:f_canvasHolderJPanel:add_1( l_canvasJPanel )
        RECOVER USING jvcN78459
            IF ValType( jvcN78459 ) != "C"
                jvcN78459 := JR_Caught( jvcN78459 )
                IF JR_InstanceOf( jvcN78459, "Exception" )
                l_e := jvcN78459
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN78459 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD jinit_WorkAreaJPanel_2(l_workAreaDom, l_dimension) CLASS WorkAreaJPanel
   LOCAL l_canvasNodeList, l_numberOfFrames, l_index, jvforN79113, l_node, l_canvasJPanel, jvcN78946, l_e
   ::JPanel:jinit_JPanel_0()
   ::initFields_WorkAreaJPanel()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::initComponents_0()
            Self:f_name := l_workAreaDom:getName_0()
            ::initMyComponents_1( l_dimension )
            l_canvasNodeList := l_workAreaDom:getCanvasNodes_0()
            l_numberOfFrames := l_canvasNodeList:size_0()
            l_index := 0
            jvforN79113 := .T.
            DO WHILE IIF( jvforN79113, ( jvforN79113 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_numberOfFrames ) )
                l_node := l_canvasNodeList:get_1( l_index )
                l_canvasJPanel := CanvasJPanel():jinit_CanvasJPanel_3( Self:f_workAreaJTreeJPanel, ::getSize_0(), CanvasDom():jinit_CanvasDom_1( l_node ) )
                Self:f_canvasJPanelList:add_1( l_canvasJPanel )
            ENDDO
            Self:f_selectedFrame := 0
            Self:f_canvasHolderJPanel:add_1( ::getCurrentFrame_0() )
            Self:f_propertiesJPanel:set_1( Self:f_workAreaJTreeJPanel )
        RECOVER USING jvcN78946
            IF ValType( jvcN78946 ) != "C"
                jvcN78946 := JR_Caught( jvcN78946 )
                IF JR_InstanceOf( jvcN78946, "Exception" )
                l_e := jvcN78946
            IF LOGGING_jcls():contains_1( LOGGING_jcls():f_LOADINGERROR )
                Self:f_logUtil:put_4( e"Constructor Error", Self, e"WorkAreaJPanel", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN78946 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD initMyComponents_1(l_dimension) CLASS WorkAreaJPanel
   LOCAL l_gridBagLayout, l_gridBagConstraints, l_toolJPanel
        Self:f_workAreaJTreeJPanel := WorkAreaJTreeJPanel():jinit_WorkAreaJTreeJPanel_1( Self:f_name )
        Self:f_canvasHolderJPanel := JPanel():jinit_JPanel_0()
        Self:f_canvasHolderJPanel:setSize_1( l_dimension )
        Self:f_canvasHolderJPanel:setLayout_1( GridLayout():jinit_GridLayout_2( 1, 1 ) )
        ::setSize_1( l_dimension )
        Self:f_canvasJPanelList := LinkedList():jinit_LinkedList_0()
        l_gridBagLayout := GridBagLayout():jinit_GridBagLayout_0()
        l_gridBagConstraints := GridBagConstraints():jinit_GridBagConstraints_0()
        Self:f_innerJPanel:setLayout_1( l_gridBagLayout )
        l_gridBagConstraints:f_gridx := 0
        l_gridBagConstraints:f_gridy := 0
        l_gridBagConstraints:f_gridwidth := 1
        l_gridBagConstraints:f_fill := GridBagConstraints_jcls():f_BOTH
        l_gridBagConstraints:f_weightx := 0.05
        l_gridBagConstraints:f_weighty := 0.05
        l_toolJPanel := ToolJPanel():jinit_ToolJPanel_0()
        l_gridBagLayout:setConstraints_2( l_toolJPanel, l_gridBagConstraints )
        Self:f_innerJPanel:add_1( l_toolJPanel )
        l_gridBagConstraints := GridBagConstraints():jinit_GridBagConstraints_0()
        l_gridBagConstraints:f_gridx := 1
        l_gridBagConstraints:f_gridy := 0
        l_gridBagConstraints:f_gridwidth := 6
        l_gridBagConstraints:f_fill := GridBagConstraints_jcls():f_BOTH
        l_gridBagConstraints:f_weightx := 1
        l_gridBagConstraints:f_weighty := 1
        l_gridBagLayout:setConstraints_2( Self:f_canvasHolderJPanel, l_gridBagConstraints )
        Self:f_innerJPanel:add_1( Self:f_canvasHolderJPanel )
        l_gridBagConstraints := GridBagConstraints():jinit_GridBagConstraints_0()
        l_gridBagConstraints:f_gridx := 8
        l_gridBagConstraints:f_gridy := 0
        l_gridBagConstraints:f_gridwidth := GridBagConstraints_jcls():f_REMAINDER
        l_gridBagConstraints:f_fill := GridBagConstraints_jcls():f_BOTH
        l_gridBagConstraints:f_weightx := 0.1
        l_gridBagConstraints:f_weighty := 0.1
        Self:f_propertiesJPanel := PropertiesJPanel():jinit_PropertiesJPanel_0()
        l_gridBagLayout:setConstraints_2( Self:f_propertiesJPanel, l_gridBagConstraints )
        Self:f_innerJPanel:add_1( Self:f_propertiesJPanel )
        MyCanvasEventService_jcls():addListener_1( Self )
    RETURN NIL

    
METHOD getCanvasHashMap_0() CLASS WorkAreaJPanel
   LOCAL l_canvasJPanelHashMap, l_size, l_index, jvforN81164, l_canvasJPanel
        l_canvasJPanelHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_size := Self:f_canvasJPanelList:size_0()
        l_index := 0
        jvforN81164 := .T.
        DO WHILE IIF( jvforN81164, ( jvforN81164 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_canvasJPanel := Self:f_canvasJPanelList:get_1( l_index )
            l_canvasJPanelHashMap:put_2( l_canvasJPanel:getTreeNode_0(), l_index )
        ENDDO
        RETURN l_canvasJPanelHashMap

    
METHOD play_0() CLASS WorkAreaJPanel
        Self:f_isPlaying := .T.
    RETURN NIL

    
METHOD stop_0() CLASS WorkAreaJPanel
        Self:f_isPlaying := .F.
    RETURN NIL

    
METHOD isPlaying_0() CLASS WorkAreaJPanel
        RETURN Self:f_isPlaying

    
METHOD getName_0() CLASS WorkAreaJPanel
        RETURN Self:f_name

    
METHOD setName_1(l_value) CLASS WorkAreaJPanel
        Self:f_name := l_value
    RETURN NIL

    
METHOD disableCanvas_0() CLASS WorkAreaJPanel
        Self:f_canvasHolderJPanel:removeAll_0()
    RETURN NIL

    
METHOD enableCanvas_0() CLASS WorkAreaJPanel
        Self:f_canvasHolderJPanel:add_1( ::getCurrentFrame_0() )
    RETURN NIL

    
METHOD deselect_0() CLASS WorkAreaJPanel
        ::JPanel:setVisible_1( .F. )
    RETURN NIL

    
METHOD select_0() CLASS WorkAreaJPanel
   LOCAL l_component
        ::JPanel:setVisible_1( .T. )
        IF ( JR_Eq( Self:f_canvasHolderJPanel:getComponentCount_0(), 1 ) )
            l_component := Self:f_canvasHolderJPanel:getComponent_1( 0 )
            IF ( l_component != NIL )
                l_component:repaint_0()
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD changeZoom_1(l_factor) CLASS WorkAreaJPanel
   LOCAL l_size, l_index, jvforN82112, l_canvasJPanel
        l_size := Self:f_canvasJPanelList:size_0()
        l_index := 0
        jvforN82112 := .T.
        DO WHILE IIF( jvforN82112, ( jvforN82112 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_canvasJPanel := Self:f_canvasJPanelList:get_1( l_index )
            l_canvasJPanel:getGrid_0():setZoom_1( JR_I32( l_canvasJPanel:getGrid_0():getZoom_0() + l_factor ) )
        ENDDO
    RETURN NIL

    
METHOD getCurrentFrame_0() CLASS WorkAreaJPanel
        RETURN Self:f_canvasJPanelList:get_1( Self:f_selectedFrame )

    
METHOD initDuplicate_1(l_newCanvasJPanel) CLASS WorkAreaJPanel
        IF ( l_newCanvasJPanel != NIL )
            Self:f_canvasJPanelList:add_1( l_newCanvasJPanel )
            ::select_1( JR_I32( Self:f_canvasJPanelList:size_0() - 1 ) )
        ENDIF
    RETURN NIL

    
METHOD duplicate_1_MutableTreeNode(l_treeNode) CLASS WorkAreaJPanel
   LOCAL l_canvasJPanelHashMap, l_frameInteger, l_canvasJPanel
        l_canvasJPanelHashMap := ::getCanvasHashMap_0()
        IF l_canvasJPanelHashMap:containsKey_1( l_treeNode )
            l_frameInteger := l_canvasJPanelHashMap:get_1( l_treeNode )
            l_canvasJPanel := Self:f_canvasJPanelList:get_1( l_frameInteger:intValue_0() )
            ::initDuplicate_1( l_canvasJPanel:duplicate_0() )
        ENDIF
    RETURN NIL

    
METHOD autoRotate_2(l_increments, l_totalAngle) CLASS WorkAreaJPanel
   LOCAL l_incrementAngle, l_index, jvforN82968, l_canvasJPanel, l_newCanvasJPanel
        l_incrementAngle := (JR_IDiv( l_totalAngle, l_increments ))
        l_index := 1
        jvforN82968 := .T.
        DO WHILE IIF( jvforN82968, ( jvforN82968 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_increments ) )
            l_canvasJPanel := ::getCurrentFrame_0()
            l_newCanvasJPanel := l_canvasJPanel:duplicate_0()
            l_newCanvasJPanel:setAngle_1( JR_I32( l_incrementAngle * l_index ) )
            ::initDuplicate_1( l_newCanvasJPanel )
        ENDDO
    RETURN NIL

    
METHOD explodeAll_0() CLASS WorkAreaJPanel
   LOCAL l_canvasJPanel
        l_canvasJPanel := ::getCurrentFrame_0()
        l_canvasJPanel:explodeAll_0()
    RETURN NIL

    
METHOD autoExplode_2(l_numberOfFrames, l_explodeType) CLASS WorkAreaJPanel
   LOCAL l_index, jvforN83371, l_canvasJPanel, l_newCanvasJPanel
        l_index := 1
        jvforN83371 := .T.
        DO WHILE IIF( jvforN83371, ( jvforN83371 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_numberOfFrames ) )
            l_canvasJPanel := ::getCurrentFrame_0()
            l_newCanvasJPanel := l_canvasJPanel:duplicate_0()
            l_newCanvasJPanel:explode_2( JR_I32( l_index + 1 ), l_explodeType )
            ::initDuplicate_1( l_newCanvasJPanel )
        ENDDO
    RETURN NIL

    
METHOD autoMirror_0() CLASS WorkAreaJPanel
   LOCAL l_canvasJPanel, l_newCanvasJPanel
        l_canvasJPanel := ::getCurrentFrame_0()
        l_newCanvasJPanel := l_canvasJPanel:duplicate_0()
        l_newCanvasJPanel:mirror_0()
        ::initDuplicate_1( l_newCanvasJPanel )
    RETURN NIL

    
METHOD select_1_int(l_index) CLASS WorkAreaJPanel
   LOCAL l_canvasJPanel
        IF ( l_index < Self:f_canvasJPanelList:size_0() )
            l_canvasJPanel := Self:f_canvasJPanelList:get_1( l_index )
            IF ( l_canvasJPanel != NIL )
                Self:f_canvasHolderJPanel:removeAll_0()
                Self:f_canvasHolderJPanel:add_1( l_canvasJPanel )
                Self:f_selectedFrame := l_index
                l_canvasJPanel:changed_0()
                Self:f_canvasHolderJPanel:repaint_0()
                l_canvasJPanel:repaint_0()
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD select_1_MutableTreeNode(l_treeNode) CLASS WorkAreaJPanel
   LOCAL l_canvasJPanelHashMap, l_frameInteger
        l_canvasJPanelHashMap := ::getCanvasHashMap_0()
        l_frameInteger := l_canvasJPanelHashMap:get_1( l_treeNode )
        IF ( l_frameInteger != NIL )
            ::select_1( l_frameInteger:intValue_0() )
        ENDIF
    RETURN NIL

    
METHOD getDocument_0() CLASS WorkAreaJPanel_jstatics
        RETURN WorkAreaJPanel_jcls():f_document

    
METHOD toDocument_0() CLASS WorkAreaJPanel
   LOCAL l_workAreaNode, l_nameNode, l_nameTextNode, l_framesNode, l_size, l_index, jvforN84861, l_canvasJPanel
        WorkAreaJPanel_jcls():f_document := DomHelper_jcls():getInstance_0():createDocument_0()
        l_workAreaNode := WorkAreaJPanel_jcls():f_document:createElement_1( WorkAreaDom_jcls():f_WORKAREA )
        l_nameNode := WorkAreaJPanel_jcls():f_document:createElement_1( WorkAreaDom_jcls():f_NAME_4 )
        l_nameTextNode := WorkAreaJPanel_jcls():f_document:createTextNode_1( Self:f_name )
        l_nameNode:appendChild_1( l_nameTextNode )
        l_framesNode := WorkAreaJPanel_jcls():f_document:createElement_1( WorkAreaDom_jcls():f_FRAMES )
        l_size := Self:f_canvasJPanelList:size_0()
        l_index := 0
        jvforN84861 := .T.
        DO WHILE IIF( jvforN84861, ( jvforN84861 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_canvasJPanel := Self:f_canvasJPanelList:get_1( l_index )
            l_framesNode:appendChild_1( l_canvasJPanel:toDom_0() )
        ENDDO
        l_workAreaNode:appendChild_1( l_nameNode )
        l_workAreaNode:appendChild_1( l_framesNode )
        WorkAreaJPanel_jcls():f_document:appendChild_1( l_workAreaNode )
        RETURN WorkAreaJPanel_jcls():f_document

    
METHOD initComponents_0() CLASS WorkAreaJPanel
        Self:f_innerJPanel := JPanel():jinit_JPanel_0()
        ::setLayout_1( GridLayout():jinit_GridLayout_2( 1, 1 ) )
        Self:f_innerJPanel:addKeyListener_1( WorkAreaJPanel_WorkAreaJPanel_An_818c665246():jinit_WorkAreaJPanel_WorkAreaJPa_32f26e8a33( Self ) )
        ::add_1( Self:f_innerJPanel )
    RETURN NIL

    
METHOD innerJPanelKeyReleased_1(l_evt) CLASS WorkAreaJPanel
        StatusFactory_jcls():getInstance_0():setStatus_1( e"Key Pressed1" )
    RETURN NIL

    
METHOD innerJPanelKeyPressed_1(l_evt) CLASS WorkAreaJPanel
        StatusFactory_jcls():getInstance_0():setStatus_1( e"Key Pressed2" )
    RETURN NIL

    
METHOD innerJPanelKeyTyped_1(l_evt) CLASS WorkAreaJPanel
        StatusFactory_jcls():getInstance_0():setStatus_1( e"Key Pressed3" )
    RETURN NIL

    
METHOD keyPressed_1(l_keyEvent) CLASS WorkAreaJPanel
        ::getCurrentFrame_0():keyPressed_1( l_keyEvent )
    RETURN NIL

    
METHOD keyReleased_1(l_keyEvent) CLASS WorkAreaJPanel
    RETURN NIL

    
METHOD keyTyped_1(l_keyEvent) CLASS WorkAreaJPanel
    RETURN NIL

    
METHOD delete_1(l_evt) CLASS WorkAreaJPanel
   LOCAL l_canvasJPanelHashMap, l_frameInt
        l_canvasJPanelHashMap := ::getCanvasHashMap_0()
        IF l_canvasJPanelHashMap:containsKey_1( l_evt:getTreeNode_0() )
            Self:f_canvasHolderJPanel:removeAll_0()
            l_frameInt := l_canvasJPanelHashMap:get_1( l_evt:getTreeNode_0() )
            Self:f_canvasJPanelList:remove_1( l_frameInt:intValue_0() )
            ::select_1( l_frameInt:intValue_0() )
        ENDIF
    RETURN NIL

    
METHOD duplicate_1_MyCanvasEvent(l_evt) CLASS WorkAreaJPanel
        ::duplicate_1( l_evt:getTreeNode_0() )
    RETURN NIL

    
METHOD select_1_MyCanvasEvent(l_evt) CLASS WorkAreaJPanel
        ::select_1( l_evt:getTreeNode_0() )
        StatusFactory_jcls():getInstance_0():setStatus_1( e"Frame Selected" )
    RETURN NIL

    
METHOD rotate_1(l_evt) CLASS WorkAreaJPanel
   LOCAL l_canvasJPanelHashMap, l_treeNode, l_frameInt, l_canvasJPanel
        l_canvasJPanelHashMap := ::getCanvasHashMap_0()
        l_treeNode := l_evt:getTreeNode_0()
        l_frameInt := l_canvasJPanelHashMap:get_1( l_evt:getTreeNode_0() )
        l_canvasJPanel := Self:f_canvasJPanelList:get_1( l_frameInt:intValue_0() )
        IF ( l_canvasJPanel != NIL )
            l_canvasJPanel:addAngle_1( l_evt:getAngle_0() )
            ::select_1( l_frameInt:intValue_0() )
        ENDIF
        StatusFactory_jcls():getInstance_0():setStatus_1( e"Canvas Rotated" )
    RETURN NIL

    
METHOD explode_1(l_evt) CLASS WorkAreaJPanel
        ::explodeAll_0()
    RETURN NIL

    
METHOD autoExplode_1(l_evt) CLASS WorkAreaJPanel
        ::autoExplode_2( 10, 0 )
    RETURN NIL

    
METHOD center_0() CLASS WorkAreaJPanel
   LOCAL l_canvasJPanel
        l_canvasJPanel := ::getCurrentFrame_0()
        l_canvasJPanel:center_0()
    RETURN NIL

    
METHOD center_1(l_evt) CLASS WorkAreaJPanel
        ::center_0()
    RETURN NIL

    
METHOD run_0() CLASS WorkAreaJPanel
   LOCAL l_size, l_index, jvforN87211, jvcN87093, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            DO WHILE .T.
                IF ::isPlaying_0()
                    l_size := Self:f_canvasJPanelList:size_0()
                    l_index := 0
                    jvforN87211 := .T.
                    DO WHILE IIF( jvforN87211, ( jvforN87211 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                        IF ( ! ::isPlaying_0() )
                            EXIT
                        ENDIF
                        ::select_1( l_index )
                        JThread_jcls():sleep_1( 100 )
                    ENDDO
                ELSE
                    JThread_jcls():sleep_1( 500 )
                ENDIF
                JThread_jcls():sleep_1( 250 )
            ENDDO
        RECOVER USING jvcN87093
            IF ValType( jvcN87093 ) != "C"
                jvcN87093 := JR_Caught( jvcN87093 )
                IF JR_InstanceOf( jvcN87093, "Exception" )
                l_e := jvcN87093
                ELSE
                    Break( jvcN87093 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL


METHOD duplicate_1(a1) CLASS WorkAreaJPanel
    IF JR_IsA(a1, "MutableTreeNode")
        RETURN ::duplicate_1_MutableTreeNode(a1)
    ENDIF
    IF JR_IsA(a1, "MyCanvasEvent")
        RETURN ::duplicate_1_MyCanvasEvent(a1)
    ENDIF
    RETURN ::duplicate_1_MutableTreeNode(a1)

METHOD select_1(a1) CLASS WorkAreaJPanel
    IF JR_IsInt(a1)
        RETURN ::select_1_int(a1)
    ENDIF
    IF JR_IsA(a1, "MutableTreeNode")
        RETURN ::select_1_MutableTreeNode(a1)
    ENDIF
    IF JR_IsA(a1, "MyCanvasEvent")
        RETURN ::select_1_MyCanvasEvent(a1)
    ENDIF
    RETURN ::select_1_int(a1)

CREATE CLASS WorkAreaJPanel_WorkAreaJPanel_An_818c665246 INHERIT KeyAdapter
   VAR f_jouter
   MESSAGE initFields_WorkAreaJPanel_WorkAr_db2c3cc21a METHOD jm1()
   MESSAGE jinit_WorkAreaJPanel_WorkAreaJPa_32f26e8a33 METHOD jm2(l_jouter)
   METHOD keyTyped_1(l_evt)
   METHOD keyPressed_1(l_evt)
   METHOD keyReleased_1(l_evt)
ENDCLASS

CREATE CLASS WorkAreaJPanel_WorkAreaJPanel_An_818c665246_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WorkAreaJPanel_WorkAreaJPanel_An_818c665246_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkAreaJPanel_WorkAreaJPanel_An_818c665246_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkAreaJPanel_WorkAreaJPanel_An_818c665246_jstatics
   RETURN Self

METHOD jm1() CLASS WorkAreaJPanel_WorkAreaJPanel_An_818c665246
   WorkAreaJPanel_WorkAreaJPanel_An_818c665246_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS WorkAreaJPanel_WorkAreaJPanel_An_818c665246
            ::KeyAdapter:jinit_KeyAdapter_0(  )
            ::initFields_WorkAreaJPanel_WorkAr_db2c3cc21a()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD keyTyped_1(l_evt) CLASS WorkAreaJPanel_WorkAreaJPanel_An_818c665246
            ::f_jouter:innerJPanelKeyTyped_1( l_evt )
        RETURN NIL

        
METHOD keyPressed_1(l_evt) CLASS WorkAreaJPanel_WorkAreaJPanel_An_818c665246
            ::f_jouter:innerJPanelKeyPressed_1( l_evt )
        RETURN NIL

        
METHOD keyReleased_1(l_evt) CLASS WorkAreaJPanel_WorkAreaJPanel_An_818c665246
            ::f_jouter:innerJPanelKeyReleased_1( l_evt )
        RETURN NIL



