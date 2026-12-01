// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
#include "hbclass.ch"

CREATE CLASS GenericProfileActionScript INHERIT DefaultMutableTreeNode
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_genericProfileActionJPanel
   VAR f_profileActionConditionInterfaceVector
   MESSAGE initFields_GenericProfileActionScript METHOD jm1()
   METHOD jifaces()
   METHOD jinit_GenericProfileActionScript_2(l_genericProfileActionJPanel, l_node)
   METHOD jinit_GenericProfileActionScript_1(l_genericProfileActionJPanel)
   METHOD addCondition_1(l_profileActionScriptNodeInterface)
   METHOD removeCondition_1(l_profileActionScriptNodeInterface)
   METHOD toHashMap_0()
   MESSAGE getProfileActionConditionInterfaceVector_0 METHOD jm2()
   MESSAGE setProfileActionConditionInterfaceVector_1 METHOD jm3(l_profileActionConditionInterfaceVector)
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS GenericProfileActionScript_jstatics
   VAR f_NAME INIT e"Root"
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfileActionScript_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfileActionScript_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfileActionScript_jstatics
   RETURN Self

METHOD jm1() CLASS GenericProfileActionScript
   GenericProfileActionScript_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS GenericProfileActionScript
   RETURN " ProfileActionScriptNodeInterface " + ::DefaultMutableTreeNode:jifaces()

    
METHOD jinit_GenericProfileActionScript_2(l_genericProfileActionJPanel, l_node) CLASS GenericProfileActionScript
   LOCAL l_actionScriptNode, l_nodeList, l_index, jvforN70425, l_actionConditionNode
        ::DefaultMutableTreeNode:jinit_DefaultMutableTreeNode_1( GenericProfileActionScript_jcls():f_NAME )
        ::initFields_GenericProfileActionScript()
        Self:f_genericProfileActionJPanel := l_genericProfileActionJPanel
        ::setProfileActionConditionInterfaceVector_1( BasicArrayListD():jinit_BasicArrayListD_0() )
        l_actionScriptNode := DomSearchHelper_jcls():getNode_2( GenericProfileActionData_jcls():f_SCRIPT, l_node:getChildNodes_0() )
        IF ( l_actionScriptNode != NIL )
            l_nodeList := l_actionScriptNode:getChildNodes_0()
            l_index := 0
            jvforN70425 := .T.
            DO WHILE IIF( jvforN70425, ( jvforN70425 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nodeList:getLength_0() ) )
                l_actionConditionNode := l_nodeList:item_1( l_index )
                IF ( JR_Eq( l_actionConditionNode:getNodeType_0(), Node_jcls():f_ELEMENT_NODE ) )
                    ::addCondition_1( ProfileActionScriptConditionFactory_jcls():getInstance_1( l_actionConditionNode ) )
                ENDIF
            ENDDO
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Profile Action Script Node Null" ) ) )
        ENDIF
   RETURN Self

    
METHOD jinit_GenericProfileActionScript_1(l_genericProfileActionJPanel) CLASS GenericProfileActionScript
   ::DefaultMutableTreeNode:jinit_DefaultMutableTreeNode_0()
   ::initFields_GenericProfileActionScript()
        Self:f_genericProfileActionJPanel := l_genericProfileActionJPanel
        ::setProfileActionConditionInterfaceVector_1( BasicArrayListD():jinit_BasicArrayListD_0() )
   RETURN Self

    
METHOD addCondition_1(l_profileActionScriptNodeInterface) CLASS GenericProfileActionScript
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"addCondition" )
        ::getProfileActionConditionInterfaceVector_0():add_1( l_profileActionScriptNodeInterface )
        ::add_1( l_profileActionScriptNodeInterface )
    RETURN NIL

    
METHOD removeCondition_1(l_profileActionScriptNodeInterface) CLASS GenericProfileActionScript
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"removeCondition" )
        ::getProfileActionConditionInterfaceVector_0():remove_1( l_profileActionScriptNodeInterface )
        ::remove_1( l_profileActionScriptNodeInterface )
    RETURN NIL

    
METHOD toHashMap_0() CLASS GenericProfileActionScript
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        Self:f_logUtil:putF_3( ( e"HashMap: " + l_hashMap:toString_0() ), Self, e"toHashMap()" )
        RETURN l_hashMap

    
METHOD jm2() CLASS GenericProfileActionScript
        RETURN Self:f_profileActionConditionInterfaceVector

    
METHOD jm3(l_profileActionConditionInterfaceVector) CLASS GenericProfileActionScript
        Self:f_profileActionConditionInterfaceVector := l_profileActionConditionInterfaceVector
    RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS GenericProfileActionScript
   LOCAL l_node, l_vector, l_size, l_index, jvforN71581, l_profileActionConditionInterface
        l_node := l_document:createElement_1( GenericProfileActionData_jcls():f_SCRIPT )
        l_vector := ::getProfileActionConditionInterfaceVector_0()
        l_size := l_vector:size_0()
        l_index := 0
        jvforN71581 := .T.
        DO WHILE IIF( jvforN71581, ( jvforN71581 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_profileActionConditionInterface := l_vector:get_1( l_index )
            l_node:appendChild_1( l_profileActionConditionInterface:toXmlNode_1( l_document ) )
        ENDDO
        RETURN l_node



