// Generated Code Do Not Modify
// package org.allbinary.thread
#include "hbclass.ch"

CREATE CLASS PriorityRunnable INHERIT JObject
   METHOD jifaces()
   METHOD jinit_PriorityRunnable_0()
   METHOD getPriority_0()
   METHOD isDone_0()
   METHOD reset_0()
ENDCLASS

CREATE CLASS PriorityRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PriorityRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PriorityRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PriorityRunnable_jstatics
   RETURN Self

METHOD jifaces() CLASS PriorityRunnable
   RETURN " Runnable " + ::JObject:jifaces()

METHOD jinit_PriorityRunnable_0() CLASS PriorityRunnable
   RETURN Self

    
METHOD getPriority_0() CLASS PriorityRunnable
   Break( JR_AbstractMethod( "getPriority" ) )
   RETURN NIL

    
METHOD isDone_0() CLASS PriorityRunnable
   Break( JR_AbstractMethod( "isDone" ) )
   RETURN NIL

    
METHOD reset_0() CLASS PriorityRunnable
   Break( JR_AbstractMethod( "reset" ) )
   RETURN NIL



