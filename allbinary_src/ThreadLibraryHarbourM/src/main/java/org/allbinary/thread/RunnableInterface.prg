// Generated Code Do Not Modify
// package org.allbinary.thread
#include "hbclass.ch"

CREATE CLASS RunnableInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_RunnableInterface_0()
   METHOD isRunning_0()
   METHOD setRunning_1(l_isRunning)
   METHOD setThread_1(l_thread)
ENDCLASS

CREATE CLASS RunnableInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RunnableInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RunnableInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RunnableInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS RunnableInterface
   RETURN " Runnable " + ::JObject:jifaces()

METHOD jinit_RunnableInterface_0() CLASS RunnableInterface
   RETURN Self

    
METHOD isRunning_0() CLASS RunnableInterface
   Break( JR_AbstractMethod( "isRunning" ) )
   RETURN NIL

    
METHOD setRunning_1(l_isRunning) CLASS RunnableInterface
   Break( JR_AbstractMethod( "setRunning" ) )
   RETURN NIL

    
METHOD setThread_1(l_thread) CLASS RunnableInterface
   Break( JR_AbstractMethod( "setThread" ) )
   RETURN NIL



