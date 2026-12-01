// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature
#include "hbclass.ch"

CREATE CLASS GraphicsFeature INHERIT Feature
   METHOD initFields_GraphicsFeature()
   METHOD jinit_GraphicsFeature_1(l_name)
ENDCLASS

CREATE CLASS GraphicsFeature_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GraphicsFeature_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GraphicsFeature_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GraphicsFeature_jstatics
   RETURN Self

METHOD initFields_GraphicsFeature() CLASS GraphicsFeature
   GraphicsFeature_jcls()
   RETURN Self

    
METHOD jinit_GraphicsFeature_1(l_name) CLASS GraphicsFeature
        ::Feature:jinit_Feature_1( l_name )
        ::initFields_GraphicsFeature()
   RETURN Self



