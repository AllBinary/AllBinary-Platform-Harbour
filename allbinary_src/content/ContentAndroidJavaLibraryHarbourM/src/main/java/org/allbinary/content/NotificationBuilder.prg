// Generated Code Do Not Modify
// package org.allbinary.content
#include "hbclass.ch"

CREATE CLASS NotificationBuilder INHERIT JObject
   METHOD initFields_NotificationBuilder()
   METHOD jinit_NotificationBuilder_0()
   METHOD build_5(l_context, l_command, l_message, l_integer, l_pendingIntent)
ENDCLASS

CREATE CLASS NotificationBuilder_jstatics
   VAR f_NULL_NOTIFICATION_BUILDER
   METHOD jclinit()
ENDCLASS

FUNCTION NotificationBuilder_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NotificationBuilder_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NotificationBuilder_jstatics
    ::f_NULL_NOTIFICATION_BUILDER := NotificationBuilder():jinit_NotificationBuilder_0()
   RETURN Self

METHOD initFields_NotificationBuilder() CLASS NotificationBuilder
   NotificationBuilder_jcls()
   RETURN Self

METHOD jinit_NotificationBuilder_0() CLASS NotificationBuilder
   ::JObject:jinit_JObject_0()
   ::initFields_NotificationBuilder()
   RETURN Self

    
METHOD build_5(l_context, l_command, l_message, l_integer, l_pendingIntent) CLASS NotificationBuilder
        RETURN NullParcelable_jcls():f_NULL_PARCELABLE



