// Generated Code Do Not Modify
// package org.allbinary.logic.math
#include "hbclass.ch"

CREATE CLASS SmallIntegerSingletonFactory INHERIT JObject
   VAR f_NEGATIVE_MAX INIT 0
   VAR f_POSITIVE_MAX INIT 0
   VAR f_INTEGER_ARRAY
   VAR f_STRING_ARRAY
   VAR f_MIN INIT 0
   VAR f_lastMin INIT 0
   VAR f_lastNegativeMin INIT 0
   MESSAGE initFields_SmallIntegerSingletonFactory METHOD jm1()
   METHOD getMin_0()
   METHOD getMinAllowed_0()
   METHOD initWithRange_2(l_value, l_negativeValue)
   METHOD init_0()
   MESSAGE jinit_SmallIntegerSingletonFactory_0 METHOD jm2()
   METHOD getAt_1(l_index)
   METHOD getAtNoThrow_1(l_index)
   METHOD createInstance_1(l_index)
   METHOD getString_1(l_index)
ENDCLASS

CREATE CLASS SmallIntegerSingletonFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SmallIntegerSingletonFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SmallIntegerSingletonFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SmallIntegerSingletonFactory_jstatics
    ::f_instance := SmallIntegerSingletonFactory():jinit_SmallIntegerSingletonFactory_0()
   RETURN Self

METHOD jm1() CLASS SmallIntegerSingletonFactory
   SmallIntegerSingletonFactory_jcls()
    ::f_NEGATIVE_MAX := 500
    ::f_POSITIVE_MAX := 0x2D1
    ::f_INTEGER_ARRAY := JR_NewArray( JR_I32( Self:f_NEGATIVE_MAX + Self:f_POSITIVE_MAX ), NIL )
    ::f_STRING_ARRAY := JR_NewArray( JR_I32( Self:f_NEGATIVE_MAX + Self:f_POSITIVE_MAX ), NIL )
    ::f_MIN := 0
    ::f_lastMin := 0
    ::f_lastNegativeMin := 0
   RETURN Self

    
METHOD getInstance_0() CLASS SmallIntegerSingletonFactory_jstatics
        RETURN SmallIntegerSingletonFactory_jcls():f_instance

    
METHOD getMin_0() CLASS SmallIntegerSingletonFactory
   LOCAL l_minAllowed, l_logUtil
        l_minAllowed := ::getMinAllowed_0()
        IF ( Self:f_MIN <= l_minAllowed )
            IF J2MEUtil_jcls():isJ2ME_0()
            ELSEIF AndroidUtil_jcls():isAndroid_0()
                l_logUtil := LogUtil_jcls():getInstance_0()
                l_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Android InputFactory was initialized before GameMidlet: " ):appendint_1( Self:f_MIN ):toString_0(), Self, e"getMin" )
                ::initWithRange_2( 0x291, 6 )
            ELSE
                l_logUtil := LogUtil_jcls():getInstance_0()
                l_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"InputFactory was initialized before GameMidlet or KeyFactoryInitializer - Currently this is occurs on JS build by TouchMotionGestureFactory constructor: " ):appendint_1( Self:f_MIN ):toString_0(), Self, e"getMin" )
                ::initWithRange_2( 0x2D0, 6 )
            ENDIF
        ENDIF
        IF ( Self:f_MIN <= l_minAllowed )
            l_logUtil := LogUtil_jcls():getInstance_0()
            l_logUtil:put_4( e"This means you loaded the InputFactory before determining the platform input size requirements.", Self, e"getMin", Exception():jinit_Exception_0() )
        ENDIF
        RETURN Self:f_MIN

    
METHOD getMinAllowed_0() CLASS SmallIntegerSingletonFactory
        IF J2MEUtil_jcls():isJ2ME_0()
            RETURN 0
        ELSE
            IF AndroidUtil_jcls():isAndroid_0()
                RETURN 0x101
            ELSE
                RETURN 23
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD initWithRange_2(l_value, l_negativeValue) CLASS SmallIntegerSingletonFactory
   LOCAL l_index, jvforN68473, jvforN68634
        l_index := JR_I32( l_value - 1 )
        jvforN68473 := .T.
        DO WHILE IIF( jvforN68473, ( jvforN68473 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= Self:f_lastMin ) )
            Self:f_INTEGER_ARRAY[ JR_I32( l_index + Self:f_NEGATIVE_MAX ) + 1 ] := l_index
        ENDDO
        l_index := JR_I32( l_negativeValue - 1 )
        jvforN68634 := .T.
        DO WHILE IIF( jvforN68634, ( jvforN68634 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= Self:f_lastNegativeMin ) )
            Self:f_INTEGER_ARRAY[ l_index + 1 ] := JR_I32( - ( l_index ) )
        ENDDO
        IF ( Self:f_lastMin < l_value )
            Self:f_lastMin := l_value
            Self:f_MIN := l_value
        ENDIF
        IF ( Self:f_lastNegativeMin < l_negativeValue )
            Self:f_lastNegativeMin := l_negativeValue
        ENDIF
    RETURN NIL

    
METHOD init_0() CLASS SmallIntegerSingletonFactory
   LOCAL l_index, jvforN69060, jvforN69224
        IF ( ( Self:f_lastMin < Self:f_POSITIVE_MAX ) .OR. ( Self:f_lastNegativeMin < Self:f_NEGATIVE_MAX ) )
            l_index := JR_I32( Self:f_POSITIVE_MAX - 1 )
            jvforN69060 := .T.
            DO WHILE IIF( jvforN69060, ( jvforN69060 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= Self:f_lastMin ) )
                Self:f_INTEGER_ARRAY[ JR_I32( l_index + Self:f_NEGATIVE_MAX ) + 1 ] := l_index
            ENDDO
            l_index := JR_I32( Self:f_NEGATIVE_MAX - 1 )
            jvforN69224 := .T.
            DO WHILE IIF( jvforN69224, ( jvforN69224 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= Self:f_lastNegativeMin ) )
                Self:f_INTEGER_ARRAY[ l_index + 1 ] := JR_I32( - ( l_index ) )
            ENDDO
            Self:f_lastMin := Self:f_POSITIVE_MAX
            Self:f_MIN := Self:f_lastMin
            Self:f_lastNegativeMin := Self:f_NEGATIVE_MAX
        ENDIF
    RETURN NIL

    
METHOD jm2() CLASS SmallIntegerSingletonFactory
   ::JObject:jinit_JObject_0()
   ::initFields_SmallIntegerSingletonFactory()
        ::initWithRange_2( 23, 0 )
   RETURN Self

    
METHOD getAt_1(l_index) CLASS SmallIntegerSingletonFactory
        RETURN Self:f_INTEGER_ARRAY[ JR_I32( l_index + Self:f_NEGATIVE_MAX ) + 1 ]

    
METHOD getAtNoThrow_1(l_index) CLASS SmallIntegerSingletonFactory
        IF ( JR_I32( l_index + Self:f_NEGATIVE_MAX ) > JR_I32( Len( Self:f_INTEGER_ARRAY ) - 1 ) )
            RETURN Self:f_INTEGER_ARRAY[ JR_I32( JR_I32( - ( 1 ) ) + Self:f_NEGATIVE_MAX ) + 1 ]
        ENDIF
        RETURN Self:f_INTEGER_ARRAY[ JR_I32( l_index + Self:f_NEGATIVE_MAX ) + 1 ]

    
METHOD createInstance_1(l_index) CLASS SmallIntegerSingletonFactory
   LOCAL l_integer
        l_integer := ::getAt_1( l_index )
        IF ( l_integer == NIL )
            l_integer := l_index
        ENDIF
        RETURN l_integer

    
METHOD getString_1(l_index) CLASS SmallIntegerSingletonFactory
   LOCAL l_i
        l_i := JR_I32( l_index + Self:f_NEGATIVE_MAX )
        IF ( Self:f_STRING_ARRAY[ l_i + 1 ] == NIL )
            Self:f_STRING_ARRAY[ l_i + 1 ] := Self:f_INTEGER_ARRAY[ l_i + 1 ]:toString_0()
        ENDIF
        RETURN Self:f_STRING_ARRAY[ l_i + 1 ]



