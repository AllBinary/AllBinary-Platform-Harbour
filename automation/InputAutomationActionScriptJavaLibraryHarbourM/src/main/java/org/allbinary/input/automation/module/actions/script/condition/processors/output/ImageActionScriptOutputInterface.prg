// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.actions.script.condition.processors.output
#include "hbclass.ch"

CREATE CLASS ImageActionScriptOutputInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_ImageActionScriptOutputInterface_0 METHOD jm1()
   METHOD getImageTypes_0()
   METHOD setImageTypes_1(l_imageTypes)
   METHOD isSaved_0()
   METHOD setSaved_1(l_saved)
   METHOD isDisplay_0()
   METHOD setDisplay_1(l_display)
   METHOD log_0()
ENDCLASS

CREATE CLASS ImageActionScriptOutputInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageActionScriptOutputInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageActionScriptOutputInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageActionScriptOutputInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS ImageActionScriptOutputInterface
   RETURN " ProfileActionScriptOutputInterface " + ::JObject:jifaces()

METHOD jm1() CLASS ImageActionScriptOutputInterface
   RETURN Self

    
METHOD getImageTypes_0() CLASS ImageActionScriptOutputInterface
   Break( JR_AbstractMethod( "getImageTypes" ) )
   RETURN NIL

    
METHOD setImageTypes_1(l_imageTypes) CLASS ImageActionScriptOutputInterface
   Break( JR_AbstractMethod( "setImageTypes" ) )
   RETURN NIL

    
METHOD isSaved_0() CLASS ImageActionScriptOutputInterface
   Break( JR_AbstractMethod( "isSaved" ) )
   RETURN NIL

    
METHOD setSaved_1(l_saved) CLASS ImageActionScriptOutputInterface
   Break( JR_AbstractMethod( "setSaved" ) )
   RETURN NIL

    
METHOD isDisplay_0() CLASS ImageActionScriptOutputInterface
   Break( JR_AbstractMethod( "isDisplay" ) )
   RETURN NIL

    
METHOD setDisplay_1(l_display) CLASS ImageActionScriptOutputInterface
   Break( JR_AbstractMethod( "setDisplay" ) )
   RETURN NIL

    
METHOD log_0() CLASS ImageActionScriptOutputInterface
   Break( JR_AbstractMethod( "log" ) )
   RETURN NIL



