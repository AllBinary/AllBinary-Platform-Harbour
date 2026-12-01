// Generated Code Do Not Modify
// package org.allbinary.logic.java.anyType
#include "hbclass.ch"

CREATE CLASS ConstructorUtil INHERIT JObject
   METHOD initFields_ConstructorUtil()
   METHOD jinit_ConstructorUtil_0()
ENDCLASS

CREATE CLASS ConstructorUtil_jstatics
   METHOD jclinit()
   METHOD viewAll_2(l_myClass, l_lineBreak)
   METHOD view_2(l_constructor, l_lineBreak)
ENDCLASS

FUNCTION ConstructorUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ConstructorUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ConstructorUtil_jstatics
   RETURN Self

METHOD initFields_ConstructorUtil() CLASS ConstructorUtil
   ConstructorUtil_jcls()
   RETURN Self

    
METHOD jinit_ConstructorUtil_0() CLASS ConstructorUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ConstructorUtil()
   RETURN Self

    
METHOD viewAll_2(l_myClass, l_lineBreak) CLASS ConstructorUtil_jstatics
   LOCAL l_stringBuffer, l_constructor, l_index, jvforN66848
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_constructor := l_myClass:getConstructors_0()
        l_stringBuffer:append_1( e"Constructors: " )
        l_stringBuffer:append_1( l_lineBreak )
        l_index := 0
        jvforN66848 := .T.
        DO WHILE IIF( jvforN66848, ( jvforN66848 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_constructor ) ) )
            l_stringBuffer:append_1( ConstructorUtil_jcls():view_2( l_constructor[ l_index + 1 ], l_lineBreak ) )
        ENDDO
        RETURN l_stringBuffer:toString_0()

    
METHOD view_2(l_constructor, l_lineBreak) CLASS ConstructorUtil_jstatics
   LOCAL l_commonSeps, l_stringBuffer, l_classes, l_index, jvforN67328
        IF ( l_constructor != NIL )
            l_commonSeps := CommonSeps_jcls():getInstance_0()
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( l_constructor:getName_0() )
            l_classes := l_constructor:getParameterTypes_0()
            l_index := 0
            jvforN67328 := .T.
            DO WHILE IIF( jvforN67328, ( jvforN67328 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_classes ) ) )
                l_stringBuffer:append_1( l_commonSeps:f_SPACE )
                l_stringBuffer:append_1( l_classes[ l_index + 1 ]:getName_0() )
                l_stringBuffer:append_1( l_commonSeps:f_COLON )
                l_stringBuffer:appendint_1( l_index )
            ENDDO
            l_stringBuffer:append_1( l_lineBreak )
            RETURN l_stringBuffer:toString_0()
        ELSE
            RETURN e"Constructor Null"
        ENDIF
    RETURN NIL



