// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS SteeringVisitor INHERIT Visitor
   VAR f_list
   METHOD initFields_SteeringVisitor()
   METHOD jinit_SteeringVisitor_0()
   METHOD getList_0()
ENDCLASS

CREATE CLASS SteeringVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SteeringVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SteeringVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SteeringVisitor_jstatics
   RETURN Self

METHOD initFields_SteeringVisitor() CLASS SteeringVisitor
   SteeringVisitor_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jinit_SteeringVisitor_0() CLASS SteeringVisitor
   ::Visitor:jinit_Visitor_0()
   ::initFields_SteeringVisitor()
   RETURN Self

    
METHOD getList_0() CLASS SteeringVisitor
        RETURN Self:f_list



