// Generated Code Do Not Modify
// package org.allbinary.logic.util.queue
#include "hbclass.ch"

CREATE CLASS QueueInterface INHERIT JObject
   METHOD jinit_QueueInterface_0()
   METHOD offer_1(l_anyType)
   METHOD remove_1(l_anyType)
   METHOD remove_0()
ENDCLASS

CREATE CLASS QueueInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION QueueInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := QueueInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS QueueInterface_jstatics
   RETURN Self

METHOD jinit_QueueInterface_0() CLASS QueueInterface
   RETURN Self

    
METHOD offer_1(l_anyType) CLASS QueueInterface
   Break( JR_AbstractMethod( "offer" ) )
   RETURN NIL

    
METHOD remove_1(l_anyType) CLASS QueueInterface
   Break( JR_AbstractMethod( "remove" ) )
   RETURN NIL

    
METHOD remove_0() CLASS QueueInterface
   Break( JR_AbstractMethod( "remove" ) )
   RETURN NIL



