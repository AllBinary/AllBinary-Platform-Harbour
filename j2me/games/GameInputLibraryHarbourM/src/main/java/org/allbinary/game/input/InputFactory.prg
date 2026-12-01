// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS InputFactory INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_KEY_CODE_LABEL
   VAR f_DEVICE_ID_LABEL
   VAR f_MAX INIT 0
   VAR f_inputIntegerArray
   VAR f_NO_INPUT
   METHOD initFields_InputFactory()
   METHOD jinit_InputFactory_0()
   METHOD add_2(l_id, l_input)
   METHOD getInstanceById_1(l_id)
ENDCLASS

CREATE CLASS InputFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION InputFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputFactory_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_InputFactory() CLASS InputFactory
   InputFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_KEY_CODE_LABEL := e"KeyCode: "
    ::f_DEVICE_ID_LABEL := e"DeviceId: "
    ::f_MAX := SmallIntegerSingletonFactory_jcls():getInstance_0():getMin_0()
    ::f_inputIntegerArray := JR_NewArray( Self:f_MAX, NIL )
    ::f_NO_INPUT := Input():jinit_Input_2( 0, Self:f_commonStrings:f_UNKNOWN )
   RETURN Self

    
METHOD getInstance_0() CLASS InputFactory_jstatics
        IF ( JR_Eq( InputFactory_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            InputFactory_jcls():f_instance := InputFactory():jinit_InputFactory_0()
        ENDIF
        RETURN InputFactory_jcls():f_instance

    
METHOD jinit_InputFactory_0() CLASS InputFactory
   LOCAL l_size, l_index, jvforN68493
   ::JObject:jinit_JObject_0()
   ::initFields_InputFactory()
        l_size := Len( Self:f_inputIntegerArray )
        l_index := 0
        jvforN68493 := .T.
        DO WHILE IIF( jvforN68493, ( jvforN68493 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            Self:f_inputIntegerArray[ l_index + 1 ] := Self:f_NO_INPUT
        ENDDO
   RETURN Self

    
METHOD add_2(l_id, l_input) CLASS InputFactory
        Self:f_inputIntegerArray[ l_id + 1 ] := l_input
    RETURN NIL

    
METHOD getInstanceById_1(l_id) CLASS InputFactory
        IF ( l_id < 0 )
            l_id := JR_I32( - ( l_id ) )
        ENDIF
        IF ( l_id > Len( Self:f_inputIntegerArray ) )
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Warning id: " ):appendint_1( l_id ):toString_0(), Self, Self:f_commonStrings:f_GET_INSTANCE )
            RETURN Self:f_NO_INPUT
        ENDIF
        RETURN Self:f_inputIntegerArray[ l_id + 1 ]



