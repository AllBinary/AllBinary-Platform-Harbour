// Generated Code Do Not Modify
// package org.allbinary.content
#include "hbclass.ch"

CREATE CLASS NotificationUtil INHERIT JObject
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
   RETURN Self

METHOD jinit_NotificationUtil_0() CLASS NotificationUtil
   ::JObject:jinit_JObject_0()
   ::initFields_NotificationUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS NotificationUtil_jstatics
        RETURN NotificationUtil_jcls():f_SINGLETON

    
METHOD notify_3(l_command, l_resource, l_message) CLASS NotificationUtil
    RETURN NIL



