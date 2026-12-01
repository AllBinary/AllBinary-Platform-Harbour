// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS CancelTouchButtonInputFactory INHERIT JObject
   VAR f_cancelInputArray
   MESSAGE initFields_CancelTouchButtonInputFactory METHOD jm1()
   MESSAGE jinit_CancelTouchButtonInputFactory_0 METHOD jm2()
   METHOD getCancel_1(l_touchButtonInput)
ENDCLASS

CREATE CLASS CancelTouchButtonInputFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CancelTouchButtonInputFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CancelTouchButtonInputFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CancelTouchButtonInputFactory_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS CancelTouchButtonInputFactory
   CancelTouchButtonInputFactory_jcls()
    ::f_cancelInputArray := JR_NewArray( InputFactory_jcls():getInstance_0():f_MAX, NIL )
   RETURN Self

    
METHOD getInstance_0() CLASS CancelTouchButtonInputFactory_jstatics
        IF ( JR_Eq( CancelTouchButtonInputFactory_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            CancelTouchButtonInputFactory_jcls():f_instance := CancelTouchButtonInputFactory():jinit_CancelTouchButtonInputFactory_0()
        ENDIF
        RETURN CancelTouchButtonInputFactory_jcls():f_instance

    
METHOD jm2() CLASS CancelTouchButtonInputFactory
   LOCAL l_basicTouchInputFactory, l_index, jvforN67585
   ::JObject:jinit_JObject_0()
   ::initFields_CancelTouchButtonInputFactory()
        l_basicTouchInputFactory := BasicTouchInputFactory_jcls():getInstance_0()
        l_index := JR_I32( Len( Self:f_cancelInputArray ) - 1 )
        jvforN67585 := .T.
        DO WHILE IIF( jvforN67585, ( jvforN67585 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            Self:f_cancelInputArray[ l_index + 1 ] := l_basicTouchInputFactory:f_NONE
        ENDDO
        Self:f_cancelInputArray[ l_basicTouchInputFactory:f_UP:getSourceId_0() + 1 ] := l_basicTouchInputFactory:f_DOWN
        Self:f_cancelInputArray[ l_basicTouchInputFactory:f_DOWN:getSourceId_0() + 1 ] := l_basicTouchInputFactory:f_UP
        Self:f_cancelInputArray[ l_basicTouchInputFactory:f_LEFT:getSourceId_0() + 1 ] := l_basicTouchInputFactory:f_RIGHT
        Self:f_cancelInputArray[ l_basicTouchInputFactory:f_RIGHT:getSourceId_0() + 1 ] := l_basicTouchInputFactory:f_LEFT
   RETURN Self

    
METHOD getCancel_1(l_touchButtonInput) CLASS CancelTouchButtonInputFactory
        RETURN Self:f_cancelInputArray[ l_touchButtonInput:getSourceId_0() + 1 ]



