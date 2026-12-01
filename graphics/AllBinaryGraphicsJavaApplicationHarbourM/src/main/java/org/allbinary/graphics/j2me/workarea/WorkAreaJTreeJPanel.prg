// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea
#include "hbclass.ch"

CREATE CLASS WorkAreaJTreeJPanel INHERIT JPanel
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_rootTreeNode
   VAR f_workAreaJTree
   VAR f_highlightedBasicArrayList
   VAR f_copyJMenuItem
   VAR f_deleteJMenuItem
   VAR f_itemJPopupMenu
   VAR f_itemJScrollPane1
   VAR f_rotateJMenuItem
   VAR f_workAreaPropertiesJPanel
   METHOD initFields_WorkAreaJTreeJPanel()
   METHOD jinit_WorkAreaJTreeJPanel_1(l_workAreaName)
   METHOD add_1(l_treeNode)
   METHOD updateTree_0()
   METHOD getNode_1_TreePathA(l_treePathArray)
   METHOD getNode_1_TreePath(l_treePath)
   METHOD deselectAll_0()
   METHOD selectGraphicItem_1(l_node)
   METHOD removeGraphicItem_1(l_node)
   METHOD removeCanvas_1(l_node)
   METHOD remove_1(l_treePath)
   METHOD copy_0()
   METHOD copy_1(l_treePath)
   METHOD rotate_2(l_treePath, l_angle)
   METHOD getRootTreeNode_0()
   METHOD expand_0()
   METHOD expand_1(l_treePath)
   METHOD initComponents_0()
   METHOD rotateJMenuItemMousePressed_1(l_evt)
   METHOD workAreaJTreeMousePressed_1(l_evt)
   MESSAGE itemJPopupMenuPopupMenuWillBecomeInvisible_1 METHOD jm1(l_evt)
   METHOD itemJPopupMenuPopupMenuWillBecomeVisible_1(l_evt)
   METHOD copyJMenuItemMousePressed_1(l_evt)
   METHOD deleteJMenuItemMousePressed_1(l_evt)
   METHOD workAreaPropertiesJPanelMousePressed_1(l_evt)
   METHOD getNode_1(a1)
ENDCLASS

CREATE CLASS WorkAreaJTreeJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WorkAreaJTreeJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkAreaJTreeJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkAreaJTreeJPanel_jstatics
   RETURN Self

METHOD initFields_WorkAreaJTreeJPanel() CLASS WorkAreaJTreeJPanel
   WorkAreaJTreeJPanel_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_WorkAreaJTreeJPanel_1(l_workAreaName) CLASS WorkAreaJTreeJPanel
   ::JPanel:jinit_JPanel_0()
   ::initFields_WorkAreaJTreeJPanel()
        ::initComponents_0()
        Self:f_rootTreeNode := DefaultMutableTreeNode():jinit_DefaultMutableTreeNode_1( l_workAreaName )
        Self:f_workAreaPropertiesJPanel:removeAll_0()
        ::updateTree_0()
        Self:f_highlightedBasicArrayList := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD add_1(l_treeNode) CLASS WorkAreaJTreeJPanel
        Self:f_rootTreeNode:add_1( l_treeNode )
    RETURN NIL

    
METHOD updateTree_0() CLASS WorkAreaJTreeJPanel
        Self:f_workAreaJTree := JTree():jinit_JTree_1( Self:f_rootTreeNode )
        Self:f_workAreaJTree:addMouseListener_1( WorkAreaJTreeJPanel_WorkAreaJTre_7b30790631():jinit_WorkAreaJTreeJPanel_WorkAr_f39ac1771e( Self ) )
        Self:f_workAreaPropertiesJPanel:removeAll_0()
        Self:f_workAreaPropertiesJPanel:add_1( Self:f_workAreaJTree )
    RETURN NIL

    
METHOD getNode_1_TreePathA(l_treePathArray) CLASS WorkAreaJTreeJPanel
   LOCAL l_basicArrayList, l_index, jvforN73712
        l_basicArrayList := BasicArrayListD():jinit_BasicArrayListD_0()
        IF ( l_treePathArray != NIL )
            l_index := 0
            jvforN73712 := .T.
            DO WHILE IIF( jvforN73712, ( jvforN73712 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_treePathArray ) ) )
                l_basicArrayList:add_1( ::getNode_1( l_treePathArray[ l_index + 1 ] ) )
            ENDDO
        ENDIF
        RETURN l_basicArrayList

    
METHOD getNode_1_TreePath(l_treePath) CLASS WorkAreaJTreeJPanel
   LOCAL l_obj, l_node
        IF ( l_treePath != NIL )
            l_obj := l_treePath:getPath_0()
            IF ( l_obj != NIL )
                l_node := l_obj[ JR_I32( Len( l_obj ) - 1 ) + 1 ]
                RETURN l_node
            ENDIF
        ENDIF
        RETURN NIL

    
METHOD deselectAll_0() CLASS WorkAreaJTreeJPanel
   LOCAL l_size, l_index, jvforN74262, l_node
        l_size := Self:f_highlightedBasicArrayList:size_0()
        Self:f_logUtil:putF_3( ( e"size: " + JR_Str( l_size ) ), Self, e"deselectAll" )
        l_index := 0
        jvforN74262 := .T.
        DO WHILE IIF( jvforN74262, ( jvforN74262 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_node := Self:f_highlightedBasicArrayList:get_1( l_index )
            MyGraphicItemEventService_jcls():fire_1( MyGraphicItemEvent():jinit_MyGraphicItemEvent_1( MyGraphicItemEventSource():jinit_MyGraphicItemEventSource_2( MyGraphicItemEventService_jcls():f_DESELECT, l_node ) ) )
        ENDDO
        Self:f_highlightedBasicArrayList:clear_0()
    RETURN NIL

    
METHOD selectGraphicItem_1(l_node) CLASS WorkAreaJTreeJPanel
        Self:f_highlightedBasicArrayList:add_1( l_node )
        MyGraphicItemEventService_jcls():fire_1( MyGraphicItemEvent():jinit_MyGraphicItemEvent_1( MyGraphicItemEventSource():jinit_MyGraphicItemEventSource_2( MyGraphicItemEventService_jcls():f_SELECT, l_node ) ) )
    RETURN NIL

    
METHOD removeGraphicItem_1(l_node) CLASS WorkAreaJTreeJPanel
        MyGraphicItemEventService_jcls():fire_1( MyGraphicItemEvent():jinit_MyGraphicItemEvent_1( MyGraphicItemEventSource():jinit_MyGraphicItemEventSource_2( MyGraphicItemEventService_jcls():f_DELETE, l_node ) ) )
    RETURN NIL

    
METHOD removeCanvas_1(l_node) CLASS WorkAreaJTreeJPanel
        MyCanvasEventService_jcls():fire_1( MyCanvasEvent():jinit_MyCanvasEvent_1( MyCanvasEventSource():jinit_MyCanvasEventSource_2( MyCanvasEventService_jcls():f_DELETE, l_node ) ) )
    RETURN NIL

    
METHOD remove_1(l_treePath) CLASS WorkAreaJTreeJPanel
   LOCAL l_node, l_parent
        l_node := ::getNode_1( l_treePath )
        IF ( l_node != NIL )
            IF JR_InstanceOf( l_node:getUserObject_0(), "CanvasTreeLabel" )
                ::removeCanvas_1( l_node )
            ELSE
                ::removeGraphicItem_1( l_node )
            ENDIF
        ENDIF
        l_parent := l_node:getParent_0()
        l_parent:remove_1( l_node )
    RETURN NIL

    
METHOD copy_0() CLASS WorkAreaJTreeJPanel
   LOCAL l_treePath
        l_treePath := Self:f_workAreaJTree:getSelectionPath_0()
        ::copy_1( l_treePath )
        ::updateTree_0()
        ::expand_0()
        ::repaint_0()
    RETURN NIL

    
METHOD copy_1(l_treePath) CLASS WorkAreaJTreeJPanel
   LOCAL l_node
        l_node := ::getNode_1( l_treePath )
        IF ( l_node != NIL )
            IF JR_InstanceOf( l_node:getUserObject_0(), "CanvasTreeLabel" )
                MyCanvasEventService_jcls():fire_1( MyCanvasEvent():jinit_MyCanvasEvent_1( MyCanvasEventSource():jinit_MyCanvasEventSource_2( MyCanvasEventService_jcls():f_DUPLICATE, l_node ) ) )
            ELSE
                MyGraphicItemEventService_jcls():fire_1( MyGraphicItemEvent():jinit_MyGraphicItemEvent_1( MyGraphicItemEventSource():jinit_MyGraphicItemEventSource_2( MyGraphicItemEventService_jcls():f_DUPLICATE, l_node ) ) )
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD rotate_2(l_treePath, l_angle) CLASS WorkAreaJTreeJPanel
   LOCAL l_node
        l_node := ::getNode_1( l_treePath )
        IF ( l_node != NIL )
            IF JR_InstanceOf( l_node:getUserObject_0(), "CanvasTreeLabel" )
                MyCanvasEventService_jcls():fire_1( MyCanvasEvent():jinit_MyCanvasEvent_1( MyCanvasEventSource():jinit_MyCanvasEventSource_3( MyCanvasEventService_jcls():f_ROTATE, l_angle, l_node ) ) )
            ELSE
                MyGraphicItemEventService_jcls():fire_1( MyGraphicItemEvent():jinit_MyGraphicItemEvent_1( MyGraphicItemEventSource():jinit_MyGraphicItemEventSource_3( MyGraphicItemEventService_jcls():f_ROTATE, l_angle, l_node ) ) )
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD getRootTreeNode_0() CLASS WorkAreaJTreeJPanel
        RETURN Self:f_rootTreeNode

    
METHOD expand_0() CLASS WorkAreaJTreeJPanel
        Self:f_workAreaJTree:expandRow_1( 0 )
        Self:f_workAreaJTree:expandRow_1( 1 )
    RETURN NIL

    
METHOD expand_1(l_treePath) CLASS WorkAreaJTreeJPanel
        Self:f_workAreaJTree:expandPath_1( l_treePath )
    RETURN NIL

    
METHOD initComponents_0() CLASS WorkAreaJTreeJPanel
        ::f_itemJPopupMenu := JPopupMenu():jinit_JPopupMenu_0()
        Self:f_deleteJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_copyJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_rotateJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_itemJScrollPane1 := JScrollPane():jinit_JScrollPane_0()
        Self:f_workAreaPropertiesJPanel := JPanel():jinit_JPanel_0()
        ::f_itemJPopupMenu:addPopupMenuListener_1( WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b0():jinit_WorkAreaJTreeJPanel_WorkAr_79bb144a5d( Self ) )
        Self:f_deleteJMenuItem:setText_1( e"Delete" )
        Self:f_deleteJMenuItem:addMouseListener_1( WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b1():jinit_WorkAreaJTreeJPanel_WorkAr_79bb144e1e( Self ) )
        Self:f_itemJPopupMenu:add_1( Self:f_deleteJMenuItem )
        Self:f_copyJMenuItem:setText_1( e"Copy" )
        Self:f_copyJMenuItem:addMouseListener_1( WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b2():jinit_WorkAreaJTreeJPanel_WorkAr_79bb1451df( Self ) )
        Self:f_itemJPopupMenu:add_1( Self:f_copyJMenuItem )
        Self:f_rotateJMenuItem:setText_1( e"Rotate 45*" )
        Self:f_rotateJMenuItem:addMouseListener_1( WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b3():jinit_WorkAreaJTreeJPanel_WorkAr_79bb1455a0( Self ) )
        Self:f_itemJPopupMenu:add_1( Self:f_rotateJMenuItem )
        ::setLayout_1( GridLayout():jinit_GridLayout_2( 1, 1 ) )
        Self:f_workAreaPropertiesJPanel:addMouseListener_1( WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b4():jinit_WorkAreaJTreeJPanel_WorkAr_79bb145961( Self ) )
        Self:f_workAreaPropertiesJPanel:setLayout_1( GridLayout():jinit_GridLayout_2( 1, 0 ) )
        Self:f_itemJScrollPane1:setViewportView_1( Self:f_workAreaPropertiesJPanel )
        ::add_1( Self:f_itemJScrollPane1 )
    RETURN NIL

    
METHOD rotateJMenuItemMousePressed_1(l_evt) CLASS WorkAreaJTreeJPanel
   LOCAL l_treePath, jvcN77224, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_treePath := Self:f_workAreaJTree:getSelectionPath_0()
            ::rotate_2( l_treePath, 45 )
            ::updateTree_0()
            ::expand_0()
            ::repaint_0()
        RECOVER USING jvcN77224
            IF ValType( jvcN77224 ) != "C"
                jvcN77224 := JR_Caught( jvcN77224 )
                IF JR_InstanceOf( jvcN77224, "Exception" )
                l_e := jvcN77224
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"rotateJMenuItemMousePressed", l_e )
                ELSE
                    Break( jvcN77224 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD workAreaJTreeMousePressed_1(l_evt) CLASS WorkAreaJTreeJPanel
   LOCAL l_selectedTreePathArray, l_list, l_index, jvforN77726, l_defaultMutableTreeNode, jvforN78130, jvcN77515, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_selectedTreePathArray := Self:f_workAreaJTree:getSelectionPaths_0()
            l_list := ::getNode_1( l_selectedTreePathArray )
            IF ( l_list:size_0() > 0 )
                IF ( JR_Eq( (hb_bitAnd( l_evt:getModifiers_0(), l_evt:f_BUTTON3_MASK )), l_evt:f_BUTTON3_MASK ) )
                    l_index := 0
                    jvforN77726 := .T.
                    DO WHILE IIF( jvforN77726, ( jvforN77726 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_selectedTreePathArray ) ) )
                        l_defaultMutableTreeNode := l_list:get_1( l_index )
                        IF JR_InstanceOf( l_defaultMutableTreeNode:getUserObject_0(), "CanvasTreeLabel" )
                            Self:f_itemJPopupMenu:show_3( Self, l_evt:getX_0(), l_evt:getY_0() )
                        ELSE
                            Self:f_itemJPopupMenu:show_3( Self, l_evt:getX_0(), l_evt:getY_0() )
                        ENDIF
                    ENDDO
                ENDIF
                IF ( JR_Eq( (hb_bitAnd( l_evt:getModifiers_0(), l_evt:f_BUTTON1_MASK )), l_evt:f_BUTTON1_MASK ) )
                    ::deselectAll_0()
                    l_index := 0
                    jvforN78130 := .T.
                    DO WHILE IIF( jvforN78130, ( jvforN78130 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_selectedTreePathArray ) ) )
                        l_defaultMutableTreeNode := l_list:get_1( l_index )
                        IF JR_InstanceOf( l_defaultMutableTreeNode:getUserObject_0(), "CanvasTreeLabel" )
                            MyCanvasEventService_jcls():fire_1( MyCanvasEvent():jinit_MyCanvasEvent_1( MyCanvasEventSource():jinit_MyCanvasEventSource_2( MyCanvasEventService_jcls():f_SELECT, l_defaultMutableTreeNode ) ) )
                        ELSE
                            ::selectGraphicItem_1( l_defaultMutableTreeNode )
                        ENDIF
                    ENDDO
                ENDIF
            ENDIF
        RECOVER USING jvcN77515
            IF ValType( jvcN77515 ) != "C"
                jvcN77515 := JR_Caught( jvcN77515 )
                IF JR_InstanceOf( jvcN77515, "Exception" )
                l_e := jvcN77515
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"workAreaJTreeMousePressed", l_e )
                ELSE
                    Break( jvcN77515 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD jm1(l_evt) CLASS WorkAreaJTreeJPanel
    RETURN NIL

    
METHOD itemJPopupMenuPopupMenuWillBecomeVisible_1(l_evt) CLASS WorkAreaJTreeJPanel
    RETURN NIL

    
METHOD copyJMenuItemMousePressed_1(l_evt) CLASS WorkAreaJTreeJPanel
   LOCAL jvcN78727, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::copy_0()
        RECOVER USING jvcN78727
            IF ValType( jvcN78727 ) != "C"
                jvcN78727 := JR_Caught( jvcN78727 )
                IF JR_InstanceOf( jvcN78727, "Exception" )
                l_e := jvcN78727
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"copyJMenuItemMousePressed", l_e )
                ELSE
                    Break( jvcN78727 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD deleteJMenuItemMousePressed_1(l_evt) CLASS WorkAreaJTreeJPanel
   LOCAL l_selectedTreePathArray, l_index, jvforN78971, l_treePath, jvcN78912, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_selectedTreePathArray := Self:f_workAreaJTree:getSelectionPaths_0()
            l_index := 0
            jvforN78971 := .T.
            DO WHILE IIF( jvforN78971, ( jvforN78971 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_selectedTreePathArray ) ) )
                l_treePath := l_selectedTreePathArray[ l_index + 1 ]
                ::remove_1( l_treePath )
                ::updateTree_0()
                ::expand_0()
                ::repaint_0()
            ENDDO
        RECOVER USING jvcN78912
            IF ValType( jvcN78912 ) != "C"
                jvcN78912 := JR_Caught( jvcN78912 )
                IF JR_InstanceOf( jvcN78912, "Exception" )
                l_e := jvcN78912
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"deleteJMenuItemMousePressed", l_e )
                ELSE
                    Break( jvcN78912 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD workAreaPropertiesJPanelMousePressed_1(l_evt) CLASS WorkAreaJTreeJPanel
    RETURN NIL


METHOD getNode_1(a1) CLASS WorkAreaJTreeJPanel
    IF JR_IsArr(a1)
        RETURN ::getNode_1_TreePathA(a1)
    ENDIF
    IF JR_IsA(a1, "TreePath")
        RETURN ::getNode_1_TreePath(a1)
    ENDIF
    RETURN ::getNode_1_TreePathA(a1)

CREATE CLASS WorkAreaJTreeJPanel_WorkAreaJTre_7b30790631 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_WorkAreaJTreeJPanel_W_72ba294705 METHOD jm1()
   MESSAGE jinit_WorkAreaJTreeJPanel_WorkAr_f39ac1771e METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS WorkAreaJTreeJPanel_WorkAreaJTre_7b30790631_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WorkAreaJTreeJPanel_WorkAreaJTre_7b30790631_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkAreaJTreeJPanel_WorkAreaJTre_7b30790631_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkAreaJTreeJPanel_WorkAreaJTre_7b30790631_jstatics
   RETURN Self

METHOD jm1() CLASS WorkAreaJTreeJPanel_WorkAreaJTre_7b30790631
   WorkAreaJTreeJPanel_WorkAreaJTre_7b30790631_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS WorkAreaJTreeJPanel_WorkAreaJTre_7b30790631
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_WorkAreaJTreeJPanel_W_72ba294705()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS WorkAreaJTreeJPanel_WorkAreaJTre_7b30790631
            ::f_jouter:workAreaJTreeMousePressed_1( l_evt )
        RETURN NIL


CREATE CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b0 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_WorkAreaJTreeJPanel_W_d84039e984 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_WorkAreaJTreeJPanel_WorkAr_79bb144a5d METHOD jm2(l_jouter)
   METHOD popupMenuCanceled_1(l_evt)
   MESSAGE popupMenuWillBecomeInvisible_1 METHOD jm3(l_evt)
   MESSAGE popupMenuWillBecomeVisible_1 METHOD jm4(l_evt)
ENDCLASS

CREATE CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b0_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b0_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b0_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b0_jstatics
   RETURN Self

METHOD jm1() CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b0
   WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b0_jcls()
   RETURN Self

METHOD jifaces() CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b0
   RETURN " PopupMenuListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b0
   ::JObject:jinit_JObject_0()
   ::initFields_WorkAreaJTreeJPanel_W_d84039e984()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD popupMenuCanceled_1(l_evt) CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b0
        RETURN NIL

        
METHOD jm3(l_evt) CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b0
            ::f_jouter:itemJPopupMenuPopupMenuWillBecomeInvisible_1( l_evt )
        RETURN NIL

        
METHOD jm4(l_evt) CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b0
            ::f_jouter:itemJPopupMenuPopupMenuWillBecomeVisible_1( l_evt )
        RETURN NIL


CREATE CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b1 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_WorkAreaJTreeJPanel_W_d84039e985 METHOD jm1()
   MESSAGE jinit_WorkAreaJTreeJPanel_WorkAr_79bb144e1e METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b1_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b1_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b1_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b1_jstatics
   RETURN Self

METHOD jm1() CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b1
   WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b1_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b1
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_WorkAreaJTreeJPanel_W_d84039e985()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b1
            ::f_jouter:deleteJMenuItemMousePressed_1( l_evt )
        RETURN NIL


CREATE CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b2 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_WorkAreaJTreeJPanel_W_d84039e986 METHOD jm1()
   MESSAGE jinit_WorkAreaJTreeJPanel_WorkAr_79bb1451df METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b2_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b2_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b2_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b2_jstatics
   RETURN Self

METHOD jm1() CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b2
   WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b2_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b2
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_WorkAreaJTreeJPanel_W_d84039e986()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b2
            ::f_jouter:copyJMenuItemMousePressed_1( l_evt )
        RETURN NIL


CREATE CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b3 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_WorkAreaJTreeJPanel_W_d84039e987 METHOD jm1()
   MESSAGE jinit_WorkAreaJTreeJPanel_WorkAr_79bb1455a0 METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b3_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b3_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b3_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b3_jstatics
   RETURN Self

METHOD jm1() CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b3
   WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b3_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b3
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_WorkAreaJTreeJPanel_W_d84039e987()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b3
            ::f_jouter:rotateJMenuItemMousePressed_1( l_evt )
        RETURN NIL


CREATE CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b4 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_WorkAreaJTreeJPanel_W_d84039e988 METHOD jm1()
   MESSAGE jinit_WorkAreaJTreeJPanel_WorkAr_79bb145961 METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b4_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b4_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b4_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b4_jstatics
   RETURN Self

METHOD jm1() CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b4
   WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b4_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b4
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_WorkAreaJTreeJPanel_W_d84039e988()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS WorkAreaJTreeJPanel_WorkAreaJTre_197cfe32b4
            ::f_jouter:workAreaPropertiesJPanelMousePressed_1( l_evt )
        RETURN NIL



