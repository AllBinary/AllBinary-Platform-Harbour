// Generated Code Do Not Modify
// package org.allbinary.input.media.image.capture
#include "hbclass.ch"

CREATE CLASS CaptureWorkerInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_CaptureWorkerInterface_0()
ENDCLASS

CREATE CLASS CaptureWorkerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CaptureWorkerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CaptureWorkerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CaptureWorkerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS CaptureWorkerInterface
   RETURN " RunnableInterface BasicEventHandlerInterface " + ::JObject:jifaces()

METHOD jinit_CaptureWorkerInterface_0() CLASS CaptureWorkerInterface
   RETURN Self



