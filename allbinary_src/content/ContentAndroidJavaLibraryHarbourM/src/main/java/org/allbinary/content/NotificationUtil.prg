// Generated Code Do Not Modify
// package org.allbinary.content
#include "hbclass.ch"

CREATE CLASS NotificationUtil INHERIT JObject
   VAR f_logUtil
   VAR f_notificationManager
   VAR f_notificationBuilder
   METHOD initFields_NotificationUtil()
   METHOD jinit_NotificationUtil_0()
   METHOD notify_3(l_command, l_resource, l_message)
ENDCLASS

CREATE CLASS NotificationUtil_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NotificationUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NotificationUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NotificationUtil_jstatics
    ::f_SINGLETON := NotificationUtil():jinit_NotificationUtil_0()
   RETURN Self

METHOD initFields_NotificationUtil() CLASS NotificationUtil
   NotificationUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_notificationManager := ResourceUtil_jcls():getInstance_0():getContext_0():getSystemService_1( Context_jcls():f_NOTIFICATION_SERVICE )
   RETURN Self

    
METHOD getInstance_0() CLASS NotificationUtil_jstatics
        RETURN NotificationUtil_jcls():f_SINGLETON

    
METHOD jinit_NotificationUtil_0() CLASS NotificationUtil
   LOCAL l_SDK_VERSION
   ::JObject:jinit_JObject_0()
   ::initFields_NotificationUtil()
        l_SDK_VERSION := AndroidInfoFactory_jcls():getInstance_0():getVersion_0()
        IF ( l_SDK_VERSION > 22 )
            Self:f_notificationBuilder := NotificationBuilderAPI23():jinit_NotificationBuilderAPI23_0()
        ELSE
            Self:f_notificationBuilder := NotificationBuilder_jcls():f_NULL_NOTIFICATION_BUILDER
        ENDIF
   RETURN Self

    
METHOD notify_3(l_command, l_resource, l_message) CLASS NotificationUtil
   LOCAL l_context, l_intent, l_integer, l_FLAG_IMMUTABLE, l_SDK_VERSION, l_pendingIntent, l_commonStrings
        l_context := ResourceUtil_jcls():getInstance_0():getContext_0()
        l_intent := CommandUriAction_jcls():getInstance_0():getIntent_1( l_command )
        l_integer := ResourceUtil_jcls():getInstance_0():getResourceId_1( l_resource )
        l_FLAG_IMMUTABLE := JR_I32( hb_bitShift( 1, hb_bitAnd( 26, 31 ) ) )
        l_SDK_VERSION := AndroidInfoFactory_jcls():getInstance_0():getVersion_0()
        l_pendingIntent := PendingIntent_jcls():getActivity_4( l_context, 0, l_intent, IIF( ( l_SDK_VERSION > 22 ), l_FLAG_IMMUTABLE, 0 ) )
        IF ( Self:f_notificationBuilder == NIL )
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:putF_3( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_NOT_IMPLEMENTED )
            RETURN NIL
        ENDIF
        Self:f_notificationBuilder:build_5( l_context, l_command, l_message, l_integer, l_pendingIntent )
    RETURN NIL



