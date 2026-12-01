// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS InputPersistance INHERIT BasicPersitance
   VAR f_tsUtil
   VAR f_hashtableUtil
   METHOD initFields_InputPersistance()
   METHOD jinit_InputPersistance_1(l_name)
   METHOD loadAll_1(l_abeClientInformation)
   METHOD save_2(l_abeClientInformation, l_hashtable)
ENDCLASS

CREATE CLASS InputPersistance_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputPersistance_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputPersistance_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputPersistance_jstatics
   RETURN Self

METHOD initFields_InputPersistance() CLASS InputPersistance
   InputPersistance_jcls()
    ::f_tsUtil := TsUtil_jcls():getInstance_0()
    ::f_hashtableUtil := HashtableUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_InputPersistance_1(l_name) CLASS InputPersistance
        ::BasicPersitance:jinit_BasicPersitance_1( l_name )
        ::initFields_InputPersistance()
   RETURN Self

    
METHOD loadAll_1(l_abeClientInformation) CLASS InputPersistance
   LOCAL l_recordStore, l_recordEnum, l_gameActionInputId, l_inputId, l_gameActionInput, l_input, l_hashtable, l_gameKeyFactory, l_stringBuffer, l_inputFactory, l_smallIntegerSingletonFactory, l_stdUtil, l_recordAsBytes, l_byteArrayInputStream, l_inputStream, l_id, l_value, l_gameActionInputIdAsString, jvcN72854, l_e
        l_recordStore := NullRecordStore_jcls():f_NULL_RECORD_STORE
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_recordStore := RecordStore_jcls():openRecordStore_2( ::getRecordId_1( l_abeClientInformation ), .T. )
            l_recordEnum := l_recordStore:enumerateRecords_3( NullRecordFilter_jcls():f_NULL_RECORD_FILTER, NullRecordComparator_jcls():f_NULL_RECORD_COMPARATOR, .T. )
            l_gameActionInputId := 0
            l_inputId := 0
            l_gameActionInput := NIL
            l_input := NIL
            l_hashtable := NIL
            l_gameKeyFactory := GameKeyMappingFactory_jcls():getInstance_0()
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_inputFactory := InputFactory_jcls():getInstance_0()
            l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory_jcls():getInstance_0()
            l_stdUtil := StdUtil_jcls():getInstance_0()
            l_recordAsBytes := NIL
            l_byteArrayInputStream := NIL
            l_inputStream := NIL
            DO WHILE l_recordEnum:hasNextElement_0()
                l_id := l_recordEnum:nextRecordId_0()
                l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                Self:f_logUtil:putF_3( l_stringBuffer:append_1( Self:f_persistanceStrings:f_LOADING_ID ):appendint_1( l_id ):toString_0(), Self, Self:f_persistanceStrings:f_LOAD_ALL )
                l_recordAsBytes := Self:f_tsUtil:getRecord_2( l_recordStore, l_id )
                IF ( l_recordAsBytes != NIL )
                    l_byteArrayInputStream := ByteArrayInputStream():jinit_ByteArrayInputStream_1( l_recordAsBytes )
                    l_inputStream := DataInputStream():jinit_DataInputStream_1( l_byteArrayInputStream )
                    l_hashtable := l_stdUtil:createHashtable_0()
                    l_value := 0
                    DO WHILE ( l_inputStream:available_0() > 0 )
                        l_gameActionInputIdAsString := l_inputStream:readUTF_0()
                        l_value := Integer_jcls():parseInt_1( l_gameActionInputIdAsString )
                        l_gameActionInputId := l_value
                        l_inputStream:readUTF_0()
                        l_value := Integer_jcls():parseInt_1( l_inputStream:readUTF_0() )
                        l_inputId := l_value
                        l_gameActionInput := l_gameKeyFactory:getGameKey_1( JR_I32( l_gameActionInputId ) )
                        l_input := l_inputFactory:getInstanceById_1( JR_I32( l_inputId ) )
                        IF ( ( JR_Eq( l_input, l_inputFactory:f_NO_INPUT ) ) .OR. ( l_gameActionInput == NIL ) )
                            l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                            IF ( JR_Eq( l_input, l_inputFactory:f_NO_INPUT ) )
                                l_stringBuffer:append_1( Self:f_persistanceStrings:f_ERROR_LOADING_ID )
                                l_stringBuffer:appendlong_1( l_inputId )
                                l_stringBuffer:append_1( Self:f_persistanceStrings:f_GAME_ACTION_INPUT )
                                l_stringBuffer:appendlong_1( l_gameActionInputId )
                                PreLogUtil_jcls():put_3( l_stringBuffer:toString_0(), Self, Self:f_persistanceStrings:f_LOAD_ALL )
                            ENDIF
                            IF ( l_gameActionInput == NIL )
                                l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                                l_stringBuffer:append_1( Self:f_persistanceStrings:f_ERROR_LOADING )
                                l_stringBuffer:appendlong_1( l_gameActionInputId )
                                l_stringBuffer:append_1( Self:f_persistanceStrings:f_ID )
                                l_stringBuffer:appendlong_1( l_inputId )
                                PreLogUtil_jcls():put_3( l_stringBuffer:toString_0(), Self, Self:f_persistanceStrings:f_LOAD_ALL )
                            ENDIF
                        ELSE
                        ENDIF
                        l_hashtable:put_2( l_input, l_gameActionInput )
                    ENDDO
                    Self:f_valueList:add_1( l_hashtable )
                    Self:f_idList:add_1( l_smallIntegerSingletonFactory:getAt_1( l_id ) )
                ELSE
                ENDIF
            ENDDO
        RECOVER USING jvcN72854
            IF ValType( jvcN72854 ) != "C"
                jvcN72854 := JR_Caught( jvcN72854 )
                IF JR_InstanceOf( jvcN72854, "Exception" )
                l_e := jvcN72854
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN72854 )
                ENDIF
            ENDIF
        ALWAYS
            IF ( l_recordStore != NIL )
                PreLogUtil_jcls():put_3( Self:f_persistanceStrings:f_CLOSING_RECORDSTORE, Self, Self:f_persistanceStrings:f_LOAD_ALL )
                l_recordStore:closeRecordStore_0()
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD save_2(l_abeClientInformation, l_hashtable) CLASS InputPersistance
   LOCAL l_recordStore, l_stringBuffer, l_byteArrayOutputStream, l_outputStream, l_gameActionInput, l_list, l_input, l_savedGameBytes, l_commonSeps, l_smallIntegerSingletonFactory, l_inputObjectArray, l_size, l_index, jvforN76161, l_index2, jvforN76298, l_gameActionInputIdAsString, l_inputIdAsString, jvcN75373, l_e
        l_recordStore := NullRecordStore_jcls():f_NULL_RECORD_STORE
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            PreLogUtil_jcls():put_3( l_stringBuffer:append_1( Self:f_persistanceStrings:f_SAVING ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_hashtable ) ):toString_0(), Self, Self:f_commonStrings:f_SAVE )
            l_recordStore := RecordStore_jcls():openRecordStore_2( ::getRecordId_1( l_abeClientInformation ), .T. )
            l_byteArrayOutputStream := ByteArrayOutputStream():jinit_ByteArrayOutputStream_0()
            l_outputStream := DataOutputStream():jinit_DataOutputStream_1( l_byteArrayOutputStream )
            l_gameActionInput := NIL
            l_list := NIL
            l_input := NIL
            l_savedGameBytes := NIL
            l_commonSeps := CommonSeps_jcls():getInstance_0()
            l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory_jcls():getInstance_0()
            l_inputObjectArray := Self:f_hashtableUtil:getKeysAsArray_1( l_hashtable )
            l_size := Len( l_inputObjectArray )
            l_index := 0
            jvforN76161 := .T.
            DO WHILE IIF( jvforN76161, ( jvforN76161 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_gameActionInput := l_inputObjectArray[ l_index + 1 ]
                l_list := l_hashtable:get_1( l_inputObjectArray[ l_index + 1 ] )
                l_index2 := 0
                jvforN76298 := .T.
                DO WHILE IIF( jvforN76298, ( jvforN76298 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_list:size_0() ) )
                    l_gameActionInputIdAsString := l_smallIntegerSingletonFactory:getAt_1( l_gameActionInput:getId_0() ):toString_0()
                    l_outputStream:writeUTF_1( l_gameActionInputIdAsString )
                    l_outputStream:writeUTF_1( l_commonSeps:f_EQUALS )
                    l_input := l_list:f_objectArray[ l_index2 + 1 ]
                    l_inputIdAsString := l_smallIntegerSingletonFactory:getAt_1( l_input:getId_0() ):toString_0()
                    l_outputStream:writeUTF_1( l_inputIdAsString )
                ENDDO
            ENDDO
            l_savedGameBytes := l_byteArrayOutputStream:toByteArray_0()
            l_recordStore:addRecord_3( l_savedGameBytes, 0, Len( l_savedGameBytes ) )
        RECOVER USING jvcN75373
            IF ValType( jvcN75373 ) != "C"
                jvcN75373 := JR_Caught( jvcN75373 )
                IF JR_InstanceOf( jvcN75373, "Exception" )
                l_e := jvcN75373
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN75373 )
                ENDIF
            ENDIF
        ALWAYS
            IF ( l_recordStore != NIL )
                PreLogUtil_jcls():put_3( Self:f_persistanceStrings:f_CLOSING_RECORDSTORE, Self, Self:f_commonStrings:f_SAVE )
                l_recordStore:closeRecordStore_0()
            ENDIF
        END SEQUENCE
    RETURN NIL



