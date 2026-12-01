// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script
#include "hbclass.ch"

CREATE CLASS ProfileActionScriptItemInterface INHERIT JObject
   MESSAGE jinit_ProfileActionScriptItemInterface_0 METHOD jm1()
   METHOD process_1(l_frame)
ENDCLASS

CREATE CLASS ProfileActionScriptItemInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ProfileActionScriptItemInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProfileActionScriptItemInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProfileActionScriptItemInterface_jstatics
   RETURN Self

METHOD jm1() CLASS ProfileActionScriptItemInterface
   RETURN Self

    
METHOD process_1(l_frame) CLASS ProfileActionScriptItemInterface
   Break( JR_AbstractMethod( "process" ) )
   RETURN NIL



