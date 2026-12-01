// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS ThrustAIVisitor INHERIT Visitor
   VAR f_logUtil
   VAR f_TRUE
   METHOD initFields_ThrustAIVisitor()
   METHOD jinit_ThrustAIVisitor_0()
   METHOD visit_1(l_anyType)
ENDCLASS

CREATE CLASS ThrustAIVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ThrustAIVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ThrustAIVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ThrustAIVisitor_jstatics
   RETURN Self

METHOD initFields_ThrustAIVisitor() CLASS ThrustAIVisitor
   ThrustAIVisitor_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_TRUE := BooleanFactory_jcls():getInstance_0():f_TRUE
   RETURN Self

    
METHOD jinit_ThrustAIVisitor_0() CLASS ThrustAIVisitor
   ::Visitor:jinit_Visitor_0()
   ::initFields_ThrustAIVisitor()
   RETURN Self

    
METHOD visit_1(l_anyType) CLASS ThrustAIVisitor
   LOCAL l_basicAI, jvcN75425, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_basicAI := l_anyType
            l_basicAI:processKeyAI_1( Canvas_jcls():f_UP )
        RECOVER USING jvcN75425
            IF ValType( jvcN75425 ) != "C"
                jvcN75425 := JR_Caught( jvcN75425 )
                IF JR_InstanceOf( jvcN75425, "Exception" )
                l_e := jvcN75425
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_VISIT, l_e )
                ELSE
                    Break( jvcN75425 )
                ENDIF
            ENDIF
        END SEQUENCE
        RETURN Self:f_TRUE



