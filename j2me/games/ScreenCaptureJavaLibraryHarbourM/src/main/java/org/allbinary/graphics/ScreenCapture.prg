// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS ScreenCapture INHERIT JObject
   METHOD initFields_ScreenCapture()
   METHOD jinit_ScreenCapture_0()
   METHOD saveFrame_0()
   METHOD startRecording_0()
   METHOD endRecording_0()
ENDCLASS

CREATE CLASS ScreenCapture_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScreenCapture_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScreenCapture_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScreenCapture_jstatics
   RETURN Self

METHOD initFields_ScreenCapture() CLASS ScreenCapture
   ScreenCapture_jcls()
   RETURN Self

METHOD jinit_ScreenCapture_0() CLASS ScreenCapture
   ::JObject:jinit_JObject_0()
   ::initFields_ScreenCapture()
   RETURN Self

    
METHOD saveFrame_0() CLASS ScreenCapture
    RETURN NIL

    
METHOD startRecording_0() CLASS ScreenCapture
    RETURN NIL

    
METHOD endRecording_0() CLASS ScreenCapture
    RETURN NIL



