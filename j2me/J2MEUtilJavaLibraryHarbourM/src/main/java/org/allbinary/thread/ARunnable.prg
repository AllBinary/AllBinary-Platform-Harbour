// Generated Code Do Not Modify
// package org.allbinary.thread
#include "hbclass.ch"

CREATE CLASS ARunnable INHERIT JObject
   METHOD initFields_ARunnable()
   METHOD jifaces()
   METHOD jinit_ARunnable_0()
   METHOD run_0()
ENDCLASS

CREATE CLASS ARunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ARunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ARunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ARunnable_jstatics
   RETURN Self

METHOD initFields_ARunnable() CLASS ARunnable
   ARunnable_jcls()
   RETURN Self

METHOD jifaces() CLASS ARunnable
   RETURN " Runnable " + ::JObject:jifaces()

METHOD jinit_ARunnable_0() CLASS ARunnable
   ::JObject:jinit_JObject_0()
   ::initFields_ARunnable()
   RETURN Self

    
METHOD run_0() CLASS ARunnable
    RETURN NIL



