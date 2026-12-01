// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition
#include "hbclass.ch"

CREATE CLASS BasicProfileActionScriptCondition INHERIT ProfileActionScriptItem
   VAR f_logUtil
   VAR f_profileActionProcessorInterfaceVector
   VAR f_profileActionConditionInterfaceVector
   MESSAGE initFields_BasicProfileActionScriptCondition METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_BasicProfileActionScriptCondition_2 METHOD jm2(l_label, l_node)
   METHOD addProcessorNodes_1(l_node)
   MESSAGE jinit_BasicProfileActionScriptCondition_1 METHOD jm3(l_label)
   METHOD init_0()
   METHOD getConditionJPopupMenu_0()
   METHOD getInputJPopupMenu_0()
   METHOD getOutputJPopupMenu_0()
   METHOD addProcessor_1(l_profileActionProcessorInterface)
   METHOD removeProcessor_1(l_profileActionProcessorInterface)
   METHOD removeCondition_1(l_profileActionScriptNodeInterface)
   METHOD addCondition_1(l_profileActionScriptNodeInterface)
   METHOD toXmlNode_1(l_document)
   MESSAGE getProfileActionConditionInterfaceVector_0 METHOD jm4()
   MESSAGE setProfileActionConditionInterfaceVector_1 METHOD jm5(l_profileActionConditionInterfaceVector)
   METHOD actionPerformed_1(l_actionEvent)
   MESSAGE getProfileActionProcessorInterfaceVector_0 METHOD jm6()
   MESSAGE setProfileActionProcessorInterfaceVector_1 METHOD jm7(l_profileActionProcessorInterfaceVector)
   METHOD updateTree_0()
   METHOD shouldProcess_1(l_frame)
   METHOD process_1(l_frame)
ENDCLASS

CREATE CLASS BasicProfileActionScriptCondition_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicProfileActionScriptCondition_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicProfileActionScriptCondition_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicProfileActionScriptCondition_jstatics
   RETURN Self

METHOD jm1() CLASS BasicProfileActionScriptCondition
   BasicProfileActionScriptCondition_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS BasicProfileActionScriptCondition
   RETURN " ProfileActionScriptConditionInterface " + ::ProfileActionScriptItem:jifaces()

    
METHOD jm2(l_label, l_node) CLASS BasicProfileActionScriptCondition
   LOCAL l_nodeList, l_index, jvforN72309, l_actionItemNode
        ::ProfileActionScriptItem:jinit_ProfileActionScriptItem_2( l_label, l_node )
        ::initFields_BasicProfileActionScriptCondition()
        ::init_0()
        l_nodeList := l_node:getChildNodes_0()
        l_index := 0
        jvforN72309 := .T.
        DO WHILE IIF( jvforN72309, ( jvforN72309 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nodeList:getLength_0() ) )
            l_actionItemNode := l_nodeList:item_1( l_index )
            IF ( JR_Eq( l_actionItemNode:getNodeType_0(), Node_jcls():f_ELEMENT_NODE ) )
                IF ( l_actionItemNode:getNodeName_0():compareTo_1( GenericProfileActionScriptConditionData_jcls():f_NAME ) == 0 )
                    ::addCondition_1( ProfileActionScriptConditionFactory_jcls():getInstance_1( l_actionItemNode ) )
                ELSEIF ( l_actionItemNode:getNodeName_0():compareTo_1( GenericProfileActionScriptInputData_jcls():f_NAME ) == 0 )
                    ::addProcessor_1( ProfileActionScriptInputFactory_jcls():getInstance_1( l_actionItemNode ) )
                ELSEIF ( l_actionItemNode:getNodeName_0():compareTo_1( GenericProfileActionScriptOutputData_jcls():f_NAME ) == 0 )
                    ::addProcessor_1( ProfileActionScriptOutputFactory_jcls():getInstance_1( l_actionItemNode ) )
                ENDIF
            ENDIF
        ENDDO
   RETURN Self

    
METHOD addProcessorNodes_1(l_node) CLASS BasicProfileActionScriptCondition
   LOCAL l_nodeList, l_index, jvforN72935, l_processorActionItemNode
        l_nodeList := l_node:getChildNodes_0()
        l_index := 0
        jvforN72935 := .T.
        DO WHILE IIF( jvforN72935, ( jvforN72935 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nodeList:getLength_0() ) )
            l_processorActionItemNode := l_nodeList:item_1( l_index )
            IF ( l_processorActionItemNode:getNodeName_0():compareTo_1( GenericProfileActionScriptInputData_jcls():f_NAME ) == 0 )
                ::addProcessor_1( ProfileActionScriptInputFactory_jcls():getInstance_1( l_processorActionItemNode ) )
            ELSEIF ( l_processorActionItemNode:getNodeName_0():compareTo_1( GenericProfileActionScriptOutputData_jcls():f_NAME ) == 0 )
                ::addProcessor_1( ProfileActionScriptOutputFactory_jcls():getInstance_1( l_processorActionItemNode ) )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD jm3(l_label) CLASS BasicProfileActionScriptCondition
        ::ProfileActionScriptItem:jinit_ProfileActionScriptItem_1( l_label )
        ::initFields_BasicProfileActionScriptCondition()
        ::init_0()
   RETURN Self

    
METHOD init_0() CLASS BasicProfileActionScriptCondition
        ::setProfileActionProcessorInterfaceVector_1( BasicArrayListD():jinit_BasicArrayListD_0() )
        ::setProfileActionConditionInterfaceVector_1( BasicArrayListD():jinit_BasicArrayListD_0() )
        ::getJPopupMenu_0():add_1( ::getConditionJPopupMenu_0() )
        ::getJPopupMenu_0():add_1( ::getInputJPopupMenu_0() )
        ::getJPopupMenu_0():add_1( ::getOutputJPopupMenu_0() )
    RETURN NIL

    
METHOD getConditionJPopupMenu_0() CLASS BasicProfileActionScriptCondition
   LOCAL l_jMenu, l_jMenuItemColorAt, l_jMenuItemAlways, l_jMenuItemTimeInterval
        l_jMenu := JMenu():jinit_JMenu_1( ProfileActionScriptItem_jcls():f_NEW_CONDITION )
        l_jMenuItemColorAt := JMenuItem():jinit_JMenuItem_1( ProfileActionScriptItem_jcls():f_NEW_COLOR_AT )
        l_jMenuItemAlways := JMenuItem():jinit_JMenuItem_1( ProfileActionScriptItem_jcls():f_NEW_ALWAYS )
        l_jMenuItemTimeInterval := JMenuItem():jinit_JMenuItem_1( ProfileActionScriptItem_jcls():f_NEW_TIME_INTERVAL )
        l_jMenuItemColorAt:addActionListener_1( Self )
        l_jMenuItemAlways:addActionListener_1( Self )
        l_jMenuItemTimeInterval:addActionListener_1( Self )
        l_jMenu:add_1( l_jMenuItemColorAt )
        l_jMenu:add_1( l_jMenuItemAlways )
        l_jMenu:add_1( l_jMenuItemTimeInterval )
        RETURN l_jMenu

    
METHOD getInputJPopupMenu_0() CLASS BasicProfileActionScriptCondition
   LOCAL l_jMenu, l_jMenuItemKey, l_jMenuItemMouse, l_jMenuItemJoystick
        l_jMenu := JMenu():jinit_JMenu_1( ProfileActionScriptItem_jcls():f_NEW_INPUT )
        l_jMenuItemKey := JMenuItem():jinit_JMenuItem_1( ProfileActionScriptItem_jcls():f_NEW_KEY_INPUT )
        l_jMenuItemMouse := JMenuItem():jinit_JMenuItem_1( ProfileActionScriptItem_jcls():f_NEW_MOUSE_INPUT )
        l_jMenuItemJoystick := JMenuItem():jinit_JMenuItem_1( ProfileActionScriptItem_jcls():f_NEW_JOYSTICK_INPUT )
        l_jMenuItemKey:addActionListener_1( Self )
        l_jMenuItemMouse:addActionListener_1( Self )
        l_jMenuItemJoystick:addActionListener_1( Self )
        l_jMenu:add_1( l_jMenuItemKey )
        l_jMenu:add_1( l_jMenuItemMouse )
        l_jMenu:add_1( l_jMenuItemJoystick )
        RETURN l_jMenu

    
METHOD getOutputJPopupMenu_0() CLASS BasicProfileActionScriptCondition
   LOCAL l_jMenu, l_jMenuItemImage
        l_jMenu := JMenu():jinit_JMenu_1( ProfileActionScriptItem_jcls():f_NEW_OUTPUT )
        l_jMenuItemImage := JMenuItem():jinit_JMenuItem_1( ProfileActionScriptItem_jcls():f_NEW_IMAGE_OUTPUT )
        l_jMenuItemImage:addActionListener_1( Self )
        l_jMenu:add_1( l_jMenuItemImage )
        RETURN l_jMenu

    
METHOD addProcessor_1(l_profileActionProcessorInterface) CLASS BasicProfileActionScriptCondition
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"addInput" )
        ::getProfileActionProcessorInterfaceVector_0():add_1( l_profileActionProcessorInterface )
        ::add_1( l_profileActionProcessorInterface )
    RETURN NIL

    
METHOD removeProcessor_1(l_profileActionProcessorInterface) CLASS BasicProfileActionScriptCondition
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"removeInput" )
        ::getProfileActionProcessorInterfaceVector_0():remove_1( l_profileActionProcessorInterface )
        ::remove_1( l_profileActionProcessorInterface )
    RETURN NIL

    
METHOD removeCondition_1(l_profileActionScriptNodeInterface) CLASS BasicProfileActionScriptCondition
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"removeCondition" )
        ::getProfileActionConditionInterfaceVector_0():remove_1( l_profileActionScriptNodeInterface )
        ::remove_1( l_profileActionScriptNodeInterface )
    RETURN NIL

    
METHOD addCondition_1(l_profileActionScriptNodeInterface) CLASS BasicProfileActionScriptCondition
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"addCondition" )
        ::getProfileActionConditionInterfaceVector_0():add_1( l_profileActionScriptNodeInterface )
        ::add_1( l_profileActionScriptNodeInterface )
    RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS BasicProfileActionScriptCondition
   LOCAL l_node, l_profileActionConditionInterfaceVector, l_size, l_index, jvforN75432, l_profileActionConditionInterface, l_profileActionProcessorInterfaceVector, l_size2, jvforN75713, l_profileActionProcessorInterface
        l_node := l_document:createElement_1( GenericProfileActionScriptConditionData_jcls():f_NAME )
        l_profileActionConditionInterfaceVector := ::getProfileActionConditionInterfaceVector_0()
        l_size := l_profileActionConditionInterfaceVector:size_0()
        l_index := 0
        jvforN75432 := .T.
        DO WHILE IIF( jvforN75432, ( jvforN75432 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_profileActionConditionInterface := l_profileActionConditionInterfaceVector:get_1( l_index )
            l_node:appendChild_1( l_profileActionConditionInterface:toXmlNode_1( l_document ) )
        ENDDO
        l_profileActionProcessorInterfaceVector := ::getProfileActionProcessorInterfaceVector_0()
        l_size2 := l_profileActionProcessorInterfaceVector:size_0()
        l_index := 0
        jvforN75713 := .T.
        DO WHILE IIF( jvforN75713, ( jvforN75713 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size2 ) )
            l_profileActionProcessorInterface := l_profileActionProcessorInterfaceVector:get_1( l_index )
            l_node:appendChild_1( l_profileActionProcessorInterface:toXmlNode_1( l_document ) )
        ENDDO
        RETURN l_node

    
METHOD jm4() CLASS BasicProfileActionScriptCondition
        RETURN Self:f_profileActionConditionInterfaceVector

    
METHOD jm5(l_profileActionConditionInterfaceVector) CLASS BasicProfileActionScriptCondition
        Self:f_profileActionConditionInterfaceVector := l_profileActionConditionInterfaceVector
    RETURN NIL

    
METHOD actionPerformed_1(l_actionEvent) CLASS BasicProfileActionScriptCondition
   LOCAL l_profileActionScriptNodeInterface, jvcN76097, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::ProfileActionScriptItem:actionPerformed_1( l_actionEvent )
            IF ( l_actionEvent:getActionCommand_0():compareTo_1( ProfileActionScriptItem_jcls():f_DELETE ) == 0 )
                IF JR_InstanceOf( ::getParent_0(), "ProfileActionScriptNodeInterface" )
                    l_profileActionScriptNodeInterface := ::getParent_0()
                    l_profileActionScriptNodeInterface:removeCondition_1( Self )
                    JTreeInterfaceFactory_jcls():getInstance_0():getJTreeInterface_0():updateJTree_0()
                ENDIF
            ELSEIF ( l_actionEvent:getActionCommand_0():compareTo_1( ProfileActionScriptItem_jcls():f_NEW_COLOR_AT ) == 0 )
                ::addCondition_1( ColorAtActionScriptCondition():jinit_ColorAtActionScriptCondition_0() )
                ::updateTree_0()
            ELSEIF ( l_actionEvent:getActionCommand_0():compareTo_1( ProfileActionScriptItem_jcls():f_NEW_ALWAYS ) == 0 )
                ::addCondition_1( AlwaysActionScriptCondition():jinit_AlwaysActionScriptCondition_0() )
                ::updateTree_0()
            ELSEIF ( l_actionEvent:getActionCommand_0():compareTo_1( ProfileActionScriptItem_jcls():f_NEW_TIME_INTERVAL ) == 0 )
                ::addCondition_1( TimeIntervalActionScriptCondition():jinit_TimeIntervalActionScriptCondition_0() )
                ::updateTree_0()
            ELSEIF ( l_actionEvent:getActionCommand_0():compareTo_1( ProfileActionScriptItem_jcls():f_NEW_KEY_INPUT ) == 0 )
                ::addProcessor_1( KeyboardActionScriptInput():jinit_KeyboardActionScriptInput_0() )
                ::updateTree_0()
            ELSEIF ( l_actionEvent:getActionCommand_0():compareTo_1( ProfileActionScriptItem_jcls():f_NEW_MOUSE_INPUT ) == 0 )
                ::addProcessor_1( MouseActionScriptInput():jinit_MouseActionScriptInput_0() )
                ::updateTree_0()
            ELSEIF ( l_actionEvent:getActionCommand_0():compareTo_1( ProfileActionScriptItem_jcls():f_NEW_IMAGE_OUTPUT ) == 0 )
                ::addProcessor_1( ImageActionScriptOutput():jinit_ImageActionScriptOutput_0() )
                ::updateTree_0()
            ENDIF
        RECOVER USING jvcN76097
            IF ValType( jvcN76097 ) != "C"
                jvcN76097 := JR_Caught( jvcN76097 )
                IF JR_InstanceOf( jvcN76097, "Exception" )
                l_e := jvcN76097
            Self:f_logUtil:put_4( e"Error", Self, e"actionPerformed", l_e )
                ELSE
                    Break( jvcN76097 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD jm6() CLASS BasicProfileActionScriptCondition
        RETURN Self:f_profileActionProcessorInterfaceVector

    
METHOD jm7(l_profileActionProcessorInterfaceVector) CLASS BasicProfileActionScriptCondition
        Self:f_profileActionProcessorInterfaceVector := l_profileActionProcessorInterfaceVector
    RETURN NIL

    
METHOD updateTree_0() CLASS BasicProfileActionScriptCondition
   LOCAL l_treePath
        JTreeInterfaceFactory_jcls():getInstance_0():getJTreeInterface_0():updateJTree_0()
        l_treePath := TreePath():jinit_TreePath_1( Self )
        JTreeInterfaceFactory_jcls():getInstance_0():getJTreeInterface_0():getActionScriptJTree_0():expandPath_1( l_treePath )
    RETURN NIL

    
METHOD shouldProcess_1(l_frame) CLASS BasicProfileActionScriptCondition
   LOCAL l_profileActionConditionInterfaceVector, l_size, l_index, jvforN77430, l_profileActionScriptConditionInterface
        l_profileActionConditionInterfaceVector := ::getProfileActionConditionInterfaceVector_0()
        l_size := l_profileActionConditionInterfaceVector:size_0()
        l_index := 0
        jvforN77430 := .T.
        DO WHILE IIF( jvforN77430, ( jvforN77430 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_profileActionScriptConditionInterface := l_profileActionConditionInterfaceVector:get_1( l_index )
            IF ( ! l_profileActionScriptConditionInterface:shouldProcess_1( l_frame ) )
                RETURN .F.
            ENDIF
        ENDDO
        RETURN .T.

    
METHOD process_1(l_frame) CLASS BasicProfileActionScriptCondition
   LOCAL l_profileActionProcessorInterfaceVector, l_size, l_index, jvforN77906, l_profileActionScriptProcessorInterface
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Start - Processing " ):appendint_1( ::getProfileActionProcessorInterfaceVector_0():size_0() ):append_1( e" inputs" ):toString_0(), Self, Self:f_commonStrings:f_PROCESS )
        l_profileActionProcessorInterfaceVector := ::getProfileActionProcessorInterfaceVector_0()
        l_size := l_profileActionProcessorInterfaceVector:size_0()
        l_index := 0
        jvforN77906 := .T.
        DO WHILE IIF( jvforN77906, ( jvforN77906 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_profileActionScriptProcessorInterface := l_profileActionProcessorInterfaceVector:get_1( l_index )
            l_profileActionScriptProcessorInterface:process_1( l_frame )
        ENDDO
    RETURN NIL



