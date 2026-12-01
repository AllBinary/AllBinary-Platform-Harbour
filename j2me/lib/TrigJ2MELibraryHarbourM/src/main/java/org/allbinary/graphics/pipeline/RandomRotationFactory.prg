// Generated Code Do Not Modify
// package org.allbinary.graphics.pipeline
#include "hbclass.ch"

CREATE CLASS RandomRotationFactory INHERIT JObject
   VAR f_myRandomFactory
   VAR f_angleFactory
   METHOD initFields_RandomRotationFactory()
   METHOD jinit_RandomRotationFactory_0()
   METHOD getInstanceList_2(l_vector, l_howMuch)
   METHOD getNextRandomAngle_1(l_howMuch)
ENDCLASS

CREATE CLASS RandomRotationFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RandomRotationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RandomRotationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RandomRotationFactory_jstatics
    ::f_instance := RandomRotationFactory():jinit_RandomRotationFactory_0()
   RETURN Self

METHOD initFields_RandomRotationFactory() CLASS RandomRotationFactory
   RandomRotationFactory_jcls()
    ::f_myRandomFactory := MyRandomFactory_jcls():getInstance_0()
    ::f_angleFactory := AngleFactory_jcls():getInstance_0()
   RETURN Self

METHOD jinit_RandomRotationFactory_0() CLASS RandomRotationFactory
   ::JObject:jinit_JObject_0()
   ::initFields_RandomRotationFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS RandomRotationFactory_jstatics
        RETURN RandomRotationFactory_jcls():f_instance

    
METHOD getInstanceList_2(l_vector, l_howMuch) CLASS RandomRotationFactory
   LOCAL l_graphicsPipe
        l_graphicsPipe := BasicGraphicsPipeline():jinit_BasicGraphicsPipeline_1( l_vector )
        l_graphicsPipe:createMatrix_0()
        l_graphicsPipe:rotateToAngle_1( Self:f_angleFactory:getAt_1( ::getNextRandomAngle_1( l_howMuch ) ) )
        RETURN l_graphicsPipe:getMatrix_0()

    
METHOD getNextRandomAngle_1(l_howMuch) CLASS RandomRotationFactory
        RETURN Self:f_myRandomFactory:getNextInt_1( JR_I32( l_howMuch * 10 ) )



