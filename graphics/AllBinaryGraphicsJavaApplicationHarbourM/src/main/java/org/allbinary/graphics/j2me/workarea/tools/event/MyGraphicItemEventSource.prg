// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.tools.event
#include "hbclass.ch"

CREATE CLASS MyGraphicItemEventSource INHERIT JObject
   VAR f_command
   VAR f_treeNode
   VAR f_angle INIT 0.0
   METHOD initFields_MyGraphicItemEventSource()
   METHOD jinit_MyGraphicItemEventSource_2(l_command, l_treeNode)
   METHOD jinit_MyGraphicItemEventSource_3(l_command, l_angle, l_treeNode)
   METHOD getCommand_0()
   METHOD getTreeNode_0()
   METHOD getAngle_0()
   METHOD setAngle_1(l_angle)
ENDCLASS

CREATE CLASS MyGraphicItemEventSource_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyGraphicItemEventSource_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyGraphicItemEventSource_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyGraphicItemEventSource_jstatics
   RETURN Self

METHOD initFields_MyGraphicItemEventSource() CLASS MyGraphicItemEventSource
   MyGraphicItemEventSource_jcls()
    ::f_angle := 0.0
   RETURN Self

    
METHOD jinit_MyGraphicItemEventSource_2(l_command, l_treeNode) CLASS MyGraphicItemEventSource
   ::JObject:jinit_JObject_0()
   ::initFields_MyGraphicItemEventSource()
        Self:f_command := l_command
        Self:f_treeNode := l_treeNode
   RETURN Self

    
METHOD jinit_MyGraphicItemEventSource_3(l_command, l_angle, l_treeNode) CLASS MyGraphicItemEventSource
   ::JObject:jinit_JObject_0()
   ::initFields_MyGraphicItemEventSource()
        Self:f_command := l_command
        Self:f_treeNode := l_treeNode
        ::setAngle_1( l_angle )
   RETURN Self

    
METHOD getCommand_0() CLASS MyGraphicItemEventSource
        RETURN Self:f_command

    
METHOD getTreeNode_0() CLASS MyGraphicItemEventSource
        RETURN Self:f_treeNode

    
METHOD getAngle_0() CLASS MyGraphicItemEventSource
        RETURN Self:f_angle

    
METHOD setAngle_1(l_angle) CLASS MyGraphicItemEventSource
        Self:f_angle := l_angle
    RETURN NIL



