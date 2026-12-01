// Generated Code Do Not Modify
// package org.allbinary.game.input.mapping
#include "hbclass.ch"

CREATE CLASS PersistentInputMapping INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_enumerationUtil
   VAR f_inputMapping
   VAR f_inputMappingEventListenerInterface
   VAR f_inputPersistance
   VAR f_inputMappingEvent
   METHOD initFields_PersistentInputMapping()
   METHOD jinit_PersistentInputMapping_1(l_name)
   METHOD getTotalMapped_0()
   METHOD isDefaultNew_0()
   METHOD getDefault_0()
   METHOD setDefault_1(l_abeClientInformation)
   METHOD update_1(l_abeClientInformation)
   METHOD save_1(l_abeClientInformation)
   METHOD init_1(l_abeClientInformation)
   METHOD setInputMappingEventListenerInterface_1(l_inputMappingEventListenerInterface)
   METHOD getInputMappingEventListenerInterface_0()
   METHOD getInputMapping_0()
   METHOD isDelete_1(l_input)
   METHOD isSystemInput_1(l_input)
ENDCLASS

CREATE CLASS PersistentInputMapping_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getNullInstance_0()
ENDCLASS

FUNCTION PersistentInputMapping_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PersistentInputMapping_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PersistentInputMapping_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_PersistentInputMapping() CLASS PersistentInputMapping
   PersistentInputMapping_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_enumerationUtil := EnumerationUtil_jcls():getInstance_0()
    ::f_inputMapping := InputToGameKeyMapping():jinit_InputToGameKeyMapping_0()
    ::f_inputMappingEventListenerInterface := NullInputMappingEventListener_jcls():f_NULL_INPUT_MAPPING_EVENT_LISTENER
    ::f_inputMappingEvent := InputMappingEvent():jinit_InputMappingEvent_1( Self )
   RETURN Self

    
METHOD getNullInstance_0() CLASS PersistentInputMapping_jstatics
        IF ( JR_Eq( PersistentInputMapping_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            PersistentInputMapping_jcls():f_instance := PersistentInputMapping():jinit_PersistentInputMapping_1( GamePersistanceStrings_jcls():getInstance_0():f_SAVED_INPUT_CONFIGURATION_RECORD_ID )
        ENDIF
        RETURN PersistentInputMapping_jcls():f_instance

    
METHOD jinit_PersistentInputMapping_1(l_name) CLASS PersistentInputMapping
   ::JObject:jinit_JObject_0()
   ::initFields_PersistentInputMapping()
        Self:f_inputPersistance := InputPersistance():jinit_InputPersistance_1( l_name )
   RETURN Self

    
METHOD getTotalMapped_0() CLASS PersistentInputMapping
        RETURN ::getInputMapping_0():getHashtable_0():size_0()

    
METHOD isDefaultNew_0() CLASS PersistentInputMapping
        RETURN .F.

    
METHOD getDefault_0() CLASS PersistentInputMapping
        RETURN InputToGameKeyMapping_jcls():getNullInstance_0()

    
METHOD setDefault_1(l_abeClientInformation) CLASS PersistentInputMapping
        ::getInputMapping_0():removeAll_0()
        ::getInputMapping_0():addMapping_1( ::getDefault_0() )
        ::save_1( l_abeClientInformation )
    RETURN NIL

    
METHOD update_1(l_abeClientInformation) CLASS PersistentInputMapping
        Self:f_inputPersistance:deleteAll_1( l_abeClientInformation )
        ::save_1( l_abeClientInformation )
    RETURN NIL

    
METHOD save_1(l_abeClientInformation) CLASS PersistentInputMapping
        Self:f_inputPersistance:save_2( l_abeClientInformation, ::getInputMapping_0():getHashtable_0() )
        Self:f_inputMappingEvent:setInputToGameKeyMapping_1( ::getInputMapping_0() )
        IF ( ::getInputMappingEventListenerInterface_0() != NIL )
            ::getInputMappingEventListenerInterface_0():onInputMappingEvent_1( Self:f_inputMappingEvent )
        ENDIF
    RETURN NIL

    
METHOD init_1(l_abeClientInformation) CLASS PersistentInputMapping
   LOCAL jvcN71544, l_e, l_list, l_totalMappedTo, l_size, l_hashtable, l_enumeration, l_mappedToInput, l_gameActionInput, l_index, jvforN72059, l_stringBuffer
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_INIT )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_inputPersistance:loadAll_1( l_abeClientInformation )
        RECOVER USING jvcN71544
            IF ValType( jvcN71544 ) != "C"
                jvcN71544 := JR_Caught( jvcN71544 )
                IF JR_InstanceOf( jvcN71544, "Exception" )
                l_e := jvcN71544
            PreLogUtil_jcls():putOE_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_INIT, l_e )
            Self:f_inputPersistance:deleteRecoreStore_1( l_abeClientInformation )
            ::setDefault_1( l_abeClientInformation )
            Self:f_inputPersistance:loadAll_1( l_abeClientInformation )
                ELSE
                    Break( jvcN71544 )
                ENDIF
            ENDIF
        END SEQUENCE
        l_list := Self:f_inputPersistance:getList_0()
        l_totalMappedTo := 0
        l_size := l_list:size_0()
        l_hashtable := NIL
        l_enumeration := NIL
        l_mappedToInput := NIL
        l_gameActionInput := NIL
        l_index := 0
        jvforN72059 := .T.
        DO WHILE IIF( jvforN72059, ( jvforN72059 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_hashtable := l_list:f_objectArray[ l_index + 1 ]
            l_enumeration := l_hashtable:keys_0()
            DO WHILE Self:f_enumerationUtil:hasMoreElements_1( l_enumeration )
                l_mappedToInput := Self:f_enumerationUtil:nextElement_1( l_enumeration )
                l_gameActionInput := l_hashtable:get_1( l_mappedToInput )
                l_totalMappedTo++
                ::getInputMapping_0():add_2( l_gameActionInput, l_mappedToInput )
            ENDDO
        ENDDO
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"End - Total Loaded Keys Mapped: " )
        l_stringBuffer:appendint_1( ::getTotalMapped_0() )
        l_stringBuffer:append_1( e" to: " )
        l_stringBuffer:appendint_1( l_totalMappedTo )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_commonStrings:f_INIT )
    RETURN NIL

    
METHOD setInputMappingEventListenerInterface_1(l_inputMappingEventListenerInterface) CLASS PersistentInputMapping
        Self:f_inputMappingEventListenerInterface := l_inputMappingEventListenerInterface
    RETURN NIL

    
METHOD getInputMappingEventListenerInterface_0() CLASS PersistentInputMapping
        RETURN Self:f_inputMappingEventListenerInterface

    
METHOD getInputMapping_0() CLASS PersistentInputMapping
        RETURN Self:f_inputMapping

    
METHOD isDelete_1(l_input) CLASS PersistentInputMapping
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD isSystemInput_1(l_input) CLASS PersistentInputMapping
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )



