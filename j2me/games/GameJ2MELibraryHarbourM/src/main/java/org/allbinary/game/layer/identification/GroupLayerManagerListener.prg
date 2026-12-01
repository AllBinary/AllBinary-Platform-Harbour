// Generated Code Do Not Modify
// package org.allbinary.game.layer.identification
#include "hbclass.ch"

CREATE CLASS GroupLayerManagerListener INHERIT LayerManagerEventListener
   VAR f_logUtil
   VAR f_list
   METHOD initFields_GroupLayerManagerListener()
   METHOD jinit_GroupLayerManagerListener_0()
   METHOD clear_0()
   METHOD getGroupSizeFromInterface_1(l_groupInterfaceCompositeInterface)
   METHOD getGroupSize_1(l_groupInterface)
   METHOD getList_1(l_groupInterface)
   METHOD getListById_1(l_groupId)
   METHOD getGroupSizeById_1(l_groupId)
   METHOD areAllOtherGroupsEmpty_1(l_groupInterface)
   METHOD isIdInList_2(l_id, l_excludeGroupList)
   METHOD areAllOtherGroupsLessThan_2(l_excludeGroupList, l_maxSize)
   METHOD init_1(l_total)
   METHOD onEvent_1(l_eventObject)
   METHOD onCreateLayerManagerEvent_1(l_layerManagerEvent)
   METHOD onDeleteLayerManagerEvent_1(l_layerManagerEvent)
   METHOD log_0()
ENDCLASS

CREATE CLASS GroupLayerManagerListener_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GroupLayerManagerListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GroupLayerManagerListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GroupLayerManagerListener_jstatics
    ::f_SINGLETON := GroupLayerManagerListener():jinit_GroupLayerManagerListener_0()
   RETURN Self

METHOD initFields_GroupLayerManagerListener() CLASS GroupLayerManagerListener
   GroupLayerManagerListener_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD getInstance_0() CLASS GroupLayerManagerListener_jstatics
        RETURN GroupLayerManagerListener_jcls():f_SINGLETON

    
METHOD jinit_GroupLayerManagerListener_0() CLASS GroupLayerManagerListener
   ::LayerManagerEventListener:jinit_LayerManagerEventListener_0()
   ::initFields_GroupLayerManagerListener()
        LayerManagerEventHandler_jcls():getInstance_0():addListener_1( Self )
   RETURN Self

    
METHOD clear_0() CLASS GroupLayerManagerListener
   LOCAL l_groupList, l_size, l_index, jvforN71363
        l_groupList := NIL
        l_size := Self:f_list:size_0()
        l_index := JR_I32( l_size - 1 )
        jvforN71363 := .T.
        DO WHILE IIF( jvforN71363, ( jvforN71363 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_groupList := Self:f_list:f_objectArray[ l_index + 1 ]
            l_groupList:clear_0()
        ENDDO
    RETURN NIL

    
METHOD getGroupSizeFromInterface_1(l_groupInterfaceCompositeInterface) CLASS GroupLayerManagerListener
   LOCAL l_groupInterfaceArray
        l_groupInterfaceArray := l_groupInterfaceCompositeInterface:getGroupInterface_0()
        RETURN ::getGroupSize_1( l_groupInterfaceArray[ 1 ] )

    
METHOD getGroupSize_1(l_groupInterface) CLASS GroupLayerManagerListener
   LOCAL l_id
        l_id := l_groupInterface:getGroupId_0()
        RETURN ::getGroupSizeById_1( l_id )

    
METHOD getList_1(l_groupInterface) CLASS GroupLayerManagerListener
   LOCAL l_id
        l_id := l_groupInterface:getGroupId_0()
        RETURN ::getListById_1( l_id )

    
METHOD getListById_1(l_groupId) CLASS GroupLayerManagerListener
   LOCAL l_groupList
        l_groupList := Self:f_list:f_objectArray[ l_groupId + 1 ]
        RETURN l_groupList

    
METHOD getGroupSizeById_1(l_groupId) CLASS GroupLayerManagerListener
   LOCAL l_groupList, l_size
        l_groupList := Self:f_list:f_objectArray[ l_groupId + 1 ]
        l_size := l_groupList:size_0()
        RETURN l_size

    
METHOD areAllOtherGroupsEmpty_1(l_groupInterface) CLASS GroupLayerManagerListener
   LOCAL l_id, l_size, l_index, jvforN72402, l_groupSize
        l_id := l_groupInterface:getGroupId_0()
        l_size := Self:f_list:size_0()
        l_index := JR_I32( l_size - 1 )
        jvforN72402 := .T.
        DO WHILE IIF( jvforN72402, ( jvforN72402 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            IF ( l_id != l_index )
                l_groupSize := ::getGroupSizeById_1( l_index )
                IF ( l_groupSize != 0 )
                    Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Group Size: " ):appendint_1( l_groupSize ):toString_0(), Self, e"areAllOtherGroupsEmpty" )
                    RETURN .F.
                ENDIF
            ENDIF
        ENDDO
        RETURN .T.

    
METHOD isIdInList_2(l_id, l_excludeGroupList) CLASS GroupLayerManagerListener
   LOCAL l_size, l_groupInterfaceArray, l_groupInterface, l_groupId, l_index, jvforN72875, l_size2, l_index2, jvforN72991
        l_size := l_excludeGroupList:size_0()
        l_groupInterfaceArray := NIL
        l_groupInterface := NIL
        l_groupId := 0
        l_index := JR_I32( l_size - 1 )
        jvforN72875 := .T.
        DO WHILE IIF( jvforN72875, ( jvforN72875 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_groupInterfaceArray := l_excludeGroupList:f_objectArray[ l_index + 1 ]
            l_size2 := Len( l_groupInterfaceArray )
            l_index2 := 0
            jvforN72991 := .T.
            DO WHILE IIF( jvforN72991, ( jvforN72991 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_size2 ) )
                l_groupInterface := l_groupInterfaceArray[ l_index2 + 1 ]
                l_groupId := l_groupInterface:getGroupId_0()
                IF ( l_groupId == l_id )
                    RETURN .T.
                ENDIF
            ENDDO
        ENDDO
        RETURN .F.

    
METHOD areAllOtherGroupsLessThan_2(l_excludeGroupList, l_maxSize) CLASS GroupLayerManagerListener
   LOCAL l_size, l_index, jvforN73393, l_groupSize
        l_size := Self:f_list:size_0()
        l_index := JR_I32( l_size - 1 )
        jvforN73393 := .T.
        DO WHILE IIF( jvforN73393, ( jvforN73393 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            IF ( ! ::isIdInList_2( l_index, l_excludeGroupList ) )
                l_groupSize := ::getGroupSizeById_1( l_index )
                IF ( l_groupSize >= l_maxSize )
                    RETURN .F.
                ENDIF
            ENDIF
        ENDDO
        RETURN .T.

    
METHOD init_1(l_total) CLASS GroupLayerManagerListener
        DO WHILE ( Self:f_list:size_0() <= JR_I32( l_total + 1 ) )
            Self:f_list:add_1( BasicArrayListD():jinit_BasicArrayListD_0() )
        ENDDO
    RETURN NIL

    
METHOD onEvent_1(l_eventObject) CLASS GroupLayerManagerListener
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD onCreateLayerManagerEvent_1(l_layerManagerEvent) CLASS GroupLayerManagerListener
   LOCAL l_layerInterface, l_groupInterfaceArray, l_size, l_id, l_groupList, l_index, jvforN74148
        l_layerInterface := l_layerManagerEvent:getLayerInterface_0()
        l_groupInterfaceArray := l_layerInterface:getGroupInterface_0()
        l_size := Len( l_groupInterfaceArray )
        l_id := 0
        l_groupList := NIL
        l_index := 0
        jvforN74148 := .T.
        DO WHILE IIF( jvforN74148, ( jvforN74148 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_id := l_groupInterfaceArray[ l_index + 1 ]:getGroupId_0()
            l_groupList := Self:f_list:f_objectArray[ l_id + 1 ]
            IF ( l_groupList == NIL )
                Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"id: " ):appendint_1( l_id ):toString_0(), Self, e"onCreateLayerManagerEvent" )
            ENDIF
            IF ( ! l_groupList:contains_1( l_layerInterface ) )
                l_groupList:add_1( l_layerInterface )
            ELSE
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD onDeleteLayerManagerEvent_1(l_layerManagerEvent) CLASS GroupLayerManagerListener
   LOCAL l_layerInterface, l_groupInterfaceArray, l_size, l_id, l_groupList, l_index, jvforN74814
        l_layerInterface := l_layerManagerEvent:getLayerInterface_0()
        l_groupInterfaceArray := l_layerInterface:getGroupInterface_0()
        l_size := Len( l_groupInterfaceArray )
        l_id := 0
        l_groupList := NIL
        l_index := 0
        jvforN74814 := .T.
        DO WHILE IIF( jvforN74814, ( jvforN74814 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_id := l_groupInterfaceArray[ l_index + 1 ]:getGroupId_0()
            l_groupList := Self:f_list:f_objectArray[ l_id + 1 ]
            l_groupList:remove_1( l_layerInterface )
        ENDDO
    RETURN NIL

    
METHOD log_0() CLASS GroupLayerManagerListener
   LOCAL l_stringBuffer, l_GROUP, l_SPACE, l_TOTAL_LABEL, l_size, l_index, jvforN75353, l_groupList
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_GROUP := e"Group: "
        l_SPACE := CommonSeps_jcls():getInstance_0():f_SPACE
        l_TOTAL_LABEL := CommonLabels_jcls():getInstance_0():f_TOTAL_LABEL
        l_size := Self:f_list:size_0()
        l_index := JR_I32( l_size - 1 )
        jvforN75353 := .T.
        DO WHILE IIF( jvforN75353, ( jvforN75353 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_groupList := Self:f_list:f_objectArray[ l_index + 1 ]
            l_stringBuffer:append_1( l_GROUP )
            l_stringBuffer:appendint_1( l_index )
            l_stringBuffer:append_1( l_SPACE )
            l_stringBuffer:append_1( l_TOTAL_LABEL )
            l_stringBuffer:appendint_1( l_groupList:size_0() )
            l_stringBuffer:append_1( l_SPACE )
        ENDDO
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"log" )
    RETURN NIL



