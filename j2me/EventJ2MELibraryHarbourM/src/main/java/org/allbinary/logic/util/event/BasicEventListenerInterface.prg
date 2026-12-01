// Generated Code Do Not Modify
// package org.allbinary.logic.util.event
#include "hbclass.ch"

CREATE CLASS BasicEventListenerInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_BasicEventListenerInterface_0()
ENDCLASS

CREATE CLASS BasicEventListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicEventListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicEventListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicEventListenerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS BasicEventListenerInterface
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jinit_BasicEventListenerInterface_0() CLASS BasicEventListenerInterface
   RETURN Self



