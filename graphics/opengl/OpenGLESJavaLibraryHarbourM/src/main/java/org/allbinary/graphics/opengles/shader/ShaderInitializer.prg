// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
#include "hbclass.ch"

CREATE CLASS ShaderInitializer INHERIT JObject
   VAR f_commonStrings
   METHOD initFields_ShaderInitializer()
   METHOD jinit_ShaderInitializer_0()
   METHOD init_3(l_gl, l_shader, l_attributeArray)
ENDCLASS

CREATE CLASS ShaderInitializer_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ShaderInitializer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShaderInitializer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShaderInitializer_jstatics
    ::f_instance := ShaderInitializer():jinit_ShaderInitializer_0()
   RETURN Self

METHOD initFields_ShaderInitializer() CLASS ShaderInitializer
   ShaderInitializer_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jinit_ShaderInitializer_0() CLASS ShaderInitializer
   ::JObject:jinit_JObject_0()
   ::initFields_ShaderInitializer()
   RETURN Self

    
METHOD getInstance_0() CLASS ShaderInitializer_jstatics
        RETURN ShaderInitializer_jcls():f_instance

    
METHOD init_3(l_gl, l_shader, l_attributeArray) CLASS ShaderInitializer
        RETURN JR_I32( - ( 1 ) )



