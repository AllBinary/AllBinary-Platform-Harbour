// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS LastKeyAIVisitorFactory INHERIT JObject
   METHOD initFields_LastKeyAIVisitorFactory()
   METHOD jinit_LastKeyAIVisitorFactory_0()
ENDCLASS

CREATE CLASS LastKeyAIVisitorFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LastKeyAIVisitorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LastKeyAIVisitorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LastKeyAIVisitorFactory_jstatics
    ::f_instance := LastKeyAIVisitor():jinit_LastKeyAIVisitor_0()
   RETURN Self

METHOD initFields_LastKeyAIVisitorFactory() CLASS LastKeyAIVisitorFactory
   LastKeyAIVisitorFactory_jcls()
   RETURN Self

METHOD jinit_LastKeyAIVisitorFactory_0() CLASS LastKeyAIVisitorFactory
   ::JObject:jinit_JObject_0()
   ::initFields_LastKeyAIVisitorFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS LastKeyAIVisitorFactory_jstatics
        RETURN LastKeyAIVisitorFactory_jcls():f_instance



