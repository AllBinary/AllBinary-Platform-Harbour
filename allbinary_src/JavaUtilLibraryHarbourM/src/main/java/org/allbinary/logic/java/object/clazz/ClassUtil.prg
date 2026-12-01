// Generated Code Do Not Modify
// package org.allbinary.logic.java.anyType.clazz
#include "hbclass.ch"

CREATE CLASS ClassUtil INHERIT JObject
   METHOD initFields_ClassUtil()
   METHOD jinit_ClassUtil_0()
ENDCLASS

CREATE CLASS ClassUtil_jstatics
   METHOD jclinit()
   METHOD viewAll_2_Any_String(l_anyType, l_lineBreak)
   METHOD viewAll_2_Class_String(l_myClass, l_lineBreak)
   METHOD viewAll_2(a1, a2)
ENDCLASS

FUNCTION ClassUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ClassUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ClassUtil_jstatics
   RETURN Self

METHOD initFields_ClassUtil() CLASS ClassUtil
   ClassUtil_jcls()
   RETURN Self

    
METHOD jinit_ClassUtil_0() CLASS ClassUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ClassUtil()
   RETURN Self

    
METHOD viewAll_2_Any_String(l_anyType, l_lineBreak) CLASS ClassUtil_jstatics
        IF ( l_anyType != NIL )
            RETURN ClassUtil_jcls():viewAll_2( JR_GetClass( l_anyType ), l_lineBreak )
        ELSE
            RETURN e"Object Null"
        ENDIF
    RETURN NIL

    
METHOD viewAll_2_Class_String(l_myClass, l_lineBreak) CLASS ClassUtil_jstatics
   LOCAL l_stringBuffer, l_classes, l_index, jvforN67268
        IF ( l_myClass != NIL )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_classes := l_myClass:getClasses_0()
            l_stringBuffer:append_1( l_lineBreak )
            l_stringBuffer:append_1( e"Class: " )
            l_stringBuffer:append_1( l_myClass:getName_0() )
            l_stringBuffer:append_1( e" uses " )
            l_stringBuffer:appendint_1( Len( l_classes ) )
            l_stringBuffer:append_1( e" other classes" )
            l_stringBuffer:append_1( l_lineBreak )
            l_stringBuffer:append_1( l_lineBreak )
            l_stringBuffer:append_1( e"Classes: " )
            l_stringBuffer:append_1( l_lineBreak )
            l_index := 0
            jvforN67268 := .T.
            DO WHILE IIF( jvforN67268, ( jvforN67268 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_classes ) ) )
                l_stringBuffer:append_1( e"Class: " )
                l_stringBuffer:append_1( l_classes[ l_index + 1 ]:getName_0() )
                l_stringBuffer:append_1( l_lineBreak )
            ENDDO
            l_stringBuffer:append_1( InterfaceUtil_jcls():viewAll_2( l_myClass, l_lineBreak ) )
            l_stringBuffer:append_1( l_lineBreak )
            l_stringBuffer:append_1( ConstructorUtil_jcls():viewAll_2( l_myClass, l_lineBreak ) )
            l_stringBuffer:append_1( l_lineBreak )
            l_stringBuffer:append_1( MethodUtil_jcls():viewAll_2( l_myClass, l_lineBreak ) )
            RETURN l_stringBuffer:toString_0()
        ELSE
            RETURN e"Class Null"
        ENDIF
    RETURN NIL


METHOD viewAll_2(a1, a2) CLASS ClassUtil_jstatics
    IF JR_IsA(a1, "Class") .AND. JR_IsStr(a2)
        RETURN ::viewAll_2_Class_String(a1, a2)
    ENDIF
    IF JR_IsStr(a2)
        RETURN ::viewAll_2_Any_String(a1, a2)
    ENDIF
    RETURN ::viewAll_2_Class_String(a1, a2)


