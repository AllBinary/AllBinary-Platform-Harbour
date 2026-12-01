// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition
#include "hbclass.ch"

CREATE CLASS TimeIntervalActionScriptConditionJPanel INHERIT JPanel
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_timeIntervalActionScriptConditionInterface
   VAR f_jLabel1
   VAR f_jLabel2
   VAR f_okJButton
   VAR f_timeIntervalActionJButton
   VAR f_timeIntervalActionJDialog
   VAR f_timeIntervalJTextField
   VAR f_titleJLabel
   MESSAGE initFields_TimeIntervalActionScr_d1de6b73f1 METHOD jm1()
   MESSAGE jinit_TimeIntervalActionScriptCo_0078b404ca METHOD jm2(l_timeIntervalActionScriptConditionInterface)
   METHOD set_0()
   METHOD update_0()
   MESSAGE getTimeIntervalJTextField_0 METHOD jm3()
   MESSAGE setTimeIntervalJTextField_1 METHOD jm4(l_timeIntervalJTextField)
   MESSAGE getTimeIntervalActionJDialog_0 METHOD jm5()
   MESSAGE setTimeIntervalActionJDialog_1 METHOD jm6(l_timeIntervalActionJDialog)
   METHOD initComponents_0()
   MESSAGE okJButtonActionPerformed_1 METHOD jm7(l_evt)
   MESSAGE timeIntervalActionJButtonActionPerformed_1 METHOD jm8(l_evt)
ENDCLASS

CREATE CLASS TimeIntervalActionScriptConditionJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TimeIntervalActionScriptConditionJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TimeIntervalActionScriptConditionJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TimeIntervalActionScriptConditionJPanel_jstatics
   RETURN Self

METHOD jm1() CLASS TimeIntervalActionScriptConditionJPanel
   TimeIntervalActionScriptConditionJPanel_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_timeIntervalActionScriptConditionInterface) CLASS TimeIntervalActionScriptConditionJPanel
   ::JPanel:jinit_JPanel_0()
   ::initFields_TimeIntervalActionScr_d1de6b73f1()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ::initComponents_0()
        Self:f_timeIntervalActionScriptConditionInterface := l_timeIntervalActionScriptConditionInterface
        ::set_0()
   RETURN Self

    
METHOD set_0() CLASS TimeIntervalActionScriptConditionJPanel
        ::getTimeIntervalJTextField_0():setText_1( Integer_jcls():toString_1( Self:f_timeIntervalActionScriptConditionInterface:getTimeDelayHelper_0():f_delay ) )
        Self:f_timeIntervalActionScriptConditionInterface:log_0()
    RETURN NIL

    
METHOD update_0() CLASS TimeIntervalActionScriptConditionJPanel
        Self:f_timeIntervalActionScriptConditionInterface:getTimeDelayHelper_0():f_delay := Integer_jcls():valueOf_1( ::getTimeIntervalJTextField_0():getText_0() )
        Self:f_timeIntervalActionScriptConditionInterface:log_0()
    RETURN NIL

    
METHOD jm3() CLASS TimeIntervalActionScriptConditionJPanel
        RETURN Self:f_timeIntervalJTextField

    
METHOD jm4(l_timeIntervalJTextField) CLASS TimeIntervalActionScriptConditionJPanel
        Self:f_timeIntervalJTextField := l_timeIntervalJTextField
    RETURN NIL

    
METHOD jm5() CLASS TimeIntervalActionScriptConditionJPanel
        RETURN Self:f_timeIntervalActionJDialog

    
METHOD jm6(l_timeIntervalActionJDialog) CLASS TimeIntervalActionScriptConditionJPanel
        Self:f_timeIntervalActionJDialog := l_timeIntervalActionJDialog
    RETURN NIL

    
METHOD initComponents_0() CLASS TimeIntervalActionScriptConditionJPanel
   LOCAL l_timeIntervalActionJDialogLayout, l_layout
        Self:f_timeIntervalActionJDialog := JDialog():jinit_JDialog_0()
        Self:f_titleJLabel := JLabel():jinit_JLabel_0()
        Self:f_okJButton := JButton():jinit_JButton_0()
        Self:f_jLabel2 := JLabel():jinit_JLabel_0()
        Self:f_timeIntervalJTextField := JTextField():jinit_JTextField_0()
        Self:f_timeIntervalActionJButton := JButton():jinit_JButton_0()
        Self:f_jLabel1 := JLabel():jinit_JLabel_0()
        Self:f_timeIntervalActionJDialog:setMinimumSize_1( Dimension():jinit_Dimension_2( 250, 150 ) )
        Self:f_titleJLabel:setText_1( e"Time Interval Condition Options" )
        Self:f_okJButton:setText_1( e"OK" )
        Self:f_okJButton:addActionListener_1( TimeIntervalActionScriptConditio_88d48fb9ec():jinit_TimeIntervalActionScriptCo_7dfbe81b99( Self ) )
        Self:f_jLabel2:setText_1( e"Time (ms):" )
        l_timeIntervalActionJDialogLayout := GroupLayout():jinit_GroupLayout_1( Self:f_timeIntervalActionJDialog:getContentPane_0() )
        Self:f_timeIntervalActionJDialog:getContentPane_0():setLayout_1( l_timeIntervalActionJDialogLayout )
        l_timeIntervalActionJDialogLayout:setHorizontalGroup_1( l_timeIntervalActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_timeIntervalActionJDialogLayout:createSequentialGroup_0():addGroup_1( l_timeIntervalActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_TRAILING ):addGroup_2( GroupLayout_jcls():f_Alignment:f_LEADING, l_timeIntervalActionJDialogLayout:createSequentialGroup_0():addGap_3( 82, 82, 82 ):addComponent_1( ::f_okJButton ) ):addGroup_2( GroupLayout_jcls():f_Alignment:f_LEADING, l_timeIntervalActionJDialogLayout:createSequentialGroup_0():addGap_3( 32, 32, 32 ):addGroup_1( l_timeIntervalActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_timeIntervalActionJDialogLayout:createSequentialGroup_0():addComponent_1( ::f_jLabel2 ):addGap_3( 16, 16, 16 ):addComponent_4( ::f_timeIntervalJTextField, GroupLayout_jcls():f_DEFAULT_SIZE, 85, Short_jcls():f_MAX_VALUE ) ):addComponent_1( ::f_titleJLabel ) ) ) ):addContainerGap_2( 36, Short_jcls():f_MAX_VALUE ) ) )
        l_timeIntervalActionJDialogLayout:setVerticalGroup_1( l_timeIntervalActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_timeIntervalActionJDialogLayout:createSequentialGroup_0():addContainerGap_0():addComponent_1( ::f_titleJLabel ):addGap_3( 20, 20, 20 ):addGroup_1( l_timeIntervalActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel2 ):addComponent_4( ::f_timeIntervalJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addGap_3( 15, 15, 15 ):addComponent_1( ::f_okJButton ):addContainerGap_0() ) )
        ::setMinimumSize_1( Dimension():jinit_Dimension_2( 100, 0 ) )
        Self:f_timeIntervalActionJButton:setText_1( e"Edit" )
        Self:f_timeIntervalActionJButton:addActionListener_1( TimeIntervalActionScriptConditio_88d48fb9ed():jinit_TimeIntervalActionScriptCo_7dfbe81f5a( Self ) )
        Self:f_jLabel1:setText_1( e"Time Interval:" )
        l_layout := GroupLayout():jinit_GroupLayout_1( Self )
        ::setLayout_1( l_layout )
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addComponent_1( ::f_jLabel1 ):addPreferredGap_3( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED, GroupLayout_jcls():f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ):addComponent_1( ::f_timeIntervalActionJButton ) ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel1 ):addComponent_1( ::f_timeIntervalActionJButton ) ) )
    RETURN NIL

    
METHOD jm7(l_evt) CLASS TimeIntervalActionScriptConditionJPanel
        ::update_0()
        ::getTimeIntervalActionJDialog_0():setVisible_1( .F. )
    RETURN NIL

    
METHOD jm8(l_evt) CLASS TimeIntervalActionScriptConditionJPanel
        ::getTimeIntervalActionJDialog_0():setVisible_1( .T. )
    RETURN NIL


CREATE CLASS TimeIntervalActionScriptConditio_88d48fb9ec INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_TimeIntervalActionScr_d0d4010cc0 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_TimeIntervalActionScriptCo_7dfbe81b99 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS TimeIntervalActionScriptConditio_88d48fb9ec_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TimeIntervalActionScriptConditio_88d48fb9ec_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TimeIntervalActionScriptConditio_88d48fb9ec_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TimeIntervalActionScriptConditio_88d48fb9ec_jstatics
   RETURN Self

METHOD jm1() CLASS TimeIntervalActionScriptConditio_88d48fb9ec
   TimeIntervalActionScriptConditio_88d48fb9ec_jcls()
   RETURN Self

METHOD jifaces() CLASS TimeIntervalActionScriptConditio_88d48fb9ec
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS TimeIntervalActionScriptConditio_88d48fb9ec
   ::JObject:jinit_JObject_0()
   ::initFields_TimeIntervalActionScr_d0d4010cc0()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS TimeIntervalActionScriptConditio_88d48fb9ec
            ::f_jouter:okJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS TimeIntervalActionScriptConditio_88d48fb9ed INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_TimeIntervalActionScr_d0d4010cc1 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_TimeIntervalActionScriptCo_7dfbe81f5a METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS TimeIntervalActionScriptConditio_88d48fb9ed_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TimeIntervalActionScriptConditio_88d48fb9ed_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TimeIntervalActionScriptConditio_88d48fb9ed_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TimeIntervalActionScriptConditio_88d48fb9ed_jstatics
   RETURN Self

METHOD jm1() CLASS TimeIntervalActionScriptConditio_88d48fb9ed
   TimeIntervalActionScriptConditio_88d48fb9ed_jcls()
   RETURN Self

METHOD jifaces() CLASS TimeIntervalActionScriptConditio_88d48fb9ed
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS TimeIntervalActionScriptConditio_88d48fb9ed
   ::JObject:jinit_JObject_0()
   ::initFields_TimeIntervalActionScr_d0d4010cc1()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS TimeIntervalActionScriptConditio_88d48fb9ed
            ::f_jouter:timeIntervalActionJButtonActionPerformed_1( l_evt )
        RETURN NIL



