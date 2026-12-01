// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.queue
#include "hbclass.ch"

CREATE CLASS FileEmailQueue INHERIT JObject
   VAR f_domDocumentQueueInterface
   METHOD initFields_FileEmailQueue()
   METHOD jinit_FileEmailQueue_0()
ENDCLASS

CREATE CLASS FileEmailQueue_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FileEmailQueue_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FileEmailQueue_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FileEmailQueue_jstatics
   RETURN Self

METHOD initFields_FileEmailQueue() CLASS FileEmailQueue
   FileEmailQueue_jcls()
   RETURN Self

    
METHOD jinit_FileEmailQueue_0() CLASS FileEmailQueue
   ::JObject:jinit_JObject_0()
   ::initFields_FileEmailQueue()
   RETURN Self



