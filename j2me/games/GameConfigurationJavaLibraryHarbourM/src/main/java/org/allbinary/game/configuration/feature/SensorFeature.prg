// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature
#include "hbclass.ch"

CREATE CLASS SensorFeature INHERIT Feature
   METHOD initFields_SensorFeature()
   METHOD jinit_SensorFeature_1(l_name)
ENDCLASS

CREATE CLASS SensorFeature_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SensorFeature_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SensorFeature_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SensorFeature_jstatics
   RETURN Self

METHOD initFields_SensorFeature() CLASS SensorFeature
   SensorFeature_jcls()
   RETURN Self

    
METHOD jinit_SensorFeature_1(l_name) CLASS SensorFeature
        ::Feature:jinit_Feature_1( l_name )
        ::initFields_SensorFeature()
   RETURN Self



