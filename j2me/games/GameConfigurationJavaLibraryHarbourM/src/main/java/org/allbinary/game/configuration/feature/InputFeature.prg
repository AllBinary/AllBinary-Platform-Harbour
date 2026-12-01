// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature
#include "hbclass.ch"

CREATE CLASS InputFeature INHERIT Feature
   METHOD initFields_InputFeature()
   METHOD jinit_InputFeature_1(l_name)
ENDCLASS

CREATE CLASS InputFeature_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputFeature_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputFeature_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputFeature_jstatics
   RETURN Self

METHOD initFields_InputFeature() CLASS InputFeature
   InputFeature_jcls()
   RETURN Self

    
METHOD jinit_InputFeature_1(l_name) CLASS InputFeature
        ::Feature:jinit_Feature_1( l_name )
        ::initFields_InputFeature()
   RETURN Self



