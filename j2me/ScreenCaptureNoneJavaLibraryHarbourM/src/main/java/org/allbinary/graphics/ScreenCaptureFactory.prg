// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS ScreenCaptureFactory INHERIT JObject
   METHOD initFields_ScreenCaptureFactory()
   METHOD jinit_ScreenCaptureFactory_0()
ENDCLASS

CREATE CLASS ScreenCaptureFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ScreenCaptureFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScreenCaptureFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScreenCaptureFactory_jstatics
    ::f_instance := ScreenCaptureNoneFactory_jcls():getInstance_0()
   RETURN Self

METHOD initFields_ScreenCaptureFactory() CLASS ScreenCaptureFactory
   ScreenCaptureFactory_jcls()
   RETURN Self

METHOD jinit_ScreenCaptureFactory_0() CLASS ScreenCaptureFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ScreenCaptureFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ScreenCaptureFactory_jstatics
        RETURN ScreenCaptureFactory_jcls():f_instance



