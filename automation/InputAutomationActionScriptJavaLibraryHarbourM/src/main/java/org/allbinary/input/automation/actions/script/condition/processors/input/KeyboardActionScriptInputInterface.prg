// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition.processors.input
#include "hbclass.ch"

CREATE CLASS KeyboardActionScriptInputInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_KeyboardActionScriptInputInterface_0 METHOD jm1()
   METHOD getDelayBetweenKeys_0()
   METHOD getKeyArray_0()
   METHOD isPress_0()
   METHOD isRelease_0()
   METHOD isNormal_0()
   METHOD setPress_1(l_press)
   METHOD setRelease_1(l_release)
   METHOD setNormal_0()
   METHOD getText_0()
   METHOD setText_1(l_text)
   METHOD log_0()
ENDCLASS

CREATE CLASS KeyboardActionScriptInputInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION KeyboardActionScriptInputInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeyboardActionScriptInputInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeyboardActionScriptInputInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS KeyboardActionScriptInputInterface
   RETURN " ProfileActionScriptInputInterface " + ::JObject:jifaces()

METHOD jm1() CLASS KeyboardActionScriptInputInterface
   RETURN Self

    
METHOD getDelayBetweenKeys_0() CLASS KeyboardActionScriptInputInterface
   Break( JR_AbstractMethod( "getDelayBetweenKeys" ) )
   RETURN NIL

    
METHOD getKeyArray_0() CLASS KeyboardActionScriptInputInterface
   Break( JR_AbstractMethod( "getKeyArray" ) )
   RETURN NIL

    
METHOD isPress_0() CLASS KeyboardActionScriptInputInterface
   Break( JR_AbstractMethod( "isPress" ) )
   RETURN NIL

    
METHOD isRelease_0() CLASS KeyboardActionScriptInputInterface
   Break( JR_AbstractMethod( "isRelease" ) )
   RETURN NIL

    
METHOD isNormal_0() CLASS KeyboardActionScriptInputInterface
   Break( JR_AbstractMethod( "isNormal" ) )
   RETURN NIL

    
METHOD setPress_1(l_press) CLASS KeyboardActionScriptInputInterface
   Break( JR_AbstractMethod( "setPress" ) )
   RETURN NIL

    
METHOD setRelease_1(l_release) CLASS KeyboardActionScriptInputInterface
   Break( JR_AbstractMethod( "setRelease" ) )
   RETURN NIL

    
METHOD setNormal_0() CLASS KeyboardActionScriptInputInterface
   Break( JR_AbstractMethod( "setNormal" ) )
   RETURN NIL

    
METHOD getText_0() CLASS KeyboardActionScriptInputInterface
   Break( JR_AbstractMethod( "getText" ) )
   RETURN NIL

    
METHOD setText_1(l_text) CLASS KeyboardActionScriptInputInterface
   Break( JR_AbstractMethod( "setText" ) )
   RETURN NIL

    
METHOD log_0() CLASS KeyboardActionScriptInputInterface
   Break( JR_AbstractMethod( "log" ) )
   RETURN NIL



