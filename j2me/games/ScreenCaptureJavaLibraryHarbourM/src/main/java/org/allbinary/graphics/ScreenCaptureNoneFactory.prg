// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS ScreenCaptureNoneFactory INHERIT JObject
   METHOD initFields_ScreenCaptureNoneFactory()
   METHOD jinit_ScreenCaptureNoneFactory_0()
ENDCLASS

CREATE CLASS ScreenCaptureNoneFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ScreenCaptureNoneFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScreenCaptureNoneFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScreenCaptureNoneFactory_jstatics
    ::f_instance := ScreenCapture():jinit_ScreenCapture_0()
   RETURN Self

METHOD initFields_ScreenCaptureNoneFactory() CLASS ScreenCaptureNoneFactory
   ScreenCaptureNoneFactory_jcls()
   RETURN Self

METHOD jinit_ScreenCaptureNoneFactory_0() CLASS ScreenCaptureNoneFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ScreenCaptureNoneFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ScreenCaptureNoneFactory_jstatics
        RETURN ScreenCaptureNoneFactory_jcls():f_instance



