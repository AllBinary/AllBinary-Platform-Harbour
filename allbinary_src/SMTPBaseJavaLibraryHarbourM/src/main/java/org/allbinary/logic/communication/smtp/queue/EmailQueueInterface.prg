// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.queue
#include "hbclass.ch"

CREATE CLASS EmailQueueInterface INHERIT JObject
   METHOD jinit_EmailQueueInterface_0()
   METHOD offer_1(l_emailInterface)
   METHOD remove_0()
ENDCLASS

CREATE CLASS EmailQueueInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EmailQueueInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EmailQueueInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EmailQueueInterface_jstatics
   RETURN Self

METHOD jinit_EmailQueueInterface_0() CLASS EmailQueueInterface
   RETURN Self

    
METHOD offer_1(l_emailInterface) CLASS EmailQueueInterface
   Break( JR_AbstractMethod( "offer" ) )
   RETURN NIL

    
METHOD remove_0() CLASS EmailQueueInterface
   Break( JR_AbstractMethod( "remove" ) )
   RETURN NIL



