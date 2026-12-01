// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition
#include "hbclass.ch"

CREATE CLASS ColorAtActionScriptConditionJPanel INHERIT JPanel
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_colorAtActionScriptConditionInterface
   VAR f_blueJLabel
   VAR f_colorAtActionJButton
   VAR f_colorAtActionJDialog
   VAR f_colorAtXJTextField
   VAR f_colorAtYJTextField
   VAR f_colorRangeJLabel
   VAR f_greenJLabel
   VAR f_jLabel1
   VAR f_locationJLabel
   VAR f_maxBlueJTextField
   VAR f_maxGreenJTextField
   VAR f_maxJLabel
   VAR f_maxRedJTextField
   VAR f_minBlueJTextField
   VAR f_minGreenJTextField
   VAR f_minJLabel
   VAR f_minRedJTextField
   VAR f_okJButton
   VAR f_redJLabel
   VAR f_titleJLabel
   VAR f_xJLabel
   VAR f_yJLabel
   MESSAGE initFields_ColorAtActionScriptCo_e9459d9f6f METHOD jm1()
   MESSAGE jinit_ColorAtActionScriptConditionJPanel_1 METHOD jm2(l_colorAtActionScriptConditionInterface)
   METHOD set_0()
   METHOD update_0()
   METHOD getColorAtXJTextField_0()
   METHOD setColorAtXJTextField_1(l_colorAtXJTextField)
   METHOD getColorAtYJTextField_0()
   METHOD setColorAtYJTextField_1(l_colorAtYJTextField)
   METHOD getMaxBlueJTextField_0()
   METHOD setMaxBlueJTextField_1(l_maxBlueJTextField)
   METHOD getMaxGreenJTextField_0()
   METHOD setMaxGreenJTextField_1(l_maxGreenJTextField)
   METHOD getMaxRedJTextField_0()
   METHOD setMaxRedJTextField_1(l_maxRedJTextField)
   METHOD getMinBlueJTextField_0()
   METHOD setMinBlueJTextField_1(l_minBlueJTextField)
   METHOD getMinGreenJTextField_0()
   METHOD setMinGreenJTextField_1(l_minGreenJTextField)
   METHOD getMinRedJTextField_0()
   METHOD setMinRedJTextField_1(l_minRedJTextField)
   METHOD getYJLabel_0()
   METHOD setYJLabel_1(l_yJLabel)
   METHOD getColorAtActionJDialog_0()
   METHOD setColorAtActionJDialog_1(l_colorAtActionJDialog)
   METHOD initComponents_0()
   METHOD okJButtonActionPerformed_1(l_evt)
   MESSAGE colorAtActionJButtonActionPerformed_1 METHOD jm3(l_evt)
ENDCLASS

CREATE CLASS ColorAtActionScriptConditionJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ColorAtActionScriptConditionJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorAtActionScriptConditionJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorAtActionScriptConditionJPanel_jstatics
   RETURN Self

METHOD jm1() CLASS ColorAtActionScriptConditionJPanel
   ColorAtActionScriptConditionJPanel_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_colorAtActionScriptConditionInterface) CLASS ColorAtActionScriptConditionJPanel
   ::JPanel:jinit_JPanel_0()
   ::initFields_ColorAtActionScriptCo_e9459d9f6f()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ::initComponents_0()
        Self:f_colorAtActionScriptConditionInterface := l_colorAtActionScriptConditionInterface
        ::set_0()
   RETURN Self

    
METHOD set_0() CLASS ColorAtActionScriptConditionJPanel
   LOCAL l_colorRangeInterface
        l_colorRangeInterface := Self:f_colorAtActionScriptConditionInterface:getColorRangeInterface_0()
        ::getMinRedJTextField_0():setText_1( Integer_jcls():toString_1( l_colorRangeInterface:getMinRed_0() ) )
        ::getMaxRedJTextField_0():setText_1( Integer_jcls():toString_1( l_colorRangeInterface:getMaxRed_0() ) )
        ::getMinGreenJTextField_0():setText_1( Integer_jcls():toString_1( l_colorRangeInterface:getMinGreen_0() ) )
        ::getMaxGreenJTextField_0():setText_1( Integer_jcls():toString_1( l_colorRangeInterface:getMaxGreen_0() ) )
        ::getMinBlueJTextField_0():setText_1( Integer_jcls():toString_1( l_colorRangeInterface:getMinBlue_0() ) )
        ::getMaxBlueJTextField_0():setText_1( Integer_jcls():toString_1( l_colorRangeInterface:getMaxBlue_0() ) )
        ::getColorAtXJTextField_0():setText_1( Integer_jcls():toString_1( Self:f_colorAtActionScriptConditionInterface:getPoint_0():f_x ) )
        ::getColorAtYJTextField_0():setText_1( Integer_jcls():toString_1( Self:f_colorAtActionScriptConditionInterface:getPoint_0():f_y ) )
        Self:f_colorAtActionScriptConditionInterface:log_0()
    RETURN NIL

    
METHOD update_0() CLASS ColorAtActionScriptConditionJPanel
   LOCAL l_colorRangeInterface, l_xString, l_yString
        l_colorRangeInterface := Self:f_colorAtActionScriptConditionInterface:getColorRangeInterface_0()
        l_colorRangeInterface:setMinRed_1( Integer_jcls():valueOf_1( ::getMinRedJTextField_0():getText_0() ):intValue_0() )
        l_colorRangeInterface:setMaxRed_1( Integer_jcls():valueOf_1( ::getMaxRedJTextField_0():getText_0() ):intValue_0() )
        l_colorRangeInterface:setMinGreen_1( Integer_jcls():valueOf_1( ::getMinGreenJTextField_0():getText_0() ):intValue_0() )
        l_colorRangeInterface:setMaxGreen_1( Integer_jcls():valueOf_1( ::getMaxGreenJTextField_0():getText_0() ):intValue_0() )
        l_colorRangeInterface:setMinBlue_1( Integer_jcls():valueOf_1( ::getMinBlueJTextField_0():getText_0() ):intValue_0() )
        l_colorRangeInterface:setMaxBlue_1( Integer_jcls():valueOf_1( ::getMaxBlueJTextField_0():getText_0() ):intValue_0() )
        l_xString := ::getColorAtXJTextField_0():getText_0()
        IF ( ( ! StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_xString ) ) .AND. StringValidationUtil_jcls():getInstance_0():isNumber_1( l_xString ) )
            Self:f_colorAtActionScriptConditionInterface:getPoint_0():f_x := Integer_jcls():parseInt_1( l_xString )
        ENDIF
        l_yString := ::getColorAtYJTextField_0():getText_0()
        IF ( ( ! StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_yString ) ) .AND. StringValidationUtil_jcls():getInstance_0():isNumber_1( l_yString ) )
            Self:f_colorAtActionScriptConditionInterface:getPoint_0():f_y := Integer_jcls():parseInt_1( l_xString )
        ENDIF
        Self:f_colorAtActionScriptConditionInterface:log_0()
    RETURN NIL

    
METHOD getColorAtXJTextField_0() CLASS ColorAtActionScriptConditionJPanel
        RETURN Self:f_colorAtXJTextField

    
METHOD setColorAtXJTextField_1(l_colorAtXJTextField) CLASS ColorAtActionScriptConditionJPanel
        Self:f_colorAtXJTextField := l_colorAtXJTextField
    RETURN NIL

    
METHOD getColorAtYJTextField_0() CLASS ColorAtActionScriptConditionJPanel
        RETURN Self:f_colorAtYJTextField

    
METHOD setColorAtYJTextField_1(l_colorAtYJTextField) CLASS ColorAtActionScriptConditionJPanel
        Self:f_colorAtYJTextField := l_colorAtYJTextField
    RETURN NIL

    
METHOD getMaxBlueJTextField_0() CLASS ColorAtActionScriptConditionJPanel
        RETURN Self:f_maxBlueJTextField

    
METHOD setMaxBlueJTextField_1(l_maxBlueJTextField) CLASS ColorAtActionScriptConditionJPanel
        Self:f_maxBlueJTextField := l_maxBlueJTextField
    RETURN NIL

    
METHOD getMaxGreenJTextField_0() CLASS ColorAtActionScriptConditionJPanel
        RETURN Self:f_maxGreenJTextField

    
METHOD setMaxGreenJTextField_1(l_maxGreenJTextField) CLASS ColorAtActionScriptConditionJPanel
        Self:f_maxGreenJTextField := l_maxGreenJTextField
    RETURN NIL

    
METHOD getMaxRedJTextField_0() CLASS ColorAtActionScriptConditionJPanel
        RETURN Self:f_maxRedJTextField

    
METHOD setMaxRedJTextField_1(l_maxRedJTextField) CLASS ColorAtActionScriptConditionJPanel
        Self:f_maxRedJTextField := l_maxRedJTextField
    RETURN NIL

    
METHOD getMinBlueJTextField_0() CLASS ColorAtActionScriptConditionJPanel
        RETURN Self:f_minBlueJTextField

    
METHOD setMinBlueJTextField_1(l_minBlueJTextField) CLASS ColorAtActionScriptConditionJPanel
        Self:f_minBlueJTextField := l_minBlueJTextField
    RETURN NIL

    
METHOD getMinGreenJTextField_0() CLASS ColorAtActionScriptConditionJPanel
        RETURN Self:f_minGreenJTextField

    
METHOD setMinGreenJTextField_1(l_minGreenJTextField) CLASS ColorAtActionScriptConditionJPanel
        Self:f_minGreenJTextField := l_minGreenJTextField
    RETURN NIL

    
METHOD getMinRedJTextField_0() CLASS ColorAtActionScriptConditionJPanel
        RETURN Self:f_minRedJTextField

    
METHOD setMinRedJTextField_1(l_minRedJTextField) CLASS ColorAtActionScriptConditionJPanel
        Self:f_minRedJTextField := l_minRedJTextField
    RETURN NIL

    
METHOD getYJLabel_0() CLASS ColorAtActionScriptConditionJPanel
        RETURN Self:f_yJLabel

    
METHOD setYJLabel_1(l_yJLabel) CLASS ColorAtActionScriptConditionJPanel
        Self:f_yJLabel := l_yJLabel
    RETURN NIL

    
METHOD getColorAtActionJDialog_0() CLASS ColorAtActionScriptConditionJPanel
        RETURN Self:f_colorAtActionJDialog

    
METHOD setColorAtActionJDialog_1(l_colorAtActionJDialog) CLASS ColorAtActionScriptConditionJPanel
        Self:f_colorAtActionJDialog := l_colorAtActionJDialog
    RETURN NIL

    
METHOD initComponents_0() CLASS ColorAtActionScriptConditionJPanel
   LOCAL l_colorAtActionJDialogLayout, l_layout
        Self:f_colorAtActionJDialog := JDialog():jinit_JDialog_0()
        Self:f_titleJLabel := JLabel():jinit_JLabel_0()
        Self:f_locationJLabel := JLabel():jinit_JLabel_0()
        Self:f_colorAtXJTextField := JTextField():jinit_JTextField_0()
        Self:f_xJLabel := JLabel():jinit_JLabel_0()
        Self:f_yJLabel := JLabel():jinit_JLabel_0()
        Self:f_colorAtYJTextField := JTextField():jinit_JTextField_0()
        Self:f_colorRangeJLabel := JLabel():jinit_JLabel_0()
        Self:f_redJLabel := JLabel():jinit_JLabel_0()
        Self:f_minJLabel := JLabel():jinit_JLabel_0()
        Self:f_maxJLabel := JLabel():jinit_JLabel_0()
        Self:f_greenJLabel := JLabel():jinit_JLabel_0()
        Self:f_blueJLabel := JLabel():jinit_JLabel_0()
        Self:f_minRedJTextField := JTextField():jinit_JTextField_0()
        Self:f_maxRedJTextField := JTextField():jinit_JTextField_0()
        Self:f_maxGreenJTextField := JTextField():jinit_JTextField_0()
        Self:f_minBlueJTextField := JTextField():jinit_JTextField_0()
        Self:f_maxBlueJTextField := JTextField():jinit_JTextField_0()
        Self:f_okJButton := JButton():jinit_JButton_0()
        Self:f_minGreenJTextField := JTextField():jinit_JTextField_0()
        Self:f_colorAtActionJButton := JButton():jinit_JButton_0()
        Self:f_jLabel1 := JLabel():jinit_JLabel_0()
        Self:f_colorAtActionJDialog:setMinimumSize_1( Dimension():jinit_Dimension_2( 350, 250 ) )
        Self:f_titleJLabel:setText_1( e"              Color At Action Options            " )
        Self:f_locationJLabel:setText_1( e"Location:" )
        Self:f_xJLabel:setText_1( e"X:" )
        Self:f_yJLabel:setText_1( e"Y:" )
        Self:f_colorRangeJLabel:setText_1( e"Color Range" )
        Self:f_redJLabel:setText_1( e"Red:" )
        Self:f_minJLabel:setText_1( e"Minimum" )
        Self:f_maxJLabel:setText_1( e"Maximum" )
        Self:f_greenJLabel:setText_1( e"Green:" )
        Self:f_blueJLabel:setText_1( e"Blue:" )
        Self:f_okJButton:setText_1( e"OK" )
        Self:f_okJButton:addActionListener_1( ColorAtActionScriptConditionJPan_4f23a46806():jinit_ColorAtActionScriptConditi_b5983498f3( Self ) )
        l_colorAtActionJDialogLayout := GroupLayout():jinit_GroupLayout_1( Self:f_colorAtActionJDialog:getContentPane_0() )
        Self:f_colorAtActionJDialog:getContentPane_0():setLayout_1( l_colorAtActionJDialogLayout )
        l_colorAtActionJDialogLayout:setHorizontalGroup_1( l_colorAtActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_colorAtActionJDialogLayout:createSequentialGroup_0():addContainerGap_0():addGroup_1( l_colorAtActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_colorAtActionJDialogLayout:createSequentialGroup_0():addGroup_1( l_colorAtActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_TRAILING ):addComponent_1( ::f_okJButton ):addGroup_1( l_colorAtActionJDialogLayout:createSequentialGroup_0():addGroup_1( l_colorAtActionJDialogLayout:createParallelGroup_2( GroupLayout_jcls():f_Alignment:f_LEADING, .F. ):addGroup_1( l_colorAtActionJDialogLayout:createSequentialGroup_0():addGroup_1( l_colorAtActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_1( ::f_blueJLabel ):addComponent_1( ::f_greenJLabel ):addComponent_1( ::f_redJLabel ):addComponent_1( ::f_colorRangeJLabel ) ):addGap_3( 29, 29, 29 ) ):addGroup_2( GroupLayout_jcls():f_Alignment:f_TRAILING, l_colorAtActionJDialogLayout:createSequentialGroup_0():addComponent_1( ::f_locationJLabel ):addPreferredGap_3( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED, GroupLayout_jcls():f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ):addComponent_1( ::f_xJLabel ):addGap_3( 18, 18, 18 ) ) ):addGroup_1( l_colorAtActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_4( ::f_minBlueJTextField, GroupLayout_jcls():f_DEFAULT_SIZE, 40, Short_jcls():f_MAX_VALUE ):addComponent_4( ::f_minGreenJTextField, GroupLayout_jcls():f_DEFAULT_SIZE, 40, Short_jcls():f_MAX_VALUE ):addComponent_5( ::f_minJLabel, GroupLayout_jcls():f_Alignment:f_TRAILING, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ):addComponent_4( ::f_minRedJTextField, GroupLayout_jcls():f_DEFAULT_SIZE, 40, Short_jcls():f_MAX_VALUE ):addComponent_4( ::f_colorAtXJTextField, GroupLayout_jcls():f_DEFAULT_SIZE, 40, Short_jcls():f_MAX_VALUE ) ):addGap_3( 16, 16, 16 ) ) ):addGap_3( 6, 6, 6 ):addComponent_1( ::f_yJLabel ):addGap_3( 24, 24, 24 ):addGroup_1( l_colorAtActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_TRAILING ):addComponent_5( ::f_maxJLabel, GroupLayout_jcls():f_Alignment:f_LEADING, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ):addGroup_2( GroupLayout_jcls():f_Alignment:f_LEADING, l_colorAtActionJDialogLayout:createSequentialGroup_0():addGap_3( 1, 1, 1 ):addGroup_1( l_colorAtActionJDialogLayout:createParallelGroup_2( GroupLayout_jcls():f_Alignment:f_LEADING, .F. ):addComponent_2( ::f_maxBlueJTextField, GroupLayout_jcls():f_Alignment:f_TRAILING ):addComponent_5( ::f_maxRedJTextField, GroupLayout_jcls():f_Alignment:f_TRAILING, GroupLayout_jcls():f_DEFAULT_SIZE, 43, Short_jcls():f_MAX_VALUE ):addComponent_5( ::f_maxGreenJTextField, GroupLayout_jcls():f_Alignment:f_TRAILING, GroupLayout_jcls():f_PREFERRED_SIZE, 43, GroupLayout_jcls():f_PREFERRED_SIZE ) ) ):addComponent_5( ::f_colorAtYJTextField, GroupLayout_jcls():f_Alignment:f_LEADING, GroupLayout_jcls():f_DEFAULT_SIZE, 44, Short_jcls():f_MAX_VALUE ) ):addGap_3( 22, 22, 22 ) ):addGroup_2( GroupLayout_jcls():f_Alignment:f_TRAILING, l_colorAtActionJDialogLayout:createSequentialGroup_0():addComponent_1( ::f_titleJLabel ):addGap_3( 33, 33, 33 ) ) ) ) )
        l_colorAtActionJDialogLayout:setVerticalGroup_1( l_colorAtActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_colorAtActionJDialogLayout:createSequentialGroup_0():addContainerGap_0():addComponent_1( ::f_titleJLabel ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_colorAtActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_colorAtActionJDialogLayout:createSequentialGroup_0():addGap_3( 15, 15, 15 ):addGroup_1( l_colorAtActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_xJLabel ):addComponent_1( ::f_locationJLabel ):addComponent_4( ::f_colorAtXJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_1( ::f_yJLabel ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_colorAtActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_minJLabel ):addComponent_1( ::f_colorRangeJLabel ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_colorAtActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_4( ::f_minRedJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_1( ::f_redJLabel ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_colorAtActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_greenJLabel ):addComponent_4( ::f_minGreenJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_colorAtActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_blueJLabel ):addComponent_4( ::f_minBlueJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addPreferredGap_3( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED, 17, Short_jcls():f_MAX_VALUE ):addComponent_1( ::f_okJButton ) ):addGroup_1( l_colorAtActionJDialogLayout:createSequentialGroup_0():addGap_3( 14, 14, 14 ):addComponent_4( ::f_colorAtYJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_maxJLabel ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_maxRedJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_maxGreenJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_maxBlueJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ) ):addContainerGap_0() ) )
        ::setPreferredSize_1( Dimension():jinit_Dimension_2( 100, 0 ) )
        Self:f_colorAtActionJButton:setText_1( e"Edit" )
        Self:f_colorAtActionJButton:addActionListener_1( ColorAtActionScriptConditionJPan_4f23a46807():jinit_ColorAtActionScriptConditi_b598349cb4( Self ) )
        Self:f_jLabel1:setText_1( e"Color At:" )
        l_layout := GroupLayout():jinit_GroupLayout_1( Self )
        ::setLayout_1( l_layout )
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addComponent_1( ::f_jLabel1 ):addPreferredGap_3( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED, 15, Short_jcls():f_MAX_VALUE ):addComponent_1( ::f_colorAtActionJButton ) ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel1 ):addComponent_1( ::f_colorAtActionJButton ) ) )
    RETURN NIL

    
METHOD okJButtonActionPerformed_1(l_evt) CLASS ColorAtActionScriptConditionJPanel
        ::update_0()
        ::getColorAtActionJDialog_0():setVisible_1( .F. )
    RETURN NIL

    
METHOD jm3(l_evt) CLASS ColorAtActionScriptConditionJPanel
        ::getColorAtActionJDialog_0():setVisible_1( .T. )
    RETURN NIL


CREATE CLASS ColorAtActionScriptConditionJPan_4f23a46806 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ColorAtActionScriptCo_1f9cc373da METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ColorAtActionScriptConditi_b5983498f3 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ColorAtActionScriptConditionJPan_4f23a46806_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ColorAtActionScriptConditionJPan_4f23a46806_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorAtActionScriptConditionJPan_4f23a46806_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorAtActionScriptConditionJPan_4f23a46806_jstatics
   RETURN Self

METHOD jm1() CLASS ColorAtActionScriptConditionJPan_4f23a46806
   ColorAtActionScriptConditionJPan_4f23a46806_jcls()
   RETURN Self

METHOD jifaces() CLASS ColorAtActionScriptConditionJPan_4f23a46806
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ColorAtActionScriptConditionJPan_4f23a46806
   ::JObject:jinit_JObject_0()
   ::initFields_ColorAtActionScriptCo_1f9cc373da()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ColorAtActionScriptConditionJPan_4f23a46806
            ::f_jouter:okJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS ColorAtActionScriptConditionJPan_4f23a46807 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ColorAtActionScriptCo_1f9cc373db METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ColorAtActionScriptConditi_b598349cb4 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ColorAtActionScriptConditionJPan_4f23a46807_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ColorAtActionScriptConditionJPan_4f23a46807_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorAtActionScriptConditionJPan_4f23a46807_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorAtActionScriptConditionJPan_4f23a46807_jstatics
   RETURN Self

METHOD jm1() CLASS ColorAtActionScriptConditionJPan_4f23a46807
   ColorAtActionScriptConditionJPan_4f23a46807_jcls()
   RETURN Self

METHOD jifaces() CLASS ColorAtActionScriptConditionJPan_4f23a46807
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ColorAtActionScriptConditionJPan_4f23a46807
   ::JObject:jinit_JObject_0()
   ::initFields_ColorAtActionScriptCo_1f9cc373db()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ColorAtActionScriptConditionJPan_4f23a46807
            ::f_jouter:colorAtActionJButtonActionPerformed_1( l_evt )
        RETURN NIL



