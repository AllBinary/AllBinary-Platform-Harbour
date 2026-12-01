// Generated Code Do Not Modify
// package org.allbinary.input
#include "hbclass.ch"

CREATE CLASS KeyUtil INHERIT JObject
   METHOD initFields_KeyUtil()
   METHOD jinit_KeyUtil_0()
ENDCLASS

CREATE CLASS KeyUtil_jstatics
   METHOD jclinit()
   METHOD isNormallyDisplayed_1(l_keyCode)
ENDCLASS

FUNCTION KeyUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeyUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeyUtil_jstatics
   RETURN Self

METHOD initFields_KeyUtil() CLASS KeyUtil
   KeyUtil_jcls()
   RETURN Self

    
METHOD jinit_KeyUtil_0() CLASS KeyUtil
   ::JObject:jinit_JObject_0()
   ::initFields_KeyUtil()
   RETURN Self

    
METHOD isNormallyDisplayed_1(l_keyCode) CLASS KeyUtil_jstatics
   LOCAL jvswN69709, jvsfN69709, jvsdN69709
        jvswN69709 := l_keyCode
        jvsfN69709 := .F.
        jvsdN69709 := ! ( ( jvswN69709 == KeyEvent_jcls():f_VK_SPACE ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_COMMA ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_MINUS ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_PERIOD ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_SLASH ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_0 ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_1 ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_2 ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_3 ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_4 ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_5 ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_6 ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_7 ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_8 ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_9 ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_SEMICOLON ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_EQUALS ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_A ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_B ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_C ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_D ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_E ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_F ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_G ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_H ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_I ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_J ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_K ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_L ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_M ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_N ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_O ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_P ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_Q ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_R ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_S ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_T ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_U ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_V ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_W ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_X ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_Y ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_Z ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_OPEN_BRACKET ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_BACK_SLASH ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_CLOSE_BRACKET ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_NUMPAD0 ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_NUMPAD1 ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_NUMPAD2 ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_NUMPAD3 ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_NUMPAD4 ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_NUMPAD5 ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_NUMPAD6 ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_NUMPAD7 ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_NUMPAD8 ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_NUMPAD9 ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_MULTIPLY ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_ADD ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_SEPARATER ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_SUBTRACT ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_DECIMAL ) .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_DIVIDE ) )
        DO WHILE .T.
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_SPACE )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_COMMA )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_MINUS )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_PERIOD )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_SLASH )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_0 )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_1 )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_2 )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_3 )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_4 )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_5 )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_6 )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_7 )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_8 )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_9 )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_SEMICOLON )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_EQUALS )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_A )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_B )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_C )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_D )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_E )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_F )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_G )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_H )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_I )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_J )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_K )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_L )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_M )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_N )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_O )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_P )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_Q )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_R )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_S )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_T )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_U )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_V )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_W )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_X )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_Y )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_Z )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_OPEN_BRACKET )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_BACK_SLASH )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_CLOSE_BRACKET )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_NUMPAD0 )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_NUMPAD1 )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_NUMPAD2 )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_NUMPAD3 )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_NUMPAD4 )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_NUMPAD5 )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_NUMPAD6 )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_NUMPAD7 )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_NUMPAD8 )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_NUMPAD9 )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_MULTIPLY )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_ADD )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_SEPARATER )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_SUBTRACT )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_DECIMAL )
            jvsfN69709 := .T.
        ENDIF
        IF jvsfN69709 .OR. ( jvswN69709 == KeyEvent_jcls():f_VK_DIVIDE )
            jvsfN69709 := .T.
                RETURN .T.
        ENDIF
        IF jvsfN69709 .OR. jvsdN69709
            jvsfN69709 := .T.
                RETURN .F.
        ENDIF
        EXIT
        ENDDO
    RETURN NIL



