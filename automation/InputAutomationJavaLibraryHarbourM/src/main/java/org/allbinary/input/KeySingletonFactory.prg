// Generated Code Do Not Modify
// package org.allbinary.input
#include "hbclass.ch"

CREATE CLASS KeySingletonFactory INHERIT JObject
   VAR f_logUtil
   METHOD initFields_KeySingletonFactory()
   METHOD jinit_KeySingletonFactory_0()
ENDCLASS

CREATE CLASS KeySingletonFactory_jstatics
   VAR f_keyStringHashtable
   VAR f_keyArray
   METHOD jclinit()
   METHOD getHashtable_0()
   METHOD getInstance_1(l_index)
   METHOD getArray_0()
ENDCLASS

FUNCTION KeySingletonFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeySingletonFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeySingletonFactory_jstatics
   LOCAL l_logUtil, l_commonStrings, l_STATIC_BLOCK, l_index, jvforN75857, l_keyAsString, jvcN75849, l_e
    ::f_keyStringHashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
    ::f_keyArray := { KeyEvent_jcls():f_VK_0, KeyEvent_jcls():f_VK_1, KeyEvent_jcls():f_VK_2, KeyEvent_jcls():f_VK_3, KeyEvent_jcls():f_VK_4, KeyEvent_jcls():f_VK_5, KeyEvent_jcls():f_VK_6, KeyEvent_jcls():f_VK_7, KeyEvent_jcls():f_VK_8, KeyEvent_jcls():f_VK_9, KeyEvent_jcls():f_VK_A, KeyEvent_jcls():f_VK_B, KeyEvent_jcls():f_VK_C, KeyEvent_jcls():f_VK_D, KeyEvent_jcls():f_VK_E, KeyEvent_jcls():f_VK_F, KeyEvent_jcls():f_VK_G, KeyEvent_jcls():f_VK_H, KeyEvent_jcls():f_VK_I, KeyEvent_jcls():f_VK_J, KeyEvent_jcls():f_VK_K, KeyEvent_jcls():f_VK_L, KeyEvent_jcls():f_VK_M, KeyEvent_jcls():f_VK_N, KeyEvent_jcls():f_VK_O, KeyEvent_jcls():f_VK_Q, KeyEvent_jcls():f_VK_R, KeyEvent_jcls():f_VK_S, KeyEvent_jcls():f_VK_T, KeyEvent_jcls():f_VK_U, KeyEvent_jcls():f_VK_V, KeyEvent_jcls():f_VK_W, KeyEvent_jcls():f_VK_X, KeyEvent_jcls():f_VK_Y, KeyEvent_jcls():f_VK_Z, KeyEvent_jcls():f_VK_NUMPAD0, KeyEvent_jcls():f_VK_NUMPAD1, KeyEvent_jcls():f_VK_NUMPAD2, KeyEvent_jcls():f_VK_NUMPAD3, KeyEvent_jcls():f_VK_NUMPAD4, KeyEvent_jcls():f_VK_NUMPAD5, KeyEvent_jcls():f_VK_NUMPAD6, KeyEvent_jcls():f_VK_NUMPAD7, KeyEvent_jcls():f_VK_NUMPAD8, KeyEvent_jcls():f_VK_NUMPAD9, KeyEvent_jcls():f_VK_NUM_LOCK, KeyEvent_jcls():f_VK_F1, KeyEvent_jcls():f_VK_F2, KeyEvent_jcls():f_VK_F3, KeyEvent_jcls():f_VK_F4, KeyEvent_jcls():f_VK_F5, KeyEvent_jcls():f_VK_F6, KeyEvent_jcls():f_VK_F7, KeyEvent_jcls():f_VK_F8, KeyEvent_jcls():f_VK_F9, KeyEvent_jcls():f_VK_F10, KeyEvent_jcls():f_VK_F11, KeyEvent_jcls():f_VK_F12, KeyEvent_jcls():f_VK_F13, KeyEvent_jcls():f_VK_F14, KeyEvent_jcls():f_VK_F15, KeyEvent_jcls():f_VK_F16, KeyEvent_jcls():f_VK_F17, KeyEvent_jcls():f_VK_F18, KeyEvent_jcls():f_VK_F19, KeyEvent_jcls():f_VK_F20, KeyEvent_jcls():f_VK_F21, KeyEvent_jcls():f_VK_F22, KeyEvent_jcls():f_VK_F23, KeyEvent_jcls():f_VK_F24, KeyEvent_jcls():f_VK_ACCEPT, KeyEvent_jcls():f_VK_ADD, KeyEvent_jcls():f_VK_AGAIN, KeyEvent_jcls():f_VK_ALL_CANDIDATES, KeyEvent_jcls():f_VK_ALPHANUMERIC, KeyEvent_jcls():f_VK_ALT, KeyEvent_jcls():f_VK_ALT_GRAPH, KeyEvent_jcls():f_VK_AMPERSAND, KeyEvent_jcls():f_VK_ASTERISK, KeyEvent_jcls():f_VK_AT, KeyEvent_jcls():f_VK_BACK_QUOTE, KeyEvent_jcls():f_VK_BACK_SLASH, KeyEvent_jcls():f_VK_BACK_SPACE, KeyEvent_jcls():f_VK_BEGIN, KeyEvent_jcls():f_VK_BRACELEFT, KeyEvent_jcls():f_VK_BRACERIGHT, KeyEvent_jcls():f_VK_CANCEL, KeyEvent_jcls():f_VK_CAPS_LOCK, KeyEvent_jcls():f_VK_CIRCUMFLEX, KeyEvent_jcls():f_VK_CLEAR, KeyEvent_jcls():f_VK_CLOSE_BRACKET, KeyEvent_jcls():f_VK_CODE_INPUT, KeyEvent_jcls():f_VK_COLON, KeyEvent_jcls():f_VK_COMMA, KeyEvent_jcls():f_VK_COMPOSE, KeyEvent_jcls():f_VK_CONTEXT_MENU, KeyEvent_jcls():f_VK_CONTROL, KeyEvent_jcls():f_VK_CONVERT, KeyEvent_jcls():f_VK_COPY, KeyEvent_jcls():f_VK_CUT, KeyEvent_jcls():f_VK_DEAD_ABOVEDOT, KeyEvent_jcls():f_VK_DEAD_ABOVERING, KeyEvent_jcls():f_VK_DEAD_ACUTE, KeyEvent_jcls():f_VK_DEAD_BREVE, KeyEvent_jcls():f_VK_DEAD_CARON, KeyEvent_jcls():f_VK_DEAD_CEDILLA, KeyEvent_jcls():f_VK_DEAD_CIRCUMFLEX, KeyEvent_jcls():f_VK_DEAD_DIAERESIS, KeyEvent_jcls():f_VK_DEAD_DOUBLEACUTE, KeyEvent_jcls():f_VK_DEAD_GRAVE, KeyEvent_jcls():f_VK_DEAD_IOTA, KeyEvent_jcls():f_VK_DEAD_MACRON, KeyEvent_jcls():f_VK_DEAD_OGONEK, KeyEvent_jcls():f_VK_DEAD_SEMIVOICED_SOUND, KeyEvent_jcls():f_VK_DEAD_TILDE, KeyEvent_jcls():f_VK_DEAD_VOICED_SOUND, KeyEvent_jcls():f_VK_DECIMAL, KeyEvent_jcls():f_VK_DELETE, KeyEvent_jcls():f_VK_DIVIDE, KeyEvent_jcls():f_VK_DOLLAR, KeyEvent_jcls():f_VK_DOWN, KeyEvent_jcls():f_VK_END, KeyEvent_jcls():f_VK_ENTER, KeyEvent_jcls():f_VK_EQUALS, KeyEvent_jcls():f_VK_ESCAPE, KeyEvent_jcls():f_VK_EURO_SIGN, KeyEvent_jcls():f_VK_EXCLAMATION_MARK, KeyEvent_jcls():f_VK_FINAL, KeyEvent_jcls():f_VK_FIND, KeyEvent_jcls():f_VK_FULL_WIDTH, KeyEvent_jcls():f_VK_GREATER, KeyEvent_jcls():f_VK_HALF_WIDTH, KeyEvent_jcls():f_VK_HELP, KeyEvent_jcls():f_VK_HIRAGANA, KeyEvent_jcls():f_VK_HOME, KeyEvent_jcls():f_VK_INPUT_METHOD_ON_OFF, KeyEvent_jcls():f_VK_INSERT, KeyEvent_jcls():f_VK_INVERTED_EXCLAMATION_MARK, KeyEvent_jcls():f_VK_JAPANESE_HIRAGANA, KeyEvent_jcls():f_VK_JAPANESE_KATAKANA, KeyEvent_jcls():f_VK_JAPANESE_ROMAN, KeyEvent_jcls():f_VK_KANA, KeyEvent_jcls():f_VK_KANA_LOCK, KeyEvent_jcls():f_VK_KANJI, KeyEvent_jcls():f_VK_KATAKANA, KeyEvent_jcls():f_VK_KP_DOWN, KeyEvent_jcls():f_VK_KP_LEFT, KeyEvent_jcls():f_VK_KP_RIGHT, KeyEvent_jcls():f_VK_KP_UP, KeyEvent_jcls():f_VK_LEFT, KeyEvent_jcls():f_VK_LEFT_PARENTHESIS, KeyEvent_jcls():f_VK_LESS, KeyEvent_jcls():f_VK_META, KeyEvent_jcls():f_VK_MINUS, KeyEvent_jcls():f_VK_MODECHANGE, KeyEvent_jcls():f_VK_MULTIPLY, KeyEvent_jcls():f_VK_NONCONVERT, KeyEvent_jcls():f_VK_NUMBER_SIGN, KeyEvent_jcls():f_VK_OPEN_BRACKET, KeyEvent_jcls():f_VK_PAGE_DOWN, KeyEvent_jcls():f_VK_PAGE_UP, KeyEvent_jcls():f_VK_PASTE, KeyEvent_jcls():f_VK_PAUSE, KeyEvent_jcls():f_VK_PERIOD, KeyEvent_jcls():f_VK_PLUS, KeyEvent_jcls():f_VK_PREVIOUS_CANDIDATE, KeyEvent_jcls():f_VK_PRINTSCREEN, KeyEvent_jcls():f_VK_PROPS, KeyEvent_jcls():f_VK_QUOTE, KeyEvent_jcls():f_VK_QUOTEDBL, KeyEvent_jcls():f_VK_RIGHT, KeyEvent_jcls():f_VK_RIGHT_PARENTHESIS, KeyEvent_jcls():f_VK_SCROLL_LOCK, KeyEvent_jcls():f_VK_SEMICOLON, KeyEvent_jcls():f_VK_SEPARATER, KeyEvent_jcls():f_VK_SEPARATOR, KeyEvent_jcls():f_VK_SHIFT, KeyEvent_jcls():f_VK_SLASH, KeyEvent_jcls():f_VK_SPACE, KeyEvent_jcls():f_VK_STOP, KeyEvent_jcls():f_VK_SUBTRACT, KeyEvent_jcls():f_VK_TAB, KeyEvent_jcls():f_VK_UNDEFINED, KeyEvent_jcls():f_VK_UNDERSCORE, KeyEvent_jcls():f_VK_UNDO, KeyEvent_jcls():f_VK_UP, KeyEvent_jcls():f_VK_WINDOWS }
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_STATIC_BLOCK := e"Static Block"
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_index := 0
            jvforN75857 := .T.
            DO WHILE IIF( jvforN75857, ( jvforN75857 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( KeySingletonFactory_jcls():f_keyArray ) ) )
                l_keyAsString := KeyEvent_jcls():getKeyText_1( KeySingletonFactory_jcls():f_keyArray[ l_index + 1 ] )
                KeySingletonFactory_jcls():f_keyStringHashtable:put_2( l_keyAsString, KeySingletonFactory_jcls():f_keyArray[ l_index + 1 ] )
            ENDDO
        RECOVER USING jvcN75849
            IF ValType( jvcN75849 ) != "C"
                jvcN75849 := JR_Caught( jvcN75849 )
                IF JR_InstanceOf( jvcN75849, "Exception" )
                l_e := jvcN75849
            l_logUtil:put_4( l_commonStrings:f_EXCEPTION, e"KeySingleFactory", l_STATIC_BLOCK, l_e )
                ELSE
                    Break( jvcN75849 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

METHOD initFields_KeySingletonFactory() CLASS KeySingletonFactory
   KeySingletonFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
    
METHOD jinit_KeySingletonFactory_0() CLASS KeySingletonFactory
   ::JObject:jinit_JObject_0()
   ::initFields_KeySingletonFactory()
   RETURN Self

    
METHOD getHashtable_0() CLASS KeySingletonFactory_jstatics
        RETURN KeySingletonFactory_jcls():f_keyStringHashtable

    
METHOD getInstance_1(l_index) CLASS KeySingletonFactory_jstatics
        RETURN Integer_jcls():valueOf_1( l_index )

    
METHOD getArray_0() CLASS KeySingletonFactory_jstatics
        RETURN KeySingletonFactory_jcls():f_keyArray



