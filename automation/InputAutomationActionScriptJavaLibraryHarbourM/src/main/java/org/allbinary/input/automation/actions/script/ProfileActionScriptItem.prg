// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script
#include "hbclass.ch"

CREATE CLASS ProfileActionScriptItem INHERIT DefaultMutableTreeNode
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_jPopupMenu
   METHOD initFields_ProfileActionScriptItem()
   METHOD jifaces()
   METHOD jinit_ProfileActionScriptItem_2(l_label, l_node)
   METHOD jinit_ProfileActionScriptItem_1(l_label)
   METHOD init_0()
   METHOD process_1(l_frame)
   METHOD getJPopupMenu_0()
   METHOD showDialog_0()
   METHOD actionPerformed_1(l_actionEvent)
   METHOD setJPopupMenu_1(l_jPopupMenu)
ENDCLASS

CREATE CLASS ProfileActionScriptItem_jstatics
   VAR f_EDIT INIT e"Edit"
   VAR f_DELETE INIT e"Delete"
   VAR f_NEW_CONDITION INIT e"New Condition"
   VAR f_NEW_INPUT INIT e"New Input"
   VAR f_NEW_OUTPUT INIT e"New Output"
   VAR f_NEW_COLOR_AT INIT e"Color At"
   VAR f_NEW_TIME_INTERVAL INIT e"Time Interval"
   VAR f_NEW_ALWAYS INIT e"Always On/Off"
   VAR f_NEW_KEY_INPUT INIT e"Key"
   VAR f_NEW_MOUSE_INPUT INIT e"Mouse"
   VAR f_NEW_JOYSTICK_INPUT INIT e"Joystick"
   VAR f_NEW_IMAGE_OUTPUT INIT e"Image"
   METHOD jclinit()
ENDCLASS

FUNCTION ProfileActionScriptItem_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProfileActionScriptItem_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProfileActionScriptItem_jstatics
   RETURN Self

METHOD initFields_ProfileActionScriptItem() CLASS ProfileActionScriptItem
   ProfileActionScriptItem_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS ProfileActionScriptItem
   RETURN " ProfileActionScriptItemInterface ActionListener " + ::DefaultMutableTreeNode:jifaces()

    
METHOD jinit_ProfileActionScriptItem_2(l_label, l_node) CLASS ProfileActionScriptItem
        ::DefaultMutableTreeNode:jinit_DefaultMutableTreeNode_1( l_label )
        ::initFields_ProfileActionScriptItem()
        ::init_0()
        Self:f_logUtil:putF_3( ( e"Label: " + l_label ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
   RETURN Self

    
METHOD jinit_ProfileActionScriptItem_1(l_label) CLASS ProfileActionScriptItem
        ::DefaultMutableTreeNode:jinit_DefaultMutableTreeNode_1( l_label )
        ::initFields_ProfileActionScriptItem()
        ::init_0()
        Self:f_logUtil:putF_3( ( e"Label: " + l_label ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
   RETURN Self

    
METHOD init_0() CLASS ProfileActionScriptItem
   LOCAL l_jMenuItemEdit, l_jMenuItemDelete
        ::setJPopupMenu_1( JPopupMenu():jinit_JPopupMenu_0() )
        l_jMenuItemEdit := JMenuItem():jinit_JMenuItem_1( ProfileActionScriptItem_jcls():f_EDIT )
        l_jMenuItemDelete := JMenuItem():jinit_JMenuItem_1( ProfileActionScriptItem_jcls():f_DELETE )
        l_jMenuItemEdit:addActionListener_1( Self )
        l_jMenuItemDelete:addActionListener_1( Self )
        ::getJPopupMenu_0():add_1( l_jMenuItemEdit )
        ::getJPopupMenu_0():add_1( l_jMenuItemDelete )
    RETURN NIL

    
METHOD process_1(l_frame) CLASS ProfileActionScriptItem
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getJPopupMenu_0() CLASS ProfileActionScriptItem
        RETURN Self:f_jPopupMenu

    
METHOD showDialog_0() CLASS ProfileActionScriptItem
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD actionPerformed_1(l_actionEvent) CLASS ProfileActionScriptItem
        IF ( l_actionEvent:getActionCommand_0():compareTo_1( ProfileActionScriptItem_jcls():f_EDIT ) == 0 )
            ::showDialog_0()
        ENDIF
    RETURN NIL

    
METHOD setJPopupMenu_1(l_jPopupMenu) CLASS ProfileActionScriptItem
        Self:f_jPopupMenu := l_jPopupMenu
    RETURN NIL



