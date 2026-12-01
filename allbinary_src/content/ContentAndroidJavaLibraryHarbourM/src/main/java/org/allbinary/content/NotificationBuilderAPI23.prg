// Generated Code Do Not Modify
// package org.allbinary.content
#include "hbclass.ch"

CREATE CLASS NotificationBuilderAPI23 INHERIT NotificationBuilder
   METHOD initFields_NotificationBuilderAPI23()
   METHOD jinit_NotificationBuilderAPI23_0()
   METHOD build_5(l_context, l_command, l_message, l_integer, l_pendingIntent)
ENDCLASS

CREATE CLASS NotificationBuilderAPI23_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NotificationBuilderAPI23_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NotificationBuilderAPI23_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NotificationBuilderAPI23_jstatics
   RETURN Self

METHOD initFields_NotificationBuilderAPI23() CLASS NotificationBuilderAPI23
   NotificationBuilderAPI23_jcls()
   RETURN Self

METHOD jinit_NotificationBuilderAPI23_0() CLASS NotificationBuilderAPI23
   ::NotificationBuilder:jinit_NotificationBuilder_0()
   ::initFields_NotificationBuilderAPI23()
   RETURN Self

    
METHOD build_5(l_context, l_command, l_message, l_integer, l_pendingIntent) CLASS NotificationBuilderAPI23
   LOCAL l_notification
        l_notification := Builder():jinit_Builder_1( l_context ):setSmallIcon_1( l_integer:intValue_0() ):setTicker_1( l_message ):setWhen_1( System_jcls():currentTimeMillis_0() ):setContentTitle_1( l_command:getLabel_0() ):setContentText_1( l_message ):setContentIntent_1( l_pendingIntent ):build_0()
        RETURN l_notification



