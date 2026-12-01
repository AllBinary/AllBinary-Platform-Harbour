// Generated Code Do Not Modify
// package org.allbinary.game.configuration.persistance
#include "hbclass.ch"

CREATE CLASS BasicPersitance INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_persistanceStrings
   VAR f_platformRecordIdUtil
   VAR f_recordId
   VAR f_valueList
   VAR f_idList
   METHOD initFields_BasicPersitance()
   METHOD jinit_BasicPersitance_1(l_recordId)
   METHOD deleteRecoreStore_1(l_abeClientInformation)
   METHOD deleteAll_1(l_abeClientInformation)
   METHOD delete_2(l_abeClientInformation, l_deleteId)
   METHOD getRecordId_1(l_abeClientInformation)
   METHOD getList_0()
   METHOD getIds_0()
   METHOD clear_0()
ENDCLASS

CREATE CLASS BasicPersitance_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicPersitance_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicPersitance_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicPersitance_jstatics
   RETURN Self

METHOD initFields_BasicPersitance() CLASS BasicPersitance
   BasicPersitance_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_persistanceStrings := PersistanceStrings_jcls():getInstance_0()
    ::f_platformRecordIdUtil := PlatformRecordIdUtil_jcls():getInstance_0()
    ::f_valueList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_idList := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jinit_BasicPersitance_1(l_recordId) CLASS BasicPersitance
   ::JObject:jinit_JObject_0()
   ::initFields_BasicPersitance()
        Self:f_recordId := l_recordId
   RETURN Self

    
METHOD deleteRecoreStore_1(l_abeClientInformation) CLASS BasicPersitance
        RecordStore_jcls():deleteRecordStore_1( ::getRecordId_1( l_abeClientInformation ) )
    RETURN NIL

    
METHOD deleteAll_1(l_abeClientInformation) CLASS BasicPersitance
   LOCAL l_size, l_index, jvforN69515, l_integer
        l_size := Self:f_idList:size_0()
        l_index := 0
        jvforN69515 := .T.
        DO WHILE IIF( jvforN69515, ( jvforN69515 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_integer := Self:f_idList:f_objectArray[ l_index + 1 ]
            ::delete_2( l_abeClientInformation, l_integer:intValue_0() )
        ENDDO
        ::clear_0()
    RETURN NIL

    
METHOD delete_2(l_abeClientInformation, l_deleteId) CLASS BasicPersitance
   LOCAL l_recordStore, jvcN69827, l_e
        l_recordStore := NullRecordStore_jcls():f_NULL_RECORD_STORE
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_persistanceStrings:f_DELETING_WITH_ID ):appendint_1( l_deleteId ):toString_0(), Self, Self:f_commonStrings:f_delete_0 )
            l_recordStore := RecordStore_jcls():openRecordStore_2( ::getRecordId_1( l_abeClientInformation ), .T. )
            l_recordStore:deleteRecord_1( l_deleteId )
        RECOVER USING jvcN69827
            IF ValType( jvcN69827 ) != "C"
                jvcN69827 := JR_Caught( jvcN69827 )
                IF JR_InstanceOf( jvcN69827, "Exception" )
                l_e := jvcN69827
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69827 )
                ENDIF
            ENDIF
        ALWAYS
            IF ( l_recordStore != NIL )
                PreLogUtil_jcls():put_3( Self:f_persistanceStrings:f_CLOSING_RECORDSTORE, Self, Self:f_commonStrings:f_delete_0 )
                l_recordStore:closeRecordStore_0()
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getRecordId_1(l_abeClientInformation) CLASS BasicPersitance
        RETURN Self:f_platformRecordIdUtil:getRecordId_2( l_abeClientInformation, Self:f_recordId )

    
METHOD getList_0() CLASS BasicPersitance
        RETURN Self:f_valueList

    
METHOD getIds_0() CLASS BasicPersitance
        RETURN Self:f_idList

    
METHOD clear_0() CLASS BasicPersitance
        Self:f_valueList:clear_0()
        Self:f_idList:clear_0()
    RETURN NIL



