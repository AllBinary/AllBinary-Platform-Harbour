// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS LastKeyAIVisitor INHERIT Visitor
   VAR f_logUtil
   VAR f_TRUE
   METHOD initFields_LastKeyAIVisitor()
   METHOD jinit_LastKeyAIVisitor_0()
   METHOD visit_1(l_anyType)
ENDCLASS

CREATE CLASS LastKeyAIVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LastKeyAIVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LastKeyAIVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LastKeyAIVisitor_jstatics
   RETURN Self

METHOD initFields_LastKeyAIVisitor() CLASS LastKeyAIVisitor
   LastKeyAIVisitor_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_TRUE := BooleanFactory_jcls():getInstance_0():f_TRUE
   RETURN Self

    
METHOD jinit_LastKeyAIVisitor_0() CLASS LastKeyAIVisitor
   ::Visitor:jinit_Visitor_0()
   ::initFields_LastKeyAIVisitor()
   RETURN Self

    
METHOD visit_1(l_anyType) CLASS LastKeyAIVisitor
   LOCAL l_basicAI, l_key, jvcN68929, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_basicAI := l_anyType
            l_key := l_basicAI:getLastKey_0()
            IF ( l_key != JR_I32( - ( 1 ) ) )
                l_basicAI:processKeyAI_1( l_key )
            ENDIF
        RECOVER USING jvcN68929
            IF ValType( jvcN68929 ) != "C"
                jvcN68929 := JR_Caught( jvcN68929 )
                IF JR_InstanceOf( jvcN68929, "Exception" )
                l_e := jvcN68929
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_VISIT, l_e )
                ELSE
                    Break( jvcN68929 )
                ENDIF
            ENDIF
        END SEQUENCE
        RETURN Self:f_TRUE



