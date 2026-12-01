// Generated Code Do Not Modify
// package org.allbinary.graphics.pipeline
#include "hbclass.ch"

CREATE CLASS RandomTranslation INHERIT JObject
   METHOD initFields_RandomTranslation()
   METHOD jinit_RandomTranslation_0()
ENDCLASS

CREATE CLASS RandomTranslation_jstatics
   METHOD jclinit()
   METHOD getInstance_2(l_vector, l_howMuch)
ENDCLASS

FUNCTION RandomTranslation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RandomTranslation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RandomTranslation_jstatics
   RETURN Self

METHOD initFields_RandomTranslation() CLASS RandomTranslation
   RandomTranslation_jcls()
   RETURN Self

METHOD jinit_RandomTranslation_0() CLASS RandomTranslation
   ::JObject:jinit_JObject_0()
   ::initFields_RandomTranslation()
   RETURN Self

    
METHOD getInstance_2(l_vector, l_howMuch) CLASS RandomTranslation_jstatics
   LOCAL l_myRandomFactory, l_x, l_y, l_graphicsPipe
        l_myRandomFactory := MyRandomFactory_jcls():getInstance_0()
        l_x := JR_I32( - ( l_myRandomFactory:getNextInt_1( l_howMuch ) ) )
        l_y := l_myRandomFactory:getNextInt_1( l_howMuch )
        l_graphicsPipe := BasicGraphicsPipeline():jinit_BasicGraphicsPipeline_1( l_vector )
        l_graphicsPipe:createMatrix_0()
        l_graphicsPipe:translate_2( l_x, l_y )
        RETURN l_graphicsPipe:getMatrix_0()



