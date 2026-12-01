// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.crypt
#include "hbclass.ch"

CREATE CLASS DatabaseEncoder INHERIT JObject
   METHOD initFields_DatabaseEncoder()
   METHOD jinit_DatabaseEncoder_0()
ENDCLASS

CREATE CLASS DatabaseEncoder_jstatics
   METHOD jclinit()
   METHOD encode_1(l_value)
   METHOD decode_1(l_value)
ENDCLASS

FUNCTION DatabaseEncoder_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DatabaseEncoder_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DatabaseEncoder_jstatics
   RETURN Self

METHOD initFields_DatabaseEncoder() CLASS DatabaseEncoder
   DatabaseEncoder_jcls()
   RETURN Self

    
METHOD jinit_DatabaseEncoder_0() CLASS DatabaseEncoder
   ::JObject:jinit_JObject_0()
   ::initFields_DatabaseEncoder()
   RETURN Self

    
METHOD encode_1(l_value) CLASS DatabaseEncoder_jstatics
   LOCAL l_array, l_stringBuffer, l_index, jvforN67947, jvrv, jvx := "", jvcN67857, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_array := l_value
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_index := 0
            jvforN67947 := .T.
            DO WHILE IIF( jvforN67947, ( jvforN67947 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_array ) ) )
                l_stringBuffer:append_1( l_array[ l_index + 1 ]:toString_0() )
                IF ( l_index < JR_I32( Len( l_array ) - 1 ) )
                    l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
                ENDIF
            ENDDO
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN67857
            IF ValType( jvcN67857 ) != "C"
                jvcN67857 := JR_Caught( jvcN67857 )
                IF JR_InstanceOf( jvcN67857, "Exception" )
                l_e := jvcN67857
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            PreLogUtil_jcls():putOE_4( l_commonStrings:f_EXCEPTION, e"DatabaseEncoder", e"decode", l_e )
            RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING
                ELSE
                    Break( jvcN67857 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD decode_1(l_value) CLASS DatabaseEncoder_jstatics
   LOCAL l_tokenizer, l_vector, l_size, l_decode, l_byteOfData, l_index, jvforN68731, jvrv, jvx := "", jvcN68442, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_tokenizer := Tokenizer():jinit_Tokenizer_1( CommonSeps_jcls():getInstance_0():f_SPACE )
            l_vector := l_tokenizer:getTokensFromString_2( l_value, BasicArrayListD():jinit_BasicArrayListD_0() )
            l_size := l_vector:size_0()
            l_decode := JR_NewArray( l_size, 0 )
            l_byteOfData := NIL
            l_index := 0
            jvforN68731 := .T.
            DO WHILE IIF( jvforN68731, ( jvforN68731 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_byteOfData := l_vector:f_objectArray[ l_index + 1 ]
                l_decode[ l_index + 1 ] := Byte_jcls():parseByte_1( l_byteOfData )
            ENDDO
            jvrv := l_decode
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68442
            IF ValType( jvcN68442 ) != "C"
                jvcN68442 := JR_Caught( jvcN68442 )
                IF JR_InstanceOf( jvcN68442, "Exception" )
                l_e := jvcN68442
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            PreLogUtil_jcls():putSE_4( l_commonStrings:f_EXCEPTION, e"DatabaseEncoder", e"decode", l_e )
            RETURN NullUtil_jcls():getInstance_0():f_NULL_BYTE_ARRAY
                ELSE
                    Break( jvcN68442 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



