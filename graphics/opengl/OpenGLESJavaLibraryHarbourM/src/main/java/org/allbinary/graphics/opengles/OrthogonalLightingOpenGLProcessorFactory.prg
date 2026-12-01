// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include "hbclass.ch"

CREATE CLASS OrthogonalLightingOpenGLProcessorFactory INHERIT JObject
   VAR f_sceneLightingOrthogonalModeOpenGLProcessor
   VAR f_sceneLightsOrthogonalModeOpenGLProcessor
   MESSAGE initFields_OrthogonalLightingOpe_223b6cd99d METHOD jm1()
   MESSAGE jinit_OrthogonalLightingOpenGLPr_e576fee187 METHOD jm2()
ENDCLASS

CREATE CLASS OrthogonalLightingOpenGLProcessorFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OrthogonalLightingOpenGLProcessorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrthogonalLightingOpenGLProcessorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrthogonalLightingOpenGLProcessorFactory_jstatics
    ::f_instance := OrthogonalLightingOpenGLProcessorFactory():jinit_OrthogonalLightingOpenGLPr_e576fee187()
   RETURN Self

METHOD jm1() CLASS OrthogonalLightingOpenGLProcessorFactory
   OrthogonalLightingOpenGLProcessorFactory_jcls()
    ::f_sceneLightingOrthogonalModeOpenGLProcessor := NullOpenGLProcessorFactory_jcls():getInstance_0()
    ::f_sceneLightsOrthogonalModeOpenGLProcessor := NullOpenGLProcessorFactory_jcls():getInstance_0()
   RETURN Self

METHOD jm2() CLASS OrthogonalLightingOpenGLProcessorFactory
   ::JObject:jinit_JObject_0()
   ::initFields_OrthogonalLightingOpe_223b6cd99d()
   RETURN Self

    
METHOD getInstance_0() CLASS OrthogonalLightingOpenGLProcessorFactory_jstatics
        RETURN OrthogonalLightingOpenGLProcessorFactory_jcls():f_instance



