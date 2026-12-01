// Generated Code Do Not Modify
// package org.allbinary.input.media.image.capture
#include "hbclass.ch"

CREATE CLASS CapturedImageWorkerResultsEvent INHERIT AllBinaryEventObject
   VAR f_frame
   VAR f_bufferedImage
   MESSAGE initFields_CapturedImageWorkerResultsEvent METHOD jm1()
   MESSAGE jinit_CapturedImageWorkerResultsEvent_3 METHOD jm2(l_anyType, l_frame, l_bufferedImage)
   METHOD getBufferedImage_0()
   METHOD setBufferedImage_1(l_bufferedImage)
   METHOD getFrame_0()
ENDCLASS

CREATE CLASS CapturedImageWorkerResultsEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CapturedImageWorkerResultsEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CapturedImageWorkerResultsEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CapturedImageWorkerResultsEvent_jstatics
   RETURN Self

METHOD jm1() CLASS CapturedImageWorkerResultsEvent
   CapturedImageWorkerResultsEvent_jcls()
   RETURN Self

    
METHOD jm2(l_anyType, l_frame, l_bufferedImage) CLASS CapturedImageWorkerResultsEvent
        ::AllBinaryEventObject:jinit_AllBinaryEventObject_1( l_anyType )
        ::initFields_CapturedImageWorkerResultsEvent()
        Self:f_frame := l_frame
        ::setBufferedImage_1( l_bufferedImage )
   RETURN Self

    
METHOD getBufferedImage_0() CLASS CapturedImageWorkerResultsEvent
        RETURN Self:f_bufferedImage

    
METHOD setBufferedImage_1(l_bufferedImage) CLASS CapturedImageWorkerResultsEvent
        Self:f_bufferedImage := l_bufferedImage
    RETURN NIL

    
METHOD getFrame_0() CLASS CapturedImageWorkerResultsEvent
        RETURN Self:f_frame



