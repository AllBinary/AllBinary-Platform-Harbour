// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS LocalPlayerInputIdFactory INHERIT JObject
   VAR f_logUtil
   VAR f_MAX_NUMBER_OF_PLAYERS INIT 0
   VAR f_MAX_FAST_DEVICEID INIT 0
   VAR f_deviceIdToplayerId
   VAR f_playerIdToDeviceId
   VAR f_playersInPlay
   VAR f_totalDevicesMapped INIT 0
   METHOD initFields_LocalPlayerInputIdFactory()
   METHOD jinit_LocalPlayerInputIdFactory_0()
   METHOD getDeviceId_1(l_playerInputId)
   METHOD getPlayerForDevice_1(l_deviceId)
   METHOD getTotalDevicesInPlay_0()
   METHOD isPlayerInPlay_1(l_playerInputId)
   METHOD setPlayerInPlay_1(l_playerInputId)
   METHOD setPlayerOutOfPlay_1(l_playerInputId)
   METHOD getPlayersInPlay_0()
ENDCLASS

CREATE CLASS LocalPlayerInputIdFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LocalPlayerInputIdFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LocalPlayerInputIdFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LocalPlayerInputIdFactory_jstatics
    ::f_instance := LocalPlayerInputIdFactory():jinit_LocalPlayerInputIdFactory_0()
   RETURN Self

METHOD initFields_LocalPlayerInputIdFactory() CLASS LocalPlayerInputIdFactory
   LocalPlayerInputIdFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_MAX_NUMBER_OF_PLAYERS := 6
    ::f_MAX_FAST_DEVICEID := 65
    ::f_deviceIdToplayerId := JR_NewArray( Self:f_MAX_FAST_DEVICEID, 0 )
    ::f_playerIdToDeviceId := JR_NewArray( Self:f_MAX_NUMBER_OF_PLAYERS, 0 )
    ::f_playersInPlay := JR_NewArray( Self:f_MAX_NUMBER_OF_PLAYERS, .F. )
    ::f_totalDevicesMapped := 0
   RETURN Self

    
METHOD jinit_LocalPlayerInputIdFactory_0() CLASS LocalPlayerInputIdFactory
   LOCAL l_index, jvforN67701
   ::JObject:jinit_JObject_0()
   ::initFields_LocalPlayerInputIdFactory()
        l_index := JR_I32( Len( Self:f_deviceIdToplayerId ) - 1 )
        jvforN67701 := .T.
        DO WHILE IIF( jvforN67701, ( jvforN67701 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            Self:f_deviceIdToplayerId[ l_index + 1 ] := JR_I32( - ( 1 ) )
        ENDDO
   RETURN Self

    
METHOD getInstance_0() CLASS LocalPlayerInputIdFactory_jstatics
        RETURN LocalPlayerInputIdFactory_jcls():f_instance

    
METHOD getDeviceId_1(l_playerInputId) CLASS LocalPlayerInputIdFactory
        RETURN Self:f_playerIdToDeviceId[ l_playerInputId + 1 ]

    
METHOD getPlayerForDevice_1(l_deviceId) CLASS LocalPlayerInputIdFactory
   LOCAL l_index, l_playerInputId, jvforN68039
        l_index := 0
        IF ( l_deviceId < Self:f_MAX_FAST_DEVICEID )
            l_playerInputId := Self:f_deviceIdToplayerId[ l_deviceId + 1 ]
            IF ( l_playerInputId != JR_I32( - ( 1 ) ) )
                RETURN l_playerInputId
            ENDIF
        ELSE
            l_index := JR_I32( Self:f_totalDevicesMapped - 1 )
            jvforN68039 := .T.
            DO WHILE IIF( jvforN68039, ( jvforN68039 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
                IF ( Self:f_playerIdToDeviceId[ l_index + 1 ] == l_deviceId )
                    RETURN l_index
                ENDIF
            ENDDO
        ENDIF
        l_index := Self:f_totalDevicesMapped
        IF ( l_deviceId < Self:f_MAX_FAST_DEVICEID )
            Self:f_deviceIdToplayerId[ l_deviceId + 1 ] := l_index
        ELSE
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Added DeviceId: " ):appendint_1( l_deviceId ):append_1( e" beyond fast Id list" ):toString_0(), Self, e"getPlayerForDevice" )
        ENDIF
        Self:f_playerIdToDeviceId[ l_index + 1 ] := l_deviceId
        AnalogLocationInputFactory_jcls():getInstance_0():addPlayer_1( Self:f_totalDevicesMapped )
        Self:f_totalDevicesMapped++
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Added DeviceId: " ):appendint_1( l_deviceId ):append_1( e" at: " ):appendint_1( l_index ):append_1( e" Total: " ):appendint_1( Self:f_totalDevicesMapped ):toString_0(), Self, e"getPlayerForDevice" )
        RETURN l_index

    
METHOD getTotalDevicesInPlay_0() CLASS LocalPlayerInputIdFactory
   LOCAL l_total, l_index, jvforN68849
        l_total := 0
        l_index := JR_I32( Self:f_totalDevicesMapped - 1 )
        jvforN68849 := .T.
        DO WHILE IIF( jvforN68849, ( jvforN68849 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            IF ( Self:f_playersInPlay[ l_index + 1 ] == .T. )
                l_total++
            ENDIF
        ENDDO
        RETURN l_total

    
METHOD isPlayerInPlay_1(l_playerInputId) CLASS LocalPlayerInputIdFactory
        RETURN Self:f_playersInPlay[ l_playerInputId + 1 ]

    
METHOD setPlayerInPlay_1(l_playerInputId) CLASS LocalPlayerInputIdFactory
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Setting PlayerInPlay with playerInputId: " ):appendint_1( l_playerInputId ):toString_0(), Self, e"setPlayerInPlay" )
        Self:f_playersInPlay[ l_playerInputId + 1 ] := .T.
    RETURN NIL

    
METHOD setPlayerOutOfPlay_1(l_playerInputId) CLASS LocalPlayerInputIdFactory
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Setting PlayerOutOfPlay with playerInputId: " ):appendint_1( l_playerInputId ):toString_0(), Self, e"setPlayerOutOfPlay" )
        Self:f_playersInPlay[ l_playerInputId + 1 ] := .F.
    RETURN NIL

    
METHOD getPlayersInPlay_0() CLASS LocalPlayerInputIdFactory
        RETURN Self:f_playersInPlay



