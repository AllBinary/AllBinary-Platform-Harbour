// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
#include "hbclass.ch"

CREATE CLASS Shader INHERIT JObject
   VAR f_shaderName
   VAR f_shaderStringList
   VAR f_shaderAsString
   VAR f_shaderHandle INIT 0
   METHOD initFields_Shader()
   METHOD jinit_Shader_0()
ENDCLASS

CREATE CLASS Shader_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Shader_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Shader_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Shader_jstatics
   RETURN Self

METHOD initFields_Shader() CLASS Shader
   Shader_jcls()
    ::f_shaderName := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_shaderStringList := BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
    ::f_shaderAsString := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
   RETURN Self

METHOD jinit_Shader_0() CLASS Shader
   ::JObject:jinit_JObject_0()
   ::initFields_Shader()
   RETURN Self



