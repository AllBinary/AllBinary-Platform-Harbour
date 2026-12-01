// Generated Code Do Not Modify
// package org.allbinary.content
#include "hbclass.ch"

CREATE CLASS NotificationUtil INHERIT JObject
   VAR f_notificationManager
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
    ::f_notificationManager := ResourceUtil_jcls():getInstance_0():getContext_0():getSystemService_1( Context_jcls():f_NOTIFICATION_SERVICE )
   RETURN Self

METHOD jinit_NotificationUtil_0() CLASS NotificationUtil
   ::JObject:jinit_JObject_0()
   ::initFields_NotificationUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS NotificationUtil_jstatics
        RETURN NotificationUtil_jcls():f_SINGLETON

    
METHOD notify_3(l_command, l_resource, l_message) CLASS NotificationUtil
   LOCAL l_context, l_intent, l_integer, l_notification, l_pendingIntent
        l_context := ResourceUtil_jcls():getInstance_0():getContext_0()
        l_intent := CommandUriAction_jcls():getInstance_0():getIntent_1( l_command )
        l_integer := ResourceUtil_jcls():getInstance_0():getResourceId_1( l_resource )
        l_notification := Notification():jinit_Notification_3( l_integer:intValue_0(), l_message, System_jcls():currentTimeMillis_0() )
        l_pendingIntent := PendingIntent_jcls():getActivity_4( l_context, 0, l_intent, 0 )
        l_notification:setLatestEventInfo_4( l_context, l_command:getLabel_0(), l_message, l_pendingIntent )
        Self:f_notificationManager:notify_2( TsUtil_jcls():getInstance_0():hashCode_1( l_command ), l_notification )
    RETURN NIL



