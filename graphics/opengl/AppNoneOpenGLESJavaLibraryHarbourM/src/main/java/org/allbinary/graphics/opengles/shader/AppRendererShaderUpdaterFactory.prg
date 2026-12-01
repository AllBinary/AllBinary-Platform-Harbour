// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
#include "hbclass.ch"

CREATE CLASS AppRendererShaderUpdaterFactory INHERIT ShaderUpdater
   VAR f_NULL_SHADER_COMPOSITE_ARRAY
   VAR f_shaderCompositeArray
   VAR f_shaderOpenGLProcessorArray
   MESSAGE initFields_AppRendererShaderUpdaterFactory METHOD jm1()
   MESSAGE jinit_AppRendererShaderUpdaterFactory_0 METHOD jm2()
   METHOD getTestShaders_0()
   METHOD setShaderComposite_1(l_object3d)
ENDCLASS

CREATE CLASS AppRendererShaderUpdaterFactory_jstatics
   VAR f_instanceC
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AppRendererShaderUpdaterFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AppRendererShaderUpdaterFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AppRendererShaderUpdaterFactory_jstatics
    ::f_instanceC := AppRendererShaderUpdaterFactory():jinit_AppRendererShaderUpdaterFactory_0()
   RETURN Self

METHOD jm1() CLASS AppRendererShaderUpdaterFactory
   AppRendererShaderUpdaterFactory_jcls()
    ::f_NULL_SHADER_COMPOSITE_ARRAY := JR_NewArray( 0, NIL )
    ::f_shaderCompositeArray := Self:f_NULL_SHADER_COMPOSITE_ARRAY
    ::f_shaderOpenGLProcessorArray := JR_NewArray( 0, NIL )
   RETURN Self

METHOD jm2() CLASS AppRendererShaderUpdaterFactory
   ::ShaderUpdater:jinit_ShaderUpdater_0()
   ::initFields_AppRendererShaderUpdaterFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS AppRendererShaderUpdaterFactory_jstatics
        RETURN AppRendererShaderUpdaterFactory_jcls():f_instanceC

    
METHOD getTestShaders_0() CLASS AppRendererShaderUpdaterFactory
        RETURN Self:f_shaderOpenGLProcessorArray

    
METHOD setShaderComposite_1(l_object3d) CLASS AppRendererShaderUpdaterFactory
    RETURN NIL



