// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS AnimationListener INHERIT JObject
   METHOD jifaces()
   METHOD jinit_AnimationListener_0()
   METHOD onEnd_0()
ENDCLASS

CREATE CLASS AnimationListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AnimationListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AnimationListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AnimationListener_jstatics
   RETURN Self

METHOD jifaces() CLASS AnimationListener
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jinit_AnimationListener_0() CLASS AnimationListener
   RETURN Self

    
METHOD onEnd_0() CLASS AnimationListener
   Break( JR_AbstractMethod( "onEnd" ) )
   RETURN NIL



