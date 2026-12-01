// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition
#include "hbclass.ch"

CREATE CLASS AlwaysActionScriptCondition INHERIT BasicProfileActionScriptCondition
   VAR f_logUtil
   VAR f_alwaysActionScriptConditionJPanel
   VAR f_isOn INIT .F.
   MESSAGE initFields_AlwaysActionScriptCondition METHOD jm1()
   METHOD jifaces()
   METHOD jinit_AlwaysActionScriptCondition_1(l_node)
   METHOD jinit_AlwaysActionScriptCondition_0()
   METHOD init_0()
   METHOD isIsOn_0()
   METHOD setIsOn_1(l_isOn)
   METHOD showDialog_0()
   METHOD toHashMap_0()
   METHOD toXmlNode_1(l_document)
   METHOD shouldProcess_1(l_frame)
   METHOD log_0()
ENDCLASS

CREATE CLASS AlwaysActionScriptCondition_jstatics
   VAR f_NAME INIT e"Always On/Off"
   METHOD jclinit()
ENDCLASS

FUNCTION AlwaysActionScriptCondition_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AlwaysActionScriptCondition_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AlwaysActionScriptCondition_jstatics
   RETURN Self

METHOD jm1() CLASS AlwaysActionScriptCondition
   AlwaysActionScriptCondition_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS AlwaysActionScriptCondition
   RETURN " AlwaysActionScriptConditionInterface " + ::BasicProfileActionScriptCondition:jifaces()

    
METHOD jinit_AlwaysActionScriptCondition_1(l_node) CLASS AlwaysActionScriptCondition
   LOCAL l_actionNode, l_nodeList, l_index, jvforN70232, l_childNode, l_booleanString
        ::BasicProfileActionScriptCondition:jinit_BasicProfileActionScriptCondition_2( AlwaysActionScriptCondition_jcls():f_NAME, l_node )
        ::initFields_AlwaysActionScriptCondition()
        l_actionNode := DomSearchHelper_jcls():getNode_2( AlwaysActionScriptConditionData_jcls():f_NAME, l_node:getChildNodes_0() )
        IF ( l_actionNode != NIL )
            l_nodeList := l_actionNode:getChildNodes_0()
            l_index := 0
            jvforN70232 := .T.
            DO WHILE IIF( jvforN70232, ( jvforN70232 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nodeList:getLength_0() ) )
                l_childNode := l_nodeList:item_1( l_index )
                IF ( l_childNode:getNodeName_0():compareTo_1( AlwaysActionScriptConditionData_jcls():f_IS_ON ) == 0 )
                    l_booleanString := DomNodeHelper_jcls():getTextNodeValue_1( l_childNode )
                    ::setIsOn_1( l_booleanString:booleanValue_0() )
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( e"Action Script Condition Unknown Node" ) ) )
                ENDIF
            ENDDO
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Action Script Condition Node Null" ) ) )
        ENDIF
        ::init_0()
   RETURN Self

    
METHOD jinit_AlwaysActionScriptCondition_0() CLASS AlwaysActionScriptCondition
        ::BasicProfileActionScriptCondition:jinit_BasicProfileActionScriptCondition_1( AlwaysActionScriptCondition_jcls():f_NAME )
        ::initFields_AlwaysActionScriptCondition()
        ::init_0()
   RETURN Self

    
METHOD init_0() CLASS AlwaysActionScriptCondition
        Self:f_alwaysActionScriptConditionJPanel := AlwaysActionScriptConditionJPanel():jinit_AlwaysActionScriptConditionJPanel_1( Self )
    RETURN NIL

    
METHOD isIsOn_0() CLASS AlwaysActionScriptCondition
        RETURN Self:f_isOn

    
METHOD setIsOn_1(l_isOn) CLASS AlwaysActionScriptCondition
        Self:f_isOn := l_isOn
    RETURN NIL

    
METHOD showDialog_0() CLASS AlwaysActionScriptCondition
        Self:f_alwaysActionScriptConditionJPanel:getAlwaysActionJDialog_0():setVisible_1( .T. )
    RETURN NIL

    
METHOD toHashMap_0() CLASS AlwaysActionScriptCondition
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( AlwaysActionScriptConditionData_jcls():f_IS_ON, Boolean_jcls():toString_1( ::isIsOn_0() ) )
        Self:f_logUtil:putF_3( ( e"HashMap: " + l_hashMap:toString_0() ), Self, e"toHashMap()" )
        RETURN l_hashMap

    
METHOD toXmlNode_1(l_document) CLASS AlwaysActionScriptCondition
   LOCAL l_node
        l_node := ::BasicProfileActionScriptCondition:toXmlNode_1( l_document )
        l_node:appendChild_1( ModDomHelper_jcls():createNodeWithValueNodes_3( l_document, AlwaysActionScriptConditionData_jcls():f_NAME, ::toHashMap_0() ) )
        RETURN l_node

    
METHOD shouldProcess_1(l_frame) CLASS AlwaysActionScriptCondition
        IF ::isIsOn_0()
            RETURN ::BasicProfileActionScriptCondition:shouldProcess_1( l_frame )
        ENDIF
        RETURN .F.

    
METHOD log_0() CLASS AlwaysActionScriptCondition
        Self:f_logUtil:putF_3( ( e"Is On: " + JR_BoolString( ::isIsOn_0() ) ), Self, e"log" )
    RETURN NIL



