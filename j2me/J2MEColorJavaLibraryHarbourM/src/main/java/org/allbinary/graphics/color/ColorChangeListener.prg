// Generated Code Do Not Modify
// package org.allbinary.graphics.color
#include "hbclass.ch"

CREATE CLASS ColorChangeListener INHERIT JObject
   METHOD jifaces()
   METHOD jinit_ColorChangeListener_0()
ENDCLASS

CREATE CLASS ColorChangeListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ColorChangeListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorChangeListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorChangeListener_jstatics
   RETURN Self

METHOD jifaces() CLASS ColorChangeListener
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jinit_ColorChangeListener_0() CLASS ColorChangeListener
   RETURN Self



