// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition.processors.input
#include "hbclass.ch"

CREATE CLASS MouseActionScriptInput INHERIT BasicProfileActionScriptInput
   VAR f_logUtil
   VAR f_point
   VAR f_buttons INIT 0
   VAR f_mouseActionScriptInputJPanel
   METHOD initFields_MouseActionScriptInput()
   METHOD jifaces()
   METHOD jinit_MouseActionScriptInput_1(l_node)
   METHOD jinit_MouseActionScriptInput_0()
   METHOD setPoint_1(l_point)
   METHOD getPoint_0()
   METHOD getButtonClicks_0()
   METHOD setButtonClicks_1(l_buttons)
   METHOD showDialog_0()
   METHOD toHashMap_0()
   METHOD toXmlNode_1(l_document)
   METHOD process_1(l_frame)
   METHOD log_0()
ENDCLASS

CREATE CLASS MouseActionScriptInput_jstatics
   VAR f_NAME INIT e"Mouse"
   METHOD jclinit()
ENDCLASS

FUNCTION MouseActionScriptInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MouseActionScriptInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MouseActionScriptInput_jstatics
   RETURN Self

METHOD initFields_MouseActionScriptInput() CLASS MouseActionScriptInput
   MouseActionScriptInput_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS MouseActionScriptInput
   RETURN " MouseActionScriptInputInterface " + ::BasicProfileActionScriptInput:jifaces()

    
METHOD jinit_MouseActionScriptInput_1(l_node) CLASS MouseActionScriptInput
   LOCAL l_actionNode, l_nodeList, l_index, jvforN70927, l_childNode, l_buttons, l_mouseXNode, l_mouseXString, l_mouseXInteger, l_mouseYNode, l_mouseYString, l_mouseYInteger, l_newPoint
        ::BasicProfileActionScriptInput:jinit_BasicProfileActionScriptInput_2( MouseActionScriptInput_jcls():f_NAME, l_node )
        ::initFields_MouseActionScriptInput()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        Self:f_point := Point():jinit_Point_0()
        l_actionNode := DomSearchHelper_jcls():getNode_2( MouseActionScriptInputData_jcls():f_NAME, l_node:getChildNodes_0() )
        IF ( l_actionNode != NIL )
            l_nodeList := l_actionNode:getChildNodes_0()
            l_index := 0
            jvforN70927 := .T.
            DO WHILE IIF( jvforN70927, ( jvforN70927 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nodeList:getLength_0() ) )
                l_childNode := l_nodeList:item_1( l_index )
                IF ( l_childNode:getNodeName_0():compareTo_1( MouseActionScriptInputData_jcls():f_BUTTONS ) == 0 )
                    l_buttons := DomNodeHelper_jcls():getTextNodeValue_1( l_childNode )
                    ::setButtonClicks_1( Integer_jcls():valueOf_1( l_buttons ):intValue_0() )
                ELSEIF ( l_childNode:getNodeName_0():compareTo_1( MouseActionScriptInputData_jcls():f_MOVE ) == 0 )
                    l_mouseXNode := DomSearchHelper_jcls():getNode_2( MouseActionScriptInputData_jcls():f_MOVE_X, l_childNode:getChildNodes_0() )
                    l_mouseXString := DomNodeHelper_jcls():getTextNodeValue_1( l_mouseXNode )
                    l_mouseXInteger := Integer_jcls():valueOf_1( l_mouseXString )
                    l_mouseYNode := DomSearchHelper_jcls():getNode_2( MouseActionScriptInputData_jcls():f_MOVE_Y, l_childNode:getChildNodes_0() )
                    l_mouseYString := DomNodeHelper_jcls():getTextNodeValue_1( l_mouseYNode )
                    l_mouseYInteger := Integer_jcls():valueOf_1( l_mouseYString )
                    l_newPoint := Point():jinit_Point_2( l_mouseXInteger:intValue_0(), l_mouseYInteger:intValue_0() )
                    ::setPoint_1( l_newPoint )
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( e"Action Script Input Unknown Node" ) ) )
                ENDIF
            ENDDO
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Action Script Input Node Null" ) ) )
        ENDIF
        ::setAllowsChildren_1( .F. )
        Self:f_mouseActionScriptInputJPanel := MouseActionScriptInputJPanel():jinit_MouseActionScriptInputJPanel_1( Self )
   RETURN Self

    
METHOD jinit_MouseActionScriptInput_0() CLASS MouseActionScriptInput
        ::BasicProfileActionScriptInput:jinit_BasicProfileActionScriptInput_1( MouseActionScriptInput_jcls():f_NAME )
        ::initFields_MouseActionScriptInput()
        Self:f_point := Point():jinit_Point_0()
        ::setAllowsChildren_1( .F. )
        Self:f_mouseActionScriptInputJPanel := MouseActionScriptInputJPanel():jinit_MouseActionScriptInputJPanel_1( Self )
   RETURN Self

    
METHOD setPoint_1(l_point) CLASS MouseActionScriptInput
        Self:f_point := l_point
    RETURN NIL

    
METHOD getPoint_0() CLASS MouseActionScriptInput
        RETURN Self:f_point

    
METHOD getButtonClicks_0() CLASS MouseActionScriptInput
        RETURN Self:f_buttons

    
METHOD setButtonClicks_1(l_buttons) CLASS MouseActionScriptInput
        Self:f_buttons := l_buttons
    RETURN NIL

    
METHOD showDialog_0() CLASS MouseActionScriptInput
        Self:f_mouseActionScriptInputJPanel:getMouseActionJDialog_0():setVisible_1( .T. )
    RETURN NIL

    
METHOD toHashMap_0() CLASS MouseActionScriptInput
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( MouseActionScriptInputData_jcls():f_BUTTONS, Integer_jcls():toString_1( ::getButtonClicks_0() ) )
        Self:f_logUtil:putF_3( ( e"HashMap: " + l_hashMap:toString_0() ), Self, e"toHashMap()" )
        RETURN l_hashMap

    
METHOD toXmlNode_1(l_document) CLASS MouseActionScriptInput
   LOCAL l_node, l_mouseNode, l_hashMap
        l_node := ::BasicProfileActionScriptInput:toXmlNode_1( l_document )
        l_mouseNode := ModDomHelper_jcls():createNodeWithValueNodes_3( l_document, MouseActionScriptInputData_jcls():f_NAME, ::toHashMap_0() )
        l_node:appendChild_1( l_mouseNode )
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( MouseActionScriptInputData_jcls():f_MOVE_X, Integer_jcls():toString_1( ::getPoint_0():f_x ) )
        l_hashMap:put_2( MouseActionScriptInputData_jcls():f_MOVE_Y, Integer_jcls():toString_1( ::getPoint_0():f_y ) )
        l_mouseNode:appendChild_1( ModDomHelper_jcls():createNodeWithValueNodes_3( l_document, MouseActionScriptInputData_jcls():f_MOVE, l_hashMap ) )
        RETURN l_node

    
METHOD process_1(l_frame) CLASS MouseActionScriptInput
        MouseInputAutomationProcessor_jcls():process_1( Self )
    RETURN NIL

    
METHOD log_0() CLASS MouseActionScriptInput
   LOCAL l_buttonStringBuffer, l_booleanFactory
        l_buttonStringBuffer := StringMaker():jinit_StringMaker_0()
        l_buttonStringBuffer:append_1( e"1: " )
        l_booleanFactory := BooleanFactory_jcls():getInstance_0()
        IF ( ! JR_Eq( (hb_bitAnd( ::getButtonClicks_0(), InputEvent_jcls():f_BUTTON1_MASK )), 0 ) )
            l_buttonStringBuffer:append_1( l_booleanFactory:f_TRUE_STRING )
        ELSE
            l_buttonStringBuffer:append_1( l_booleanFactory:f_FALSE_STRING )
        ENDIF
        l_buttonStringBuffer:append_1( e" 2: " )
        IF ( ! JR_Eq( (hb_bitAnd( ::getButtonClicks_0(), InputEvent_jcls():f_BUTTON2_MASK )), 0 ) )
            l_buttonStringBuffer:append_1( l_booleanFactory:f_TRUE_STRING )
        ELSE
            l_buttonStringBuffer:append_1( l_booleanFactory:f_FALSE_STRING )
        ENDIF
        l_buttonStringBuffer:append_1( e" 3: " )
        IF ( ! JR_Eq( (hb_bitAnd( ::getButtonClicks_0(), InputEvent_jcls():f_BUTTON3_MASK )), 0 ) )
            l_buttonStringBuffer:append_1( l_booleanFactory:f_TRUE_STRING )
        ELSE
            l_buttonStringBuffer:append_1( l_booleanFactory:f_FALSE_STRING )
        ENDIF
        Self:f_logUtil:putF_3( ( ( ( ( ( e"Input Type: " + ::getInputRobotInterface_0():getName_0() ) + e" Point: " ) + JR_Str( ::getPoint_0() ) ) + e" Buttons Clicked: " ) + l_buttonStringBuffer:toString_0() ), Self, e"log" )
    RETURN NIL



