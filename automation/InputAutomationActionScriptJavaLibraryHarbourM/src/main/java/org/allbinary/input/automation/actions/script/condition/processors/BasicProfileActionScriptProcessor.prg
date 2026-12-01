// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition.processors
#include "hbclass.ch"

CREATE CLASS BasicProfileActionScriptProcessor INHERIT ProfileActionScriptItem
   MESSAGE initFields_BasicProfileActionScriptProcessor METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_BasicProfileActionScriptProcessor_2 METHOD jm2(l_label, l_node)
   MESSAGE jinit_BasicProfileActionScriptProcessor_1 METHOD jm3(l_label)
   METHOD actionPerformed_1(l_actionEvent)
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS BasicProfileActionScriptProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicProfileActionScriptProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicProfileActionScriptProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicProfileActionScriptProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS BasicProfileActionScriptProcessor
   BasicProfileActionScriptProcessor_jcls()
   RETURN Self

METHOD jifaces() CLASS BasicProfileActionScriptProcessor
   RETURN " ProfileActionScriptProcessorInterface " + ::ProfileActionScriptItem:jifaces()

    
METHOD jm2(l_label, l_node) CLASS BasicProfileActionScriptProcessor
        ::ProfileActionScriptItem:jinit_ProfileActionScriptItem_2( l_label, l_node )
        ::initFields_BasicProfileActionScriptProcessor()
   RETURN Self

    
METHOD jm3(l_label) CLASS BasicProfileActionScriptProcessor
        ::ProfileActionScriptItem:jinit_ProfileActionScriptItem_1( l_label )
        ::initFields_BasicProfileActionScriptProcessor()
   RETURN Self

    
METHOD actionPerformed_1(l_actionEvent) CLASS BasicProfileActionScriptProcessor
   LOCAL l_profileActionScriptConditionInterface
        ::ProfileActionScriptItem:actionPerformed_1( l_actionEvent )
        IF ( l_actionEvent:getActionCommand_0():compareTo_1( ProfileActionScriptItem_jcls():f_DELETE ) == 0 )
            IF JR_InstanceOf( ::getParent_0(), "ProfileActionScriptConditionInterface" )
                l_profileActionScriptConditionInterface := ::getParent_0()
                l_profileActionScriptConditionInterface:removeProcessor_1( Self )
                JTreeInterfaceFactory_jcls():getInstance_0():getJTreeInterface_0():updateJTree_0()
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS BasicProfileActionScriptProcessor
   LOCAL l_node
        l_node := l_document:createElement_1( GenericProfileActionScriptProcessorData_jcls():f_NAME )
        RETURN l_node



