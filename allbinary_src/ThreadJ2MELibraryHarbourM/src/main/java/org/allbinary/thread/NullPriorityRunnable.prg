// Generated Code Do Not Modify
// package org.allbinary.thread
#include "hbclass.ch"

CREATE CLASS NullPriorityRunnable INHERIT JObject
   METHOD initFields_NullPriorityRunnable()
   METHOD jifaces()
   METHOD jinit_NullPriorityRunnable_0()
   METHOD getPriority_0()
   METHOD isDone_0()
   METHOD reset_0()
   METHOD run_0()
ENDCLASS

CREATE CLASS NullPriorityRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NullPriorityRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullPriorityRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullPriorityRunnable_jstatics
   RETURN Self

METHOD initFields_NullPriorityRunnable() CLASS NullPriorityRunnable
   NullPriorityRunnable_jcls()
   RETURN Self

METHOD jifaces() CLASS NullPriorityRunnable
   RETURN " PriorityRunnable " + ::JObject:jifaces()

METHOD jinit_NullPriorityRunnable_0() CLASS NullPriorityRunnable
   ::JObject:jinit_JObject_0()
   ::initFields_NullPriorityRunnable()
   RETURN Self

    
METHOD getPriority_0() CLASS NullPriorityRunnable
        RETURN 0

    
METHOD isDone_0() CLASS NullPriorityRunnable
        RETURN .T.

    
METHOD reset_0() CLASS NullPriorityRunnable
    RETURN NIL

    
METHOD run_0() CLASS NullPriorityRunnable
    RETURN NIL



