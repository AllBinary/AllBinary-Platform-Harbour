// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition.processors.input
#include "hbclass.ch"

CREATE CLASS MouseActionScriptInputInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_MouseActionScriptInputInterface_0 METHOD jm1()
   METHOD setPoint_1(l_point)
   METHOD getPoint_0()
   METHOD getButtonClicks_0()
   METHOD setButtonClicks_1(l_buttons)
   METHOD log_0()
ENDCLASS

CREATE CLASS MouseActionScriptInputInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MouseActionScriptInputInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MouseActionScriptInputInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MouseActionScriptInputInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS MouseActionScriptInputInterface
   RETURN " ProfileActionScriptInputInterface " + ::JObject:jifaces()

METHOD jm1() CLASS MouseActionScriptInputInterface
   RETURN Self

    
METHOD setPoint_1(l_point) CLASS MouseActionScriptInputInterface
   Break( JR_AbstractMethod( "setPoint" ) )
   RETURN NIL

    
METHOD getPoint_0() CLASS MouseActionScriptInputInterface
   Break( JR_AbstractMethod( "getPoint" ) )
   RETURN NIL

    
METHOD getButtonClicks_0() CLASS MouseActionScriptInputInterface
   Break( JR_AbstractMethod( "getButtonClicks" ) )
   RETURN NIL

    
METHOD setButtonClicks_1(l_buttons) CLASS MouseActionScriptInputInterface
   Break( JR_AbstractMethod( "setButtonClicks" ) )
   RETURN NIL

    
METHOD log_0() CLASS MouseActionScriptInputInterface
   Break( JR_AbstractMethod( "log" ) )
   RETURN NIL



