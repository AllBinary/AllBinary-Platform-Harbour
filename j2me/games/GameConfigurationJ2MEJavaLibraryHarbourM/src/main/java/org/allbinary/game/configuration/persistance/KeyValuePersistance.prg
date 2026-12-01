// Generated Code Do Not Modify
// package org.allbinary.game.configuration.persistance
#include "hbclass.ch"

CREATE CLASS KeyValuePersistance INHERIT BasicPersitance
   VAR f_tsUtil
   METHOD initFields_KeyValuePersistance()
   METHOD jinit_KeyValuePersistance_1(l_recordId)
   METHOD loadAll_1(l_abeClientInformation)
   METHOD loadAllSize_2(l_abeClientInformation, l_size)
   METHOD save_2(l_abeClientInformation, l_hashtable)
   METHOD get_1(l_index)
ENDCLASS

CREATE CLASS KeyValuePersistance_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION KeyValuePersistance_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeyValuePersistance_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeyValuePersistance_jstatics
   RETURN Self

METHOD initFields_KeyValuePersistance() CLASS KeyValuePersistance
   KeyValuePersistance_jcls()
    ::f_tsUtil := TsUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_KeyValuePersistance_1(l_recordId) CLASS KeyValuePersistance
        ::BasicPersitance:jinit_BasicPersitance_1( l_recordId )
        ::initFields_KeyValuePersistance()
   RETURN Self

    
METHOD loadAll_1(l_abeClientInformation) CLASS KeyValuePersistance
        ::loadAllSize_2( l_abeClientInformation, 1 )
    RETURN NIL

    
METHOD loadAllSize_2(l_abeClientInformation, l_size) CLASS KeyValuePersistance
   LOCAL l_recordStore, l_recordEnum, l_hashtable, l_name, l_value, l_smallIntegerSingletonFactory, l_stringBuffer, l_recordAsBytes, l_byteArrayInputStream, l_inputStream, l_id, l_index, jvforN72835, jvcN71863, l_e
        l_recordStore := NullRecordStore_jcls():f_NULL_RECORD_STORE
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_recordStore := RecordStore_jcls():openRecordStore_2( ::getRecordId_1( l_abeClientInformation ), .T. )
            l_recordEnum := l_recordStore:enumerateRecords_3( NullRecordFilter_jcls():f_NULL_RECORD_FILTER, NullRecordComparator_jcls():f_NULL_RECORD_COMPARATOR, .T. )
            l_hashtable := NIL
            l_name := NIL
            l_value := NIL
            l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory_jcls():getInstance_0()
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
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
                    l_hashtable := ABHashtable():jinit_ABHashtable_0()
                    l_index := 0
                    jvforN72835 := .T.
                    DO WHILE IIF( jvforN72835, ( jvforN72835 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                        l_name := l_inputStream:readUTF_0()
                        l_inputStream:readUTF_0()
                        l_value := l_inputStream:readUTF_0()
                        l_hashtable:put_2( l_name, l_value )
                    ENDDO
                    Self:f_valueList:add_1( l_hashtable )
                    Self:f_idList:add_1( l_smallIntegerSingletonFactory:getAt_1( l_id ) )
                ENDIF
            ENDDO
        RECOVER USING jvcN71863
            IF ValType( jvcN71863 ) != "C"
                jvcN71863 := JR_Caught( jvcN71863 )
                IF JR_InstanceOf( jvcN71863, "Exception" )
                l_e := jvcN71863
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71863 )
                ENDIF
            ENDIF
        ALWAYS
            IF ( l_recordStore != NIL )
                PreLogUtil_jcls():put_3( Self:f_persistanceStrings:f_CLOSING_RECORDSTORE, Self, Self:f_persistanceStrings:f_LOAD_ALL )
                l_recordStore:closeRecordStore_0()
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD save_2(l_abeClientInformation, l_hashtable) CLASS KeyValuePersistance
   LOCAL l_recordStore, l_byteArrayOutputStream, l_outputStream, l_value, l_commonSeps, l_objectArray, l_anyType, l_size, l_index, jvforN73968, l_tsUtil, l_savedGameBytes, jvcN73309, l_e
        l_recordStore := NullRecordStore_jcls():f_NULL_RECORD_STORE
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_persistanceStrings:f_SAVING ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_hashtable ) ):toString_0(), Self, Self:f_commonStrings:f_SAVE )
            l_recordStore := RecordStore_jcls():openRecordStore_2( ::getRecordId_1( l_abeClientInformation ), .T. )
            l_byteArrayOutputStream := ByteArrayOutputStream():jinit_ByteArrayOutputStream_0()
            l_outputStream := DataOutputStream():jinit_DataOutputStream_1( l_byteArrayOutputStream )
            l_value := NIL
            l_commonSeps := CommonSeps_jcls():getInstance_0()
            l_objectArray := HashtableUtil_jcls():getInstance_0():getKeysAsArray_1( l_hashtable )
            l_anyType := NIL
            l_size := Len( l_objectArray )
            l_index := 0
            jvforN73968 := .T.
            DO WHILE IIF( jvforN73968, ( jvforN73968 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_outputStream:writeUTF_1( l_objectArray[ l_index + 1 ] )
                l_outputStream:writeUTF_1( l_commonSeps:f_EQUALS )
                l_anyType := l_objectArray[ l_index + 1 ]
                l_value := l_hashtable:get_1( l_anyType )
                l_outputStream:writeUTF_1( l_value )
            ENDDO
            l_tsUtil := TsUtil_jcls():getInstance_0()
            l_savedGameBytes := l_tsUtil:getByteArray_1( l_byteArrayOutputStream:toString_0() )
            l_recordStore:addRecord_3( l_savedGameBytes, 0, Len( l_savedGameBytes ) )
        RECOVER USING jvcN73309
            IF ValType( jvcN73309 ) != "C"
                jvcN73309 := JR_Caught( jvcN73309 )
                IF JR_InstanceOf( jvcN73309, "Exception" )
                l_e := jvcN73309
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN73309 )
                ENDIF
            ENDIF
        ALWAYS
            IF ( l_recordStore != NIL )
                PreLogUtil_jcls():put_3( Self:f_persistanceStrings:f_CLOSING_RECORDSTORE, Self, Self:f_commonStrings:f_SAVE )
                l_recordStore:closeRecordStore_0()
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD get_1(l_index) CLASS KeyValuePersistance
   LOCAL l_hashtable
        l_hashtable := Self:f_valueList:f_objectArray[ l_index + 1 ]
        RETURN l_hashtable



