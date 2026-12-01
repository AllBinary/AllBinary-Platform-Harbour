// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
#include "hbclass.ch"

CREATE CLASS CompositeShaderUpdater INHERIT ShaderUpdater
   VAR f_commonSeps
   VAR f_shaderStrings
   VAR f_uniformBlockHandleArray
   VAR f_uniformBlockArray
   VAR f_uniformHandleArray
   VAR f_uniformArray
   VAR f_attributeHandleArray
   VAR f_attributeArray
   METHOD initFields_CompositeShaderUpdater()
   METHOD jinit_CompositeShaderUpdater_4(l_uniformBlockArray, l_uniformArray, l_attributeArray, l_attributeHandleArray)
   METHOD onSurfaceCreated_3(l_gl, l_eglConfig, l_programHandle)
   METHOD onSurfaceDestroyed_1(l_gl)
ENDCLASS

CREATE CLASS CompositeShaderUpdater_jstatics
   VAR f_instanceC
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CompositeShaderUpdater_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CompositeShaderUpdater_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CompositeShaderUpdater_jstatics
    ::f_instanceC := CompositeShaderUpdater():jinit_CompositeShaderUpdater_4( StringUtil_jcls():getInstance_0():getArrayInstance_0(), StringUtil_jcls():getInstance_0():getArrayInstance_0(), StringUtil_jcls():getInstance_0():getArrayInstance_0(), NullUtil_jcls():getInstance_0():f_NULL_INT_ARRAY )
   RETURN Self

METHOD initFields_CompositeShaderUpdater() CLASS CompositeShaderUpdater
   CompositeShaderUpdater_jcls()
    ::f_commonSeps := CommonSeps_jcls():getInstance_0()
    ::f_shaderStrings := ShaderStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS CompositeShaderUpdater_jstatics
        RETURN CompositeShaderUpdater_jcls():f_instanceC

    
METHOD jinit_CompositeShaderUpdater_4(l_uniformBlockArray, l_uniformArray, l_attributeArray, l_attributeHandleArray) CLASS CompositeShaderUpdater
   ::ShaderUpdater:jinit_ShaderUpdater_0()
   ::initFields_CompositeShaderUpdater()
        Self:f_uniformBlockArray := l_uniformBlockArray
        Self:f_uniformBlockHandleArray := JR_NewArray( Len( Self:f_uniformBlockArray ), 0 )
        Self:f_uniformArray := l_uniformArray
        Self:f_uniformHandleArray := JR_NewArray( Len( Self:f_uniformArray ), 0 )
        Self:f_attributeArray := l_attributeArray
        Self:f_attributeHandleArray := l_attributeHandleArray
   RETURN Self

    
METHOD onSurfaceCreated_3(l_gl, l_eglConfig, l_programHandle) CLASS CompositeShaderUpdater
    RETURN NIL

    
METHOD onSurfaceDestroyed_1(l_gl) CLASS CompositeShaderUpdater
    RETURN NIL



