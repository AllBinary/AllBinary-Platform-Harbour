// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include "hbclass.ch"

CREATE CLASS LimitCommandsVisitor INHERIT Visitor
   VAR f_isNotSmallDisplay INIT .F.
   METHOD initFields_LimitCommandsVisitor()
   METHOD jinit_LimitCommandsVisitor_0()
   METHOD visit_1(l_anyType)
ENDCLASS

CREATE CLASS LimitCommandsVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LimitCommandsVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LimitCommandsVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LimitCommandsVisitor_jstatics
   RETURN Self

METHOD initFields_LimitCommandsVisitor() CLASS LimitCommandsVisitor
   LimitCommandsVisitor_jcls()
   RETURN Self

    
METHOD jinit_LimitCommandsVisitor_0() CLASS LimitCommandsVisitor
   LOCAL l_displayInfo
   ::Visitor:jinit_Visitor_0()
   ::initFields_LimitCommandsVisitor()
        l_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
        Self:f_isNotSmallDisplay := ( (( l_displayInfo:isPortrait_0() .AND. ( l_displayInfo:getLastHeight_0() > ScreenInfo_jcls():getInstance_0():f_SMALL_WIDTH ) )) .OR. (( ( ! l_displayInfo:isPortrait_0() ) .AND. ( l_displayInfo:getLastHeight_0() > ScreenInfo_jcls():getInstance_0():f_SMALL_HEIGHT ) )) )
   RETURN Self

    
METHOD visit_1(l_anyType) CLASS LimitCommandsVisitor
   LOCAL l_command, l_booleanFactory
        l_command := l_anyType
        l_booleanFactory := BooleanFactory_jcls():getInstance_0()
        IF ( ( ( Self:f_isNotSmallDisplay .OR. ( l_command:getPriority_0() == 1 ) ) .OR. ( JR_Eq( l_command, GameCommandsFactory_jcls():getInstance_0():f_EXIT_COMMAND ) ) ) .OR. ( JR_Eq( l_command, GameCommandsFactory_jcls():getInstance_0():f_EXIT_WITHOUT_PROGRESS_COMMAND ) ) )
            RETURN l_booleanFactory:f_TRUE
        ELSE
            RETURN l_booleanFactory:f_FALSE
        ENDIF
    RETURN NIL



