// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS RendererStateFactory INHERIT JObject
   VAR f_loaded INIT .F.
   VAR f_surfaceChanged INIT .F.
   METHOD initFields_RendererStateFactory()
   METHOD jinit_RendererStateFactory_0()
   METHOD setLoaded_1(l_loaded)
   METHOD isLoaded_0()
   METHOD setSurfaceChanged_1(l_initialized)
   METHOD isSurfaceChanged_0()
ENDCLASS

CREATE CLASS RendererStateFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RendererStateFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RendererStateFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RendererStateFactory_jstatics
    ::f_instance := RendererStateFactory():jinit_RendererStateFactory_0()
   RETURN Self

METHOD initFields_RendererStateFactory() CLASS RendererStateFactory
   RendererStateFactory_jcls()
    ::f_loaded := .F.
    ::f_surfaceChanged := .F.
   RETURN Self

METHOD jinit_RendererStateFactory_0() CLASS RendererStateFactory
   ::JObject:jinit_JObject_0()
   ::initFields_RendererStateFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS RendererStateFactory_jstatics
        RETURN RendererStateFactory_jcls():f_instance

    
METHOD setLoaded_1(l_loaded) CLASS RendererStateFactory
        Self:f_loaded := l_loaded
    RETURN NIL

    
METHOD isLoaded_0() CLASS RendererStateFactory
        RETURN Self:f_loaded

    
METHOD setSurfaceChanged_1(l_initialized) CLASS RendererStateFactory
        Self:f_surfaceChanged := l_initialized
    RETURN NIL

    
METHOD isSurfaceChanged_0() CLASS RendererStateFactory
        RETURN Self:f_surfaceChanged



