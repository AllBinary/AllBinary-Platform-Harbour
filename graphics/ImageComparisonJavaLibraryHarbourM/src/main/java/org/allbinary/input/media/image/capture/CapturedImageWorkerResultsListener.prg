// Generated Code Do Not Modify
// package org.allbinary.input.media.image.capture
#include "hbclass.ch"

CREATE CLASS CapturedImageWorkerResultsListener INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_CapturedImageWorkerResultsListener_0 METHOD jm1()
   METHOD onCaptureEvent_1(l_capturedimageworkerresultsevent)
ENDCLASS

CREATE CLASS CapturedImageWorkerResultsListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CapturedImageWorkerResultsListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CapturedImageWorkerResultsListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CapturedImageWorkerResultsListener_jstatics
   RETURN Self

METHOD jifaces() CLASS CapturedImageWorkerResultsListener
   RETURN " BasicEventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS CapturedImageWorkerResultsListener
   RETURN Self

    
METHOD onCaptureEvent_1(l_capturedimageworkerresultsevent) CLASS CapturedImageWorkerResultsListener
   Break( JR_AbstractMethod( "onCaptureEvent" ) )
   RETURN NIL



