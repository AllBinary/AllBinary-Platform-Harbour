// Generated Code Do Not Modify
// package org.allbinary.logic.java.anyType
#include "hbclass.ch"

CREATE CLASS InterfaceUtil INHERIT JObject
   METHOD initFields_InterfaceUtil()
   METHOD jinit_InterfaceUtil_0()
ENDCLASS

CREATE CLASS InterfaceUtil_jstatics
   METHOD jclinit()
   METHOD viewAll_2(l_myClass, l_lineBreak)
   METHOD getClass_2(l_interfaceName, l_interfaces)
   METHOD isImplemented_2_Class_Any(l_clazz, l_anyType)
   METHOD isImplemented_2_String_Any(l_className, l_anyType)
   METHOD isImplementedView_2(l_clazz, l_anyType)
   METHOD isImplemented_2(a1, a2)
ENDCLASS

FUNCTION InterfaceUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InterfaceUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InterfaceUtil_jstatics
   RETURN Self

METHOD initFields_InterfaceUtil() CLASS InterfaceUtil
   InterfaceUtil_jcls()
   RETURN Self

    
METHOD jinit_InterfaceUtil_0() CLASS InterfaceUtil
   ::JObject:jinit_JObject_0()
   ::initFields_InterfaceUtil()
   RETURN Self

    
METHOD viewAll_2(l_myClass, l_lineBreak) CLASS InterfaceUtil_jstatics
   LOCAL l_stringBuffer, l_interfaces, l_index, jvforN66872
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_interfaces := l_myClass:getInterfaces_0()
        l_stringBuffer:append_1( l_lineBreak )
        l_stringBuffer:append_1( e"Interfaces: " )
        l_stringBuffer:append_1( l_lineBreak )
        l_index := 0
        jvforN66872 := .T.
        DO WHILE IIF( jvforN66872, ( jvforN66872 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_interfaces ) ) )
            l_stringBuffer:append_1( e"Interface: " )
            l_stringBuffer:append_1( l_interfaces[ l_index + 1 ]:getName_0() )
            l_stringBuffer:append_1( l_lineBreak )
        ENDDO
        RETURN l_stringBuffer:toString_0()

    
METHOD getClass_2(l_interfaceName, l_interfaces) CLASS InterfaceUtil_jstatics
   LOCAL l_index, jvforN67244
        IF ( ( ( l_interfaceName != NIL ) .AND. ( l_interfaces != NIL ) ) .AND. ( Len( l_interfaces ) > 0 ) )
            l_index := 0
            jvforN67244 := .T.
            DO WHILE IIF( jvforN67244, ( jvforN67244 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_interfaces ) ) )
                IF ( l_interfaces[ l_index + 1 ]:getName_0():indexOf_1( l_interfaceName ) >= 0 )
                    RETURN l_interfaces[ l_index + 1 ]
                ENDIF
            ENDDO
        ENDIF
        RETURN NIL

    
METHOD isImplemented_2_Class_Any(l_clazz, l_anyType) CLASS InterfaceUtil_jstatics
   LOCAL l_classes, l_index, jvforN67574
        l_classes := JR_GetClass( l_anyType ):getInterfaces_0()
        l_index := 0
        jvforN67574 := .T.
        DO WHILE IIF( jvforN67574, ( jvforN67574 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_classes ) ) )
            IF ( l_clazz:getName_0():compareTo_1( l_classes[ l_index + 1 ]:getName_0() ) == 0 )
                RETURN .T.
            ENDIF
        ENDDO
        RETURN .F.

    
METHOD isImplemented_2_String_Any(l_className, l_anyType) CLASS InterfaceUtil_jstatics
   LOCAL l_classes, l_index, jvforN67864
        l_classes := JR_GetClass( l_anyType ):getInterfaces_0()
        l_index := 0
        jvforN67864 := .T.
        DO WHILE IIF( jvforN67864, ( jvforN67864 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_classes ) ) )
            IF ( l_classes[ l_index + 1 ]:getName_0():indexOf_1( l_className ) == 0 )
                RETURN .T.
            ENDIF
        ENDDO
        RETURN .F.

    
METHOD isImplementedView_2(l_clazz, l_anyType) CLASS InterfaceUtil_jstatics
   LOCAL l_stringBuffer, l_classes, l_index, jvforN68219
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_classes := JR_GetClass( l_anyType ):getInterfaces_0()
        l_stringBuffer:append_1( e"isImplementedView: \n" )
        l_index := 0
        jvforN68219 := .T.
        DO WHILE IIF( jvforN68219, ( jvforN68219 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_classes ) ) )
            l_stringBuffer:append_1( l_clazz:getName_0() )
            l_stringBuffer:append_1( e" should be = " )
            l_stringBuffer:append_1( l_classes[ l_index + 1 ]:getName_0() )
            l_stringBuffer:append_1( l_classes[ l_index + 1 ]:getName_0() )
            l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_NEW_LINE )
        ENDDO
        RETURN l_stringBuffer:toString_0()


METHOD isImplemented_2(a1, a2) CLASS InterfaceUtil_jstatics
    IF JR_IsStr(a1)
        RETURN ::isImplemented_2_String_Any(a1, a2)
    ENDIF
    IF JR_IsA(a1, "Class")
        RETURN ::isImplemented_2_Class_Any(a1, a2)
    ENDIF
    RETURN ::isImplemented_2_String_Any(a1, a2)


