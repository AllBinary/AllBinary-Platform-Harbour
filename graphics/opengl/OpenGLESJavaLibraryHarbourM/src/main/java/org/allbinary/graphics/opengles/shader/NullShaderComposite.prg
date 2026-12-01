// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
#include "hbclass.ch"

CREATE CLASS NullShaderComposite INHERIT ShaderComposite
   METHOD initFields_NullShaderComposite()
   METHOD jinit_NullShaderComposite_8(l_requiresOpenGLVersion, l_shaderArray, l_compositeShaderUpdater, l_shaderInitializer, l_modelViewProjection, l_colorOpenGLProcessor, l_vertexOpenGLProcessor, l_disableProgramShaderOpenGLProcessor)
ENDCLASS

CREATE CLASS NullShaderComposite_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NullShaderComposite_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullShaderComposite_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullShaderComposite_jstatics
    ::f_instance := NullShaderComposite_NullShaderCo_b4f9a77d2d():jinit_NullShaderComposite_NullSh_f7d20141e1( OpenGLCapabilities_jcls():getInstance_0():f_VERSION_2_0, { Shader():jinit_Shader_0(), Shader():jinit_Shader_0() }, CompositeShaderUpdater_jcls():getInstance_0(), ShaderInitializer_jcls():getInstance_0(), ModelViewProjection_jcls():getInstance_0(), NullOpenGLProcessorFactory_jcls():getInstance_0(), NullOpenGLProcessorFactory_jcls():getInstance_0(), NullOpenGLProcessorFactory_jcls():getInstance_0() )
   RETURN Self

METHOD initFields_NullShaderComposite() CLASS NullShaderComposite
   NullShaderComposite_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS NullShaderComposite_jstatics
        RETURN NullShaderComposite_jcls():f_instance

    
METHOD jinit_NullShaderComposite_8(l_requiresOpenGLVersion, l_shaderArray, l_compositeShaderUpdater, l_shaderInitializer, l_modelViewProjection, l_colorOpenGLProcessor, l_vertexOpenGLProcessor, l_disableProgramShaderOpenGLProcessor) CLASS NullShaderComposite
        ::ShaderComposite:jinit_ShaderComposite_8( l_requiresOpenGLVersion, l_shaderArray, l_compositeShaderUpdater, l_shaderInitializer, l_modelViewProjection, l_colorOpenGLProcessor, l_vertexOpenGLProcessor, l_disableProgramShaderOpenGLProcessor )
        ::initFields_NullShaderComposite()
        Self:f_useProgramShaderOpenGLProcessor := NullOpenGLProcessorFactory_jcls():getInstance_0()
   RETURN Self


CREATE CLASS NullShaderComposite_NullShaderCo_b4f9a77d2d INHERIT NullShaderComposite
   MESSAGE initFields_NullShaderComposite_N_f4e659e301 METHOD jm1()
   MESSAGE jinit_NullShaderComposite_NullSh_f7d20141e1 METHOD jm2(l_jarg0, l_jarg1, l_jarg2, l_jarg3, l_jarg4, l_jarg5, l_jarg6, l_jarg7)
   METHOD init_1(l_gl)
ENDCLASS

CREATE CLASS NullShaderComposite_NullShaderCo_b4f9a77d2d_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NullShaderComposite_NullShaderCo_b4f9a77d2d_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullShaderComposite_NullShaderCo_b4f9a77d2d_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullShaderComposite_NullShaderCo_b4f9a77d2d_jstatics
   RETURN Self

METHOD jm1() CLASS NullShaderComposite_NullShaderCo_b4f9a77d2d
   NullShaderComposite_NullShaderCo_b4f9a77d2d_jcls()
   RETURN Self

        
METHOD jm2(l_jarg0, l_jarg1, l_jarg2, l_jarg3, l_jarg4, l_jarg5, l_jarg6, l_jarg7) CLASS NullShaderComposite_NullShaderCo_b4f9a77d2d
            ::NullShaderComposite:jinit_NullShaderComposite_8( l_jarg0, l_jarg1, l_jarg2, l_jarg3, l_jarg4, l_jarg5, l_jarg6, l_jarg7 )
            ::initFields_NullShaderComposite_N_f4e659e301()
   RETURN Self

        
METHOD init_1(l_gl) CLASS NullShaderComposite_NullShaderCo_b4f9a77d2d
        RETURN NIL



