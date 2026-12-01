// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
#include "hbclass.ch"

CREATE CLASS SimpleCompositeShaderUpdater INHERIT CompositeShaderUpdater
   MESSAGE initFields_SimpleCompositeShaderUpdater METHOD jm1()
   MESSAGE jinit_SimpleCompositeShaderUpdater_4 METHOD jm2(l_uniformBlockArray, l_uniformArray, l_attributeArray, l_attributeHandleArray)
ENDCLASS

CREATE CLASS SimpleCompositeShaderUpdater_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SimpleCompositeShaderUpdater_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SimpleCompositeShaderUpdater_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SimpleCompositeShaderUpdater_jstatics
   RETURN Self

METHOD jm1() CLASS SimpleCompositeShaderUpdater
   SimpleCompositeShaderUpdater_jcls()
   RETURN Self

    
METHOD jm2(l_uniformBlockArray, l_uniformArray, l_attributeArray, l_attributeHandleArray) CLASS SimpleCompositeShaderUpdater
        ::CompositeShaderUpdater:jinit_CompositeShaderUpdater_4( l_uniformBlockArray, l_uniformArray, l_attributeArray, l_attributeHandleArray )
        ::initFields_SimpleCompositeShaderUpdater()
   RETURN Self



