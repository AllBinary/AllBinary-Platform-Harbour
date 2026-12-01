// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
#include "hbclass.ch"

CREATE CLASS ShaderUpdater INHERIT JObject
   VAR f_commonStrings
   VAR f_rendererStrings
   METHOD initFields_ShaderUpdater()
   METHOD jinit_ShaderUpdater_0()
   METHOD onSurfaceCreated_2(l_gl, l_eglConfig)
ENDCLASS

CREATE CLASS ShaderUpdater_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ShaderUpdater_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShaderUpdater_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShaderUpdater_jstatics
    ::f_instance := ShaderUpdater():jinit_ShaderUpdater_0()
   RETURN Self

METHOD initFields_ShaderUpdater() CLASS ShaderUpdater
   ShaderUpdater_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_rendererStrings := RendererStrings_jcls():getInstance_0()
   RETURN Self

METHOD jinit_ShaderUpdater_0() CLASS ShaderUpdater
   ::JObject:jinit_JObject_0()
   ::initFields_ShaderUpdater()
   RETURN Self

    
METHOD getInstance_0() CLASS ShaderUpdater_jstatics
        RETURN ShaderUpdater_jcls():f_instance

    
METHOD onSurfaceCreated_2(l_gl, l_eglConfig) CLASS ShaderUpdater
    RETURN NIL



