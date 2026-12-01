// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
#include "hbclass.ch"

CREATE CLASS ShaderManagerFactory INHERIT JObject
   METHOD initFields_ShaderManagerFactory()
   METHOD jinit_ShaderManagerFactory_0()
   METHOD create_0()
ENDCLASS

CREATE CLASS ShaderManagerFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ShaderManagerFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShaderManagerFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShaderManagerFactory_jstatics
    ::f_instance := ShaderManagerFactory():jinit_ShaderManagerFactory_0()
   RETURN Self

METHOD initFields_ShaderManagerFactory() CLASS ShaderManagerFactory
   ShaderManagerFactory_jcls()
   RETURN Self

METHOD jinit_ShaderManagerFactory_0() CLASS ShaderManagerFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ShaderManagerFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ShaderManagerFactory_jstatics
        RETURN ShaderManagerFactory_jcls():f_instance

    
METHOD create_0() CLASS ShaderManagerFactory
        RETURN ShaderManager_jcls():getInstance_0()



