// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item.validation
#include "hbclass.ch"

CREATE CLASS AllCommandsVisitor INHERIT Visitor
   METHOD initFields_AllCommandsVisitor()
   METHOD jinit_AllCommandsVisitor_0()
   METHOD visit_1(l_anyType)
ENDCLASS

CREATE CLASS AllCommandsVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllCommandsVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllCommandsVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllCommandsVisitor_jstatics
   RETURN Self

METHOD initFields_AllCommandsVisitor() CLASS AllCommandsVisitor
   AllCommandsVisitor_jcls()
   RETURN Self

    
METHOD jinit_AllCommandsVisitor_0() CLASS AllCommandsVisitor
   ::Visitor:jinit_Visitor_0()
   ::initFields_AllCommandsVisitor()
   RETURN Self

    
METHOD visit_1(l_anyType) CLASS AllCommandsVisitor
        RETURN BooleanFactory_jcls():getInstance_0():f_TRUE



