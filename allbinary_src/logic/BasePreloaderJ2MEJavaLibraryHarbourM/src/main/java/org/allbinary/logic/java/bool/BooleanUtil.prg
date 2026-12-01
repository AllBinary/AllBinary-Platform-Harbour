// Generated Code Do Not Modify
// package org.allbinary.logic.java.bool
#include "hbclass.ch"

CREATE CLASS BooleanUtil INHERIT JObject
   VAR f_tsUtil
   METHOD initFields_BooleanUtil()
   METHOD jinit_BooleanUtil_0()
   METHOD getFromString_1(l_booleanString)
   METHOD isStringBoolean_1(l_booleanString)
   METHOD toStringFromBooleanArray_1(l_booleanArray)
ENDCLASS

CREATE CLASS BooleanUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BooleanUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BooleanUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BooleanUtil_jstatics
    ::f_instance := BooleanUtil():jinit_BooleanUtil_0()
   RETURN Self

METHOD initFields_BooleanUtil() CLASS BooleanUtil
   BooleanUtil_jcls()
    ::f_tsUtil := TsUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS BooleanUtil_jstatics
        RETURN BooleanUtil_jcls():f_instance

    
METHOD jinit_BooleanUtil_0() CLASS BooleanUtil
   ::JObject:jinit_JObject_0()
   ::initFields_BooleanUtil()
   RETURN Self

    
METHOD getFromString_1(l_booleanString) CLASS BooleanUtil
   LOCAL l_stringValidationUtil, l_booleanFactory, l_booleanStringLowerCase
        l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
        l_booleanFactory := BooleanFactory_jcls():getInstance_0()
        IF l_stringValidationUtil:isEmpty_1( l_booleanString )
            RETURN .F.
        ENDIF
        l_booleanStringLowerCase := l_booleanString:toLowerCase_0()
        IF ( Self:f_tsUtil:compareTo_2( l_booleanStringLowerCase, l_booleanFactory:f_TRUE_STRING ) == 0 )
            RETURN .T.
        ELSEIF ( Self:f_tsUtil:compareTo_2( l_booleanStringLowerCase, l_booleanFactory:f_FALSE_STRING ) == 0 )
            RETURN .F.
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Invalid booleanString - Must be true or false" ) ) )
        ENDIF
    RETURN NIL

    
METHOD isStringBoolean_1(l_booleanString) CLASS BooleanUtil
   LOCAL l_booleanFactory, l_booleanStringLowerCase
        l_booleanFactory := BooleanFactory_jcls():getInstance_0()
        l_booleanStringLowerCase := l_booleanString:toLowerCase_0()
        IF ( ( l_booleanStringLowerCase:compareTo_1( l_booleanFactory:f_TRUE_STRING ) == 0 ) .OR. ( l_booleanStringLowerCase:compareTo_1( l_booleanFactory:f_FALSE_STRING ) == 0 ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD toStringFromBooleanArray_1(l_booleanArray) CLASS BooleanUtil
   LOCAL l_stringMaker, l_size, l_index, jvforN67545
        l_stringMaker := StringMaker():jinit_StringMaker_0()
        l_size := Len( l_booleanArray )
        l_index := 0
        jvforN67545 := .T.
        DO WHILE IIF( jvforN67545, ( jvforN67545 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_stringMaker:appendboolean_1( l_booleanArray[ l_index + 1 ] )
        ENDDO
        RETURN l_stringMaker:toString_0()



