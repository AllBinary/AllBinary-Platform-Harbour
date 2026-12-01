// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
#include "hbclass.ch"

CREATE CLASS LoadedShaderManager INHERIT JObject
   METHOD initFields_LoadedShaderManager()
   METHOD jinit_LoadedShaderManager_0()
ENDCLASS

CREATE CLASS LoadedShaderManager_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LoadedShaderManager_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LoadedShaderManager_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LoadedShaderManager_jstatics
    ::f_instance := ShaderManager():jinit_ShaderManager_2( JR_I32( - ( 1 ) ), JR_I32( - ( 1 ) ) )
   RETURN Self

METHOD initFields_LoadedShaderManager() CLASS LoadedShaderManager
   LoadedShaderManager_jcls()
   RETURN Self

METHOD jinit_LoadedShaderManager_0() CLASS LoadedShaderManager
   ::JObject:jinit_JObject_0()
   ::initFields_LoadedShaderManager()
   RETURN Self

    
METHOD getInstance_0() CLASS LoadedShaderManager_jstatics
        RETURN LoadedShaderManager_jcls():f_instance



