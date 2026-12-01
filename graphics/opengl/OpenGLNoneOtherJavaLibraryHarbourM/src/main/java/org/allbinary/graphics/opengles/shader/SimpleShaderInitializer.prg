// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
#include "hbclass.ch"

CREATE CLASS SimpleShaderInitializer INHERIT ShaderInitializer
   METHOD initFields_SimpleShaderInitializer()
   METHOD jinit_SimpleShaderInitializer_0()
ENDCLASS

CREATE CLASS SimpleShaderInitializer_jstatics
   VAR f_instanceC
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SimpleShaderInitializer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SimpleShaderInitializer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SimpleShaderInitializer_jstatics
    ::f_instanceC := SimpleShaderInitializer():jinit_SimpleShaderInitializer_0()
   RETURN Self

METHOD initFields_SimpleShaderInitializer() CLASS SimpleShaderInitializer
   SimpleShaderInitializer_jcls()
   RETURN Self

METHOD jinit_SimpleShaderInitializer_0() CLASS SimpleShaderInitializer
   ::ShaderInitializer:jinit_ShaderInitializer_0()
   ::initFields_SimpleShaderInitializer()
   RETURN Self

    
METHOD getInstance_0() CLASS SimpleShaderInitializer_jstatics
        RETURN SimpleShaderInitializer_jcls():f_instanceC



