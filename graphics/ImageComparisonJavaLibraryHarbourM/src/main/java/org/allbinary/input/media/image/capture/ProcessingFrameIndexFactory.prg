// Generated Code Do Not Modify
// package org.allbinary.input.media.image.capture
#include "hbclass.ch"

CREATE CLASS ProcessingFrameIndexFactory INHERIT JObject
   MESSAGE initFields_ProcessingFrameIndexFactory METHOD jm1()
   METHOD jinit_ProcessingFrameIndexFactory_0()
ENDCLASS

CREATE CLASS ProcessingFrameIndexFactory_jstatics
   VAR f_currentFrame INIT 0
   METHOD jclinit()
   METHOD next_0()
ENDCLASS

FUNCTION ProcessingFrameIndexFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProcessingFrameIndexFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProcessingFrameIndexFactory_jstatics
   RETURN Self

METHOD jm1() CLASS ProcessingFrameIndexFactory
   ProcessingFrameIndexFactory_jcls()
   RETURN Self

    
METHOD jinit_ProcessingFrameIndexFactory_0() CLASS ProcessingFrameIndexFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ProcessingFrameIndexFactory()
   RETURN Self

    
METHOD next_0() CLASS ProcessingFrameIndexFactory_jstatics
        RETURN ( ProcessingFrameIndexFactory_jcls():f_currentFrame++ )



