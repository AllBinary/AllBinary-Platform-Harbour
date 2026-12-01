// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS ThrustAIVisitorFactory INHERIT JObject
   METHOD initFields_ThrustAIVisitorFactory()
   METHOD jinit_ThrustAIVisitorFactory_0()
ENDCLASS

CREATE CLASS ThrustAIVisitorFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ThrustAIVisitorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ThrustAIVisitorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ThrustAIVisitorFactory_jstatics
    ::f_instance := ThrustAIVisitor():jinit_ThrustAIVisitor_0()
   RETURN Self

METHOD initFields_ThrustAIVisitorFactory() CLASS ThrustAIVisitorFactory
   ThrustAIVisitorFactory_jcls()
   RETURN Self

METHOD jinit_ThrustAIVisitorFactory_0() CLASS ThrustAIVisitorFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ThrustAIVisitorFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ThrustAIVisitorFactory_jstatics
        RETURN ThrustAIVisitorFactory_jcls():f_instance



