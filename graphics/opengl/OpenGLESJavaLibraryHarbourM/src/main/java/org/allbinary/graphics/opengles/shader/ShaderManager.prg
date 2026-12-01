// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
#include "hbclass.ch"

CREATE CLASS ShaderManager INHERIT JObject
   VAR f_commonStrings
   VAR f_LOAD_SHADER
   VAR f___VERSION__
   VAR f_GL_VERTEX_SHADER INIT 0
   VAR f_GL_FRAGMENT_SHADER INIT 0
   METHOD initFields_ShaderManager()
   METHOD jinit_ShaderManager_2(l_GL_VERTEX_SHADER, l_GL_FRAGMENT_SHADER)
   METHOD load_4(l_gl, l_resource, l_shaderAsStringArray, l_shaderType)
   METHOD loadShader_4(l_gl, l_resource, l_stringList, l_shaderType)
ENDCLASS

CREATE CLASS ShaderManager_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ShaderManager_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShaderManager_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShaderManager_jstatics
    ::f_instance := ShaderManager():jinit_ShaderManager_2( JR_I32( - ( 1 ) ), JR_I32( - ( 1 ) ) )
   RETURN Self

METHOD initFields_ShaderManager() CLASS ShaderManager
   ShaderManager_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_LOAD_SHADER := e"loadShader"
    ::f___VERSION__ := e"__VERSION__"
   RETURN Self

    
METHOD getInstance_0() CLASS ShaderManager_jstatics
        RETURN ShaderManager_jcls():f_instance

    
METHOD jinit_ShaderManager_2(l_GL_VERTEX_SHADER, l_GL_FRAGMENT_SHADER) CLASS ShaderManager
   ::JObject:jinit_JObject_0()
   ::initFields_ShaderManager()
        Self:f_GL_VERTEX_SHADER := l_GL_VERTEX_SHADER
        Self:f_GL_FRAGMENT_SHADER := l_GL_FRAGMENT_SHADER
   RETURN Self

    
METHOD load_4(l_gl, l_resource, l_shaderAsStringArray, l_shaderType) CLASS ShaderManager
        RETURN JR_I32( - ( 1 ) )

    
METHOD loadShader_4(l_gl, l_resource, l_stringList, l_shaderType) CLASS ShaderManager
        RETURN JR_I32( - ( 1 ) )



