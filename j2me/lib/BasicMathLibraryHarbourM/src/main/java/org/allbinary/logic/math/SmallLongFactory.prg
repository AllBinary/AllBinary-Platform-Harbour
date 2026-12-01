// Generated Code Do Not Modify
// package org.allbinary.logic.math
#include "hbclass.ch"

CREATE CLASS SmallLongFactory INHERIT JObject
   VAR f_NEGATIVE_MAX INIT 0
   VAR f_POSITIVE_MAX INIT 0
   VAR f_INTEGER_ARRAY
   VAR f_STRING_ARRAY
   VAR f_MIN INIT 0
   VAR f_lastMin INIT 0
   VAR f_lastNegativeMin INIT 0
   METHOD initFields_SmallLongFactory()
   METHOD initWithRange_2(l_value, l_negativeValue)
   METHOD init_0()
   METHOD jinit_SmallLongFactory_0()
   METHOD getInstanceNoThrow_1(l_index)
   METHOD getString_1(l_index)
ENDCLASS

CREATE CLASS SmallLongFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SmallLongFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SmallLongFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SmallLongFactory_jstatics
    ::f_instance := SmallLongFactory():jinit_SmallLongFactory_0()
   RETURN Self

METHOD initFields_SmallLongFactory() CLASS SmallLongFactory
   SmallLongFactory_jcls()
    ::f_NEGATIVE_MAX := 500
    ::f_POSITIVE_MAX := 0x2D1
    ::f_INTEGER_ARRAY := JR_NewArray( JR_I32( Self:f_NEGATIVE_MAX + Self:f_POSITIVE_MAX ), NIL )
    ::f_STRING_ARRAY := JR_NewArray( JR_I32( Self:f_NEGATIVE_MAX + Self:f_POSITIVE_MAX ), NIL )
    ::f_MIN := 0
    ::f_lastMin := 0
    ::f_lastNegativeMin := 0
   RETURN Self

    
METHOD getInstance_0() CLASS SmallLongFactory_jstatics
        RETURN SmallLongFactory_jcls():f_instance

    
METHOD initWithRange_2(l_value, l_negativeValue) CLASS SmallLongFactory
   LOCAL l_index, jvforN66459, jvforN66620
        l_index := JR_I32( l_value - 1 )
        jvforN66459 := .T.
        DO WHILE IIF( jvforN66459, ( jvforN66459 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= Self:f_lastMin ) )
            Self:f_INTEGER_ARRAY[ JR_I32( l_index + Self:f_NEGATIVE_MAX ) + 1 ] := l_index
        ENDDO
        l_index := JR_I32( l_negativeValue - 1 )
        jvforN66620 := .T.
        DO WHILE IIF( jvforN66620, ( jvforN66620 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= Self:f_lastNegativeMin ) )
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

    
METHOD init_0() CLASS SmallLongFactory
   LOCAL l_index, jvforN67081, jvforN67245
        IF ( Self:f_INTEGER_ARRAY[ 1 ] == NIL )
            IF ( ( Self:f_lastMin < Self:f_POSITIVE_MAX ) .OR. ( Self:f_lastNegativeMin < Self:f_NEGATIVE_MAX ) )
                l_index := JR_I32( Self:f_POSITIVE_MAX - 1 )
                jvforN67081 := .T.
                DO WHILE IIF( jvforN67081, ( jvforN67081 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= Self:f_lastMin ) )
                    Self:f_INTEGER_ARRAY[ JR_I32( l_index + Self:f_NEGATIVE_MAX ) + 1 ] := l_index
                ENDDO
                l_index := JR_I32( Self:f_NEGATIVE_MAX - 1 )
                jvforN67245 := .T.
                DO WHILE IIF( jvforN67245, ( jvforN67245 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= Self:f_lastNegativeMin ) )
                    Self:f_INTEGER_ARRAY[ l_index + 1 ] := JR_I32( - ( l_index ) )
                ENDDO
                Self:f_lastMin := Self:f_POSITIVE_MAX
                Self:f_lastNegativeMin := Self:f_NEGATIVE_MAX
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD jinit_SmallLongFactory_0() CLASS SmallLongFactory
   ::JObject:jinit_JObject_0()
   ::initFields_SmallLongFactory()
   RETURN Self

    
METHOD getInstanceNoThrow_1(l_index) CLASS SmallLongFactory
        IF ( JR_I64( l_index + Self:f_NEGATIVE_MAX ) > JR_I32( Len( Self:f_INTEGER_ARRAY ) - 1 ) )
            RETURN Self:f_INTEGER_ARRAY[ JR_I32( JR_I32( - ( 1 ) ) + Self:f_NEGATIVE_MAX ) + 1 ]
        ENDIF
        RETURN Self:f_INTEGER_ARRAY[ JR_I32( (JR_I32( l_index )) + Self:f_NEGATIVE_MAX ) + 1 ]

    
METHOD getString_1(l_index) CLASS SmallLongFactory
   LOCAL l_i
        l_i := JR_I32( l_index + Self:f_NEGATIVE_MAX )
        IF ( Self:f_STRING_ARRAY[ l_i + 1 ] == NIL )
            Self:f_STRING_ARRAY[ l_i + 1 ] := Self:f_INTEGER_ARRAY[ l_i + 1 ]:toString_0()
        ENDIF
        RETURN Self:f_STRING_ARRAY[ l_i + 1 ]



