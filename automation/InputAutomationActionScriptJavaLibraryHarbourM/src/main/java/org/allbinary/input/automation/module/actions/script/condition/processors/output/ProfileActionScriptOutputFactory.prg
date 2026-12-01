// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.actions.script.condition.processors.output
#include "hbclass.ch"

CREATE CLASS ProfileActionScriptOutputFactory INHERIT JObject
   MESSAGE initFields_ProfileActionScriptOutputFactory METHOD jm1()
   MESSAGE jinit_ProfileActionScriptOutputFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS ProfileActionScriptOutputFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_1(l_node)
ENDCLASS

FUNCTION ProfileActionScriptOutputFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProfileActionScriptOutputFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProfileActionScriptOutputFactory_jstatics
   RETURN Self

METHOD jm1() CLASS ProfileActionScriptOutputFactory
   ProfileActionScriptOutputFactory_jcls()
   RETURN Self

    
METHOD jm2() CLASS ProfileActionScriptOutputFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ProfileActionScriptOutputFactory()
   RETURN Self

    
METHOD getInstance_1(l_node) CLASS ProfileActionScriptOutputFactory_jstatics
   LOCAL l_profileActionScriptOutputInterface
        l_profileActionScriptOutputInterface := NIL
        IF ( DomSearchHelper_jcls():getNodeNoThrow_2( ImageActionScriptOutputData_jcls():f_NAME, l_node:getChildNodes_0() ) != NIL )
            l_profileActionScriptOutputInterface := ImageActionScriptOutput():jinit_ImageActionScriptOutput_1( l_node )
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"No Such ActionScript Output" ) ) )
        ENDIF
        RETURN l_profileActionScriptOutputInterface



