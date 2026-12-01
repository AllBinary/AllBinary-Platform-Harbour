// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature
#include "hbclass.ch"

CREATE CLASS GameFeature INHERIT Feature
   METHOD initFields_GameFeature()
   METHOD jinit_GameFeature_1(l_name)
ENDCLASS

CREATE CLASS GameFeature_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameFeature_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameFeature_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameFeature_jstatics
   RETURN Self

METHOD initFields_GameFeature() CLASS GameFeature
   GameFeature_jcls()
   RETURN Self

    
METHOD jinit_GameFeature_1(l_name) CLASS GameFeature
        ::Feature:jinit_Feature_1( l_name )
        ::initFields_GameFeature()
   RETURN Self



