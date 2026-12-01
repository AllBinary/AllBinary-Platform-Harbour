// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.style.css.property
#include "hbclass.ch"

CREATE CLASS CssPropertyValidationFactory INHERIT JObject
   MESSAGE initFields_CssPropertyValidationFactory METHOD jm1()
   MESSAGE jinit_CssPropertyValidationFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS CssPropertyValidationFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_1(l_node)
ENDCLASS

FUNCTION CssPropertyValidationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CssPropertyValidationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CssPropertyValidationFactory_jstatics
   RETURN Self

METHOD jm1() CLASS CssPropertyValidationFactory
   CssPropertyValidationFactory_jcls()
   RETURN Self

    
METHOD jm2() CLASS CssPropertyValidationFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CssPropertyValidationFactory()
   RETURN Self

    
METHOD getInstance_1(l_node) CLASS CssPropertyValidationFactory_jstatics
        RETURN FontFamilyValidation():jinit_FontFamilyValidation_1( l_node )



