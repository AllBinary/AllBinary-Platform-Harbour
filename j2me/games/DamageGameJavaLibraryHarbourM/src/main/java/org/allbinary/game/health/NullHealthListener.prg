// Generated Code Do Not Modify
// package org.allbinary.game.health
#include "hbclass.ch"

CREATE CLASS NullHealthListener INHERIT JObject
   METHOD initFields_NullHealthListener()
   METHOD jifaces()
   METHOD jinit_NullHealthListener_0()
   METHOD onHealthChange_0()
ENDCLASS

CREATE CLASS NullHealthListener_jstatics
   VAR f_NULL_HEALTH_LISTENER
   METHOD jclinit()
ENDCLASS

FUNCTION NullHealthListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullHealthListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullHealthListener_jstatics
    ::f_NULL_HEALTH_LISTENER := NullHealthListener():jinit_NullHealthListener_0()
   RETURN Self

METHOD initFields_NullHealthListener() CLASS NullHealthListener
   NullHealthListener_jcls()
   RETURN Self

METHOD jifaces() CLASS NullHealthListener
   RETURN " HealthListenerInterface " + ::JObject:jifaces()

METHOD jinit_NullHealthListener_0() CLASS NullHealthListener
   ::JObject:jinit_JObject_0()
   ::initFields_NullHealthListener()
   RETURN Self

    
METHOD onHealthChange_0() CLASS NullHealthListener
    RETURN NIL



