// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
#include "hbclass.ch"

CREATE CLASS ShaderComposite INHERIT JObject
   VAR f_disableProgramShaderOpenGLProcessor
   VAR f_requiresOpenGLVersion
   VAR f_shaderArray
   VAR f_shaderInitializer
   VAR f_compositeShaderUpdater
   VAR f_modelViewProjection
   VAR f_colorOpenGLProcessor
   VAR f_vertexOpenGLProcessor
   VAR f_useProgramShaderOpenGLProcessor
   VAR f_shaderMatrixOpenGLProcessor
   VAR f_colorEnableVertexAttribArrayOp_1df9788880
   VAR f_normalEnableVertexAttribArrayO_782481bb80
   VAR f_vertexEnableVertexAttribArrayO_99e83b3a7d
   VAR f_textureEnableVertexAttribArray_dfce5a33b8
   VAR f_colorDisableVertexAttribArrayO_6623f5d03b
   VAR f_normalDisableVertexAttribArray_515a12fd3b
   VAR f_vertexDisableVertexAttribArray_680d895dde
   VAR f_textureDisableVertexAttribArra_deeb498c03
   VAR f_uniformLightPositionOpenGLProcessor
   VAR f_uniformLightColorOpenGLProcessor
   VAR f_uniformCameraPositionOpenGLProcessor
   VAR f_uniformTextureUnitOpenGLProcessor
   VAR f_programHandle INIT 0
   METHOD initFields_ShaderComposite()
   METHOD jinit_ShaderComposite_8(l_requiresOpenGLVersion, l_shaderArray, l_compositeShaderUpdater, l_shaderInitializer, l_modelViewProjection, l_colorOpenGLProcessor, l_vertexOpenGLProcessor, l_disableProgramShaderOpenGLProcessor)
   METHOD init_1(l_gl)
ENDCLASS

CREATE CLASS ShaderComposite_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ShaderComposite_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShaderComposite_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShaderComposite_jstatics
   RETURN Self

METHOD initFields_ShaderComposite() CLASS ShaderComposite
   ShaderComposite_jcls()
    ::f_useProgramShaderOpenGLProcessor := NullOpenGLProcessorFactory_jcls():getInstance_0()
    ::f_shaderMatrixOpenGLProcessor := NullOpenGLProcessorFactory_jcls():getInstance_0()
    ::f_colorEnableVertexAttribArrayOp_1df9788880 := NullOpenGLProcessorFactory_jcls():getInstance_0()
    ::f_normalEnableVertexAttribArrayO_782481bb80 := NullOpenGLProcessorFactory_jcls():getInstance_0()
    ::f_vertexEnableVertexAttribArrayO_99e83b3a7d := NullOpenGLProcessorFactory_jcls():getInstance_0()
    ::f_textureEnableVertexAttribArray_dfce5a33b8 := NullOpenGLProcessorFactory_jcls():getInstance_0()
    ::f_colorDisableVertexAttribArrayO_6623f5d03b := NullOpenGLProcessorFactory_jcls():getInstance_0()
    ::f_normalDisableVertexAttribArray_515a12fd3b := NullOpenGLProcessorFactory_jcls():getInstance_0()
    ::f_vertexDisableVertexAttribArray_680d895dde := NullOpenGLProcessorFactory_jcls():getInstance_0()
    ::f_textureDisableVertexAttribArra_deeb498c03 := NullOpenGLProcessorFactory_jcls():getInstance_0()
    ::f_uniformLightPositionOpenGLProcessor := NullOpenGLTextureProcessor_jcls():getInstance_0()
    ::f_uniformLightColorOpenGLProcessor := NullOpenGLTextureProcessor_jcls():getInstance_0()
    ::f_uniformCameraPositionOpenGLProcessor := NullOpenGLTextureProcessor_jcls():getInstance_0()
    ::f_uniformTextureUnitOpenGLProcessor := NullOpenGLTextureProcessor_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_ShaderComposite_8(l_requiresOpenGLVersion, l_shaderArray, l_compositeShaderUpdater, l_shaderInitializer, l_modelViewProjection, l_colorOpenGLProcessor, l_vertexOpenGLProcessor, l_disableProgramShaderOpenGLProcessor) CLASS ShaderComposite
   ::JObject:jinit_JObject_0()
   ::initFields_ShaderComposite()
        Self:f_requiresOpenGLVersion := l_requiresOpenGLVersion
        Self:f_shaderArray := l_shaderArray
        Self:f_shaderInitializer := l_shaderInitializer
        Self:f_compositeShaderUpdater := l_compositeShaderUpdater
        Self:f_modelViewProjection := l_modelViewProjection
        Self:f_colorOpenGLProcessor := l_colorOpenGLProcessor
        Self:f_vertexOpenGLProcessor := l_vertexOpenGLProcessor
        Self:f_disableProgramShaderOpenGLProcessor := l_disableProgramShaderOpenGLProcessor
   RETURN Self

    
METHOD init_1(l_gl) CLASS ShaderComposite
        Self:f_programHandle := Self:f_shaderInitializer:init_3( l_gl, Self:f_shaderArray, StringUtil_jcls():getInstance_0():getArrayInstance_0() )
    RETURN NIL



