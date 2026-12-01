// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
#include "hbclass.ch"

CREATE CLASS RemoveActionScriptItemJPanel INHERIT Panel
   VAR f_logUtil
   VAR f_genericProfileActionJPanel
   VAR f_profileActionScriptConditionInterface
   VAR f_removeJButton
   MESSAGE initFields_RemoveActionScriptItemJPanel METHOD jm1()
   MESSAGE jinit_RemoveActionScriptItemJPanel_2 METHOD jm2(l_genericProfileActionJPanel, l_profileActionScriptConditionInterface)
   METHOD initComponents_0()
   METHOD removeJButtonActionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS RemoveActionScriptItemJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RemoveActionScriptItemJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RemoveActionScriptItemJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RemoveActionScriptItemJPanel_jstatics
   RETURN Self

METHOD jm1() CLASS RemoveActionScriptItemJPanel
   RemoveActionScriptItemJPanel_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_genericProfileActionJPanel, l_profileActionScriptConditionInterface) CLASS RemoveActionScriptItemJPanel
   ::Panel:jinit_Panel_0()
   ::initFields_RemoveActionScriptItemJPanel()
        ::initComponents_0()
        Self:f_genericProfileActionJPanel := l_genericProfileActionJPanel
        Self:f_profileActionScriptConditionInterface := l_profileActionScriptConditionInterface
   RETURN Self

    
METHOD initComponents_0() CLASS RemoveActionScriptItemJPanel
        Self:f_removeJButton := JButton():jinit_JButton_0()
        ::setLayout_1( GridLayout():jinit_GridLayout_0() )
        Self:f_removeJButton:setText_1( e"Remove" )
        Self:f_removeJButton:addActionListener_1( RemoveActionScriptItemJPanel_Rem_6da2f3ddc6():jinit_RemoveActionScriptItemJPan_7e5ce99f33( Self ) )
        ::add_1( Self:f_removeJButton )
    RETURN NIL

    
METHOD removeJButtonActionPerformed_1(l_evt) CLASS RemoveActionScriptItemJPanel
   LOCAL l_genericProfileAction
        l_genericProfileAction := Self:f_genericProfileActionJPanel:getGenericProfileAction_0()
        IF ( l_genericProfileAction == NIL )
            Self:f_logUtil:putF_3( e"GenericProfileAction was null", Self, e"removeJButtonActionPerformed" )
            RETURN NIL
        ENDIF
        l_genericProfileAction:getGenericProfileActionScript_0():removeCondition_1( Self:f_profileActionScriptConditionInterface )
        Self:f_genericProfileActionJPanel:updateProfileActionUI_0()
    RETURN NIL


CREATE CLASS RemoveActionScriptItemJPanel_Rem_6da2f3ddc6 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_RemoveActionScriptIte_1fa007079a METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_RemoveActionScriptItemJPan_7e5ce99f33 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS RemoveActionScriptItemJPanel_Rem_6da2f3ddc6_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RemoveActionScriptItemJPanel_Rem_6da2f3ddc6_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RemoveActionScriptItemJPanel_Rem_6da2f3ddc6_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RemoveActionScriptItemJPanel_Rem_6da2f3ddc6_jstatics
   RETURN Self

METHOD jm1() CLASS RemoveActionScriptItemJPanel_Rem_6da2f3ddc6
   RemoveActionScriptItemJPanel_Rem_6da2f3ddc6_jcls()
   RETURN Self

METHOD jifaces() CLASS RemoveActionScriptItemJPanel_Rem_6da2f3ddc6
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS RemoveActionScriptItemJPanel_Rem_6da2f3ddc6
   ::JObject:jinit_JObject_0()
   ::initFields_RemoveActionScriptIte_1fa007079a()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS RemoveActionScriptItemJPanel_Rem_6da2f3ddc6
            ::f_jouter:removeJButtonActionPerformed_1( l_evt )
        RETURN NIL



