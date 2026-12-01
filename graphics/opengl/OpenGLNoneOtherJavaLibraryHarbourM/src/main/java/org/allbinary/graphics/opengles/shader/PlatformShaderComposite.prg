// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
#include "hbclass.ch"

CREATE CLASS PlatformShaderComposite INHERIT ShaderComposite
   METHOD initFields_PlatformShaderComposite()
   METHOD jinit_PlatformShaderComposite_7(l_requiresOpenGLVersion, l_shaderArray, l_compositeShaderUpdater, l_shaderInitializer, l_modelViewProjection, l_colorOpenGLProcessor, l_vertexOpenGLProcessor)
ENDCLASS

CREATE CLASS PlatformShaderComposite_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PlatformShaderComposite_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PlatformShaderComposite_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PlatformShaderComposite_jstatics
   RETURN Self

METHOD initFields_PlatformShaderComposite() CLASS PlatformShaderComposite
   PlatformShaderComposite_jcls()
   RETURN Self

    
METHOD jinit_PlatformShaderComposite_7(l_requiresOpenGLVersion, l_shaderArray, l_compositeShaderUpdater, l_shaderInitializer, l_modelViewProjection, l_colorOpenGLProcessor, l_vertexOpenGLProcessor) CLASS PlatformShaderComposite
        ::ShaderComposite:jinit_ShaderComposite_8( l_requiresOpenGLVersion, l_shaderArray, l_compositeShaderUpdater, l_shaderInitializer, l_modelViewProjection, l_colorOpenGLProcessor, l_vertexOpenGLProcessor, NullOpenGLProcessorFactory_jcls():getInstance_0() )
        ::initFields_PlatformShaderComposite()
   RETURN Self



