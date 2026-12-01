// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature
#include "hbclass.ch"

CREATE CLASS TouchFeature INHERIT Feature
   METHOD initFields_TouchFeature()
   METHOD jinit_TouchFeature_1(l_name)
ENDCLASS

CREATE CLASS TouchFeature_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TouchFeature_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchFeature_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchFeature_jstatics
   RETURN Self

METHOD initFields_TouchFeature() CLASS TouchFeature
   TouchFeature_jcls()
   RETURN Self

    
METHOD jinit_TouchFeature_1(l_name) CLASS TouchFeature
        ::Feature:jinit_Feature_1( l_name )
        ::initFields_TouchFeature()
   RETURN Self



