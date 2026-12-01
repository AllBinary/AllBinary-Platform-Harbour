// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item.validation
#include "hbclass.ch"

CREATE CLASS TextItemVisitor INHERIT Visitor
   METHOD initFields_TextItemVisitor()
   METHOD jinit_TextItemVisitor_0()
   METHOD visit_1(l_anyType)
ENDCLASS

CREATE CLASS TextItemVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TextItemVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TextItemVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TextItemVisitor_jstatics
   RETURN Self

METHOD initFields_TextItemVisitor() CLASS TextItemVisitor
   TextItemVisitor_jcls()
   RETURN Self

    
METHOD jinit_TextItemVisitor_0() CLASS TextItemVisitor
   ::Visitor:jinit_Visitor_0()
   ::initFields_TextItemVisitor()
   RETURN Self

    
METHOD visit_1(l_anyType) CLASS TextItemVisitor
   LOCAL l_value
        l_value := l_anyType
        IF ( l_value:length_0() < 2 )
            RETURN BooleanFactory_jcls():getInstance_0():f_TRUE
        ELSE
            RETURN BooleanFactory_jcls():getInstance_0():f_FALSE
        ENDIF
    RETURN NIL



