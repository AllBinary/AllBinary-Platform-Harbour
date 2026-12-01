// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.style.css
#include "hbclass.ch"

CREATE CLASS CssElementValidationFactory INHERIT JObject
   MESSAGE initFields_CssElementValidationFactory METHOD jm1()
   METHOD jinit_CssElementValidationFactory_0()
ENDCLASS

CREATE CLASS CssElementValidationFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_1(l_node)
ENDCLASS

FUNCTION CssElementValidationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CssElementValidationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CssElementValidationFactory_jstatics
   RETURN Self

METHOD jm1() CLASS CssElementValidationFactory
   CssElementValidationFactory_jcls()
   RETURN Self

    
METHOD jinit_CssElementValidationFactory_0() CLASS CssElementValidationFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CssElementValidationFactory()
   RETURN Self

    
METHOD getInstance_1(l_node) CLASS CssElementValidationFactory_jstatics
        RETURN CssElementValidation():jinit_CssElementValidation_1( l_node )



