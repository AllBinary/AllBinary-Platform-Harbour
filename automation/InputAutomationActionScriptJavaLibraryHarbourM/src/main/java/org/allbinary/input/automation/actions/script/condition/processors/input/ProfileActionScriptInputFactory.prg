// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition.processors.input
#include "hbclass.ch"

CREATE CLASS ProfileActionScriptInputFactory INHERIT JObject
   MESSAGE initFields_ProfileActionScriptInputFactory METHOD jm1()
   MESSAGE jinit_ProfileActionScriptInputFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS ProfileActionScriptInputFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_1(l_node)
ENDCLASS

FUNCTION ProfileActionScriptInputFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProfileActionScriptInputFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProfileActionScriptInputFactory_jstatics
   RETURN Self

METHOD jm1() CLASS ProfileActionScriptInputFactory
   ProfileActionScriptInputFactory_jcls()
   RETURN Self

    
METHOD jm2() CLASS ProfileActionScriptInputFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ProfileActionScriptInputFactory()
   RETURN Self

    
METHOD getInstance_1(l_node) CLASS ProfileActionScriptInputFactory_jstatics
   LOCAL l_profileActionScriptInputInterface
        l_profileActionScriptInputInterface := NIL
        IF ( DomSearchHelper_jcls():getNodeNoThrow_2( KeyboardActionScriptInputData_jcls():f_NAME, l_node:getChildNodes_0() ) != NIL )
            l_profileActionScriptInputInterface := KeyboardActionScriptInput():jinit_KeyboardActionScriptInput_1( l_node )
        ELSEIF ( DomSearchHelper_jcls():getNodeNoThrow_2( MouseActionScriptInputData_jcls():f_NAME, l_node:getChildNodes_0() ) != NIL )
            l_profileActionScriptInputInterface := MouseActionScriptInput():jinit_MouseActionScriptInput_1( l_node )
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"No Such ActionScript Input" ) ) )
        ENDIF
        RETURN l_profileActionScriptInputInterface



