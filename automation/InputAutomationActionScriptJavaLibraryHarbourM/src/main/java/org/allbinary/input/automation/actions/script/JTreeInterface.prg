// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script
#include "hbclass.ch"

CREATE CLASS JTreeInterface INHERIT JObject
   METHOD jinit_JTreeInterface_0()
   METHOD updateJTree_0()
   METHOD getActionScriptJTree_0()
ENDCLASS

CREATE CLASS JTreeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION JTreeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := JTreeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS JTreeInterface_jstatics
   RETURN Self

METHOD jinit_JTreeInterface_0() CLASS JTreeInterface
   RETURN Self

    
METHOD updateJTree_0() CLASS JTreeInterface
   Break( JR_AbstractMethod( "updateJTree" ) )
   RETURN NIL

    
METHOD getActionScriptJTree_0() CLASS JTreeInterface
   Break( JR_AbstractMethod( "getActionScriptJTree" ) )
   RETURN NIL



