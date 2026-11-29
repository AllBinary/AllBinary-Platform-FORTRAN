!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 legal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! 
! Created By: Travis Berthelot
!  
! Generated Code Do Not Modify
! package org.allbinary.input.automation.actions.script.condition.processors.input
module MouseActionScriptInputJPanel_m
  use JR_m
  use InputEvent_m
  use InputRobot_m
  use InputRobotFactory_m
  use TempInputRobotNames_m
  use LogUtil_m
  use StringValidationUtil_m
  use CommonLabels_m
  use CommonPhoneStrings_m
  use CommonStrings_m
  use Dimension_m
  use Insets_m
  use ActionEvent_m
  use ActionListener_m
  use Integer_m
  use Short_m
  use MouseActionScriptInputInterface_m
  use DefaultComboBoxModel_m
  use ComboBoxModel_m
  use Point_m
  implicit none

  type, extends(JPanel) :: MouseActionScriptInputJPanel
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(MouseActionScriptInputInterface), pointer :: f_mouseActionScriptInputInterface => null()
    class(JCheckBox), pointer :: f_button1JCheckBox => null()
    class(JCheckBox), pointer :: f_button2JCheckBox => null()
    class(JComboBox), pointer :: f_inputAutomationTypeJComboBox => null()
    class(JLabel), pointer :: f_inputTypeJLabel => null()
    class(JLabel), pointer :: f_jLabel1 => null()
    class(JLabel), pointer :: f_jLabel2 => null()
    class(JLabel), pointer :: f_jLabel3 => null()
    class(JLabel), pointer :: f_jLabel4 => null()
    class(JLabel), pointer :: f_jLabel5 => null()
    class(JLabel), pointer :: f_jLabel6 => null()
    class(JButton), pointer :: f_mouseActionJButton => null()
    class(JDialog), pointer :: f_mouseActionJDialog => null()
    class(JTextField), pointer :: f_mouseDelayJTextField => null()
    class(JTextField), pointer :: f_mouseXJTextField => null()
    class(JTextField), pointer :: f_mouseYJTextField => null()
    class(JButton), pointer :: f_okJButton => null()
    class(JLabel), pointer :: f_titleJLabel => null()
  contains
    procedure :: jm_set_0 => MouseActionScriptInputJPanel_jm_set_0
    procedure :: jm_updateInputType_0 => MouseActionScriptInputJPanel_jm_updateInputType_0
    procedure :: jm_update_0 => MouseActionScriptInputJPanel_jm_update_0
    procedure :: jm_getMouseActionJDialog_0 => MouseActionScriptInputJPanel_jm_getMouseActionJDialog_0
    procedure :: jm_setMouseActionJDialog_1 => MouseActionScriptInputJPanel_jm_setMouseActionJDialog_1
    procedure :: jm_initComponents_0 => MouseActionScriptInputJPanel_jm_initComponents_0
    procedure :: jm_button2JCheckBoxActionPerformed_1 => MouseActionScriptInputJPanel_jm_button2JCheckBoxAction_49d66734
    procedure :: jm_okJButtonActionPerformed_1 => MouseActionScriptInputJPanel_jm_okJButtonActionPerformed_1
    procedure :: jm_mouseActionJButtonActionPerformed_1 => MouseActionScriptInputJPanel_jm_mouseActionJButtonActi_eda882c0
  end type


contains

  function MouseActionScriptInputJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MouseActionScriptInputJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MouseActionScriptInputJPanel)
      jresult => object
    end select
  end function

  recursive function MouseActionScriptInputJPanel_jnew_1(j_mouseActionScriptInputInterface) result(this)
    class(MouseActionScriptInputInterface), target, optional :: j_mouseActionScriptInputInterface
    class(MouseActionScriptInputJPanel), pointer :: this
    class(DefaultComboBoxModel), pointer :: j_defaultComboBoxModel
    class(CommonLabels), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'MouseActionScriptInputJPanel'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
        jtemp1 => CommonLabels_jm_getInstance_0()
        call this%f_logUtil%jm_putF_3((jtemp1%f_START // JR_toString(j_mouseActionScriptInputInterface)), this, this%f_commonStrings%f_CONSTRUCTOR)
        call this%jm_initComponents_0()
        this%f_mouseActionScriptInputInterface => j_mouseActionScriptInputInterface
        j_defaultComboBoxModel => DefaultComboBoxModel_jnew_0()
        call j_defaultComboBoxModel%jm_addElement_1(TempInputRobotNames_jstatic_LOW_NAME())
        call j_defaultComboBoxModel%jm_addElement_1(TempInputRobotNames_jstatic_SYS_NAME())
        call j_defaultComboBoxModel%jm_addElement_1(InputRobot_jstatic_NAME())
        call this%f_inputAutomationTypeJComboBox%jm_setModel_1(j_defaultComboBoxModel)
        call this%jm_set_0()
  end function

  recursive subroutine MouseActionScriptInputJPanel_jm_set_0(this)
    class(MouseActionScriptInputJPanel), target :: this
    class(ComboBoxModel), pointer :: j_inputTypeComboBoxModel
    class(JObject), pointer :: jtemp2
    class(Point), pointer :: jtemp3
    class(Point), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_inputTypeComboBoxModel => this%f_inputAutomationTypeJComboBox%jm_getModel_0()
        jtemp2 => this%f_mouseActionScriptInputInterface%jm_getInputRobotInterface_0()
        call j_inputTypeComboBoxModel%jm_setSelectedItem_1(jtemp2%jm_getName_0())
        if (((iand(this%f_mouseActionScriptInputInterface%jm_getButtonClicks_0(), InputEvent_jstatic_BUTTON1_MASK())) /= 0)) then
            call this%f_button1JCheckBox%jm_setSelected_1(.true.)
        else
            call this%f_button1JCheckBox%jm_setSelected_1(.false.)
        end if
        if (((iand(this%f_mouseActionScriptInputInterface%jm_getButtonClicks_0(), InputEvent_jstatic_BUTTON2_MASK())) /= 0)) then
            call this%f_button2JCheckBox%jm_setSelected_1(.true.)
        else
            call this%f_button2JCheckBox%jm_setSelected_1(.false.)
        end if
        call this%f_mouseDelayJTextField%jm_setText_1(JR_intString(this%f_mouseActionScriptInputInterface%jm_getTime_0()))
        jtemp3 => this%f_mouseActionScriptInputInterface%jm_getPoint_0()
        call this%f_mouseXJTextField%jm_setText_1(JR_intString(jtemp3%f_x))
        jtemp4 => this%f_mouseActionScriptInputInterface%jm_getPoint_0()
        call this%f_mouseYJTextField%jm_setText_1(JR_intString(jtemp4%f_y))
        call this%f_mouseActionScriptInputInterface%jm_log_0()
  end subroutine

  recursive subroutine MouseActionScriptInputJPanel_jm_updateInputType_0(this)
    class(MouseActionScriptInputJPanel), target :: this
    class(ComboBoxModel), pointer :: j_comboBoxModel
    character(len=:), allocatable :: j_selectedItem
    class(StringValidationUtil), pointer :: jtemp5
    class(InputRobotFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_comboBoxModel => this%f_inputAutomationTypeJComboBox%jm_getModel_0()
        j_selectedItem = JR_toString(j_comboBoxModel%jm_getSelectedItem_0())
        jtemp5 => StringValidationUtil_jm_getInstance_0()
        if ((.not. jtemp5%jm_isEmpty_1(j_selectedItem))) then
            jtemp6 => InputRobotFactory_jm_getInstance_0()
            call this%f_mouseActionScriptInputInterface%jm_setInputRobotInterface_1(jtemp6%jm_get_1(j_selectedItem))
        end if
  end subroutine

  recursive subroutine MouseActionScriptInputJPanel_jm_update_0(this)
    class(MouseActionScriptInputJPanel), target :: this
    character(len=:), allocatable :: j_mouseXString
    character(len=:), allocatable :: j_mouseYString
    class(StringValidationUtil), pointer :: jtemp7
    class(StringValidationUtil), pointer :: jtemp8
    class(Point), pointer :: jtemp9
    class(StringValidationUtil), pointer :: jtemp10
    class(StringValidationUtil), pointer :: jtemp11
    class(Point), pointer :: jtemp12
    logical :: jsc_N72359
    logical :: jsc_N72559
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_updateInputType_0()
        call this%f_mouseActionScriptInputInterface%jm_setTime_1(Integer_jm_parseInt_1(this%f_mouseDelayJTextField%jm_getText_0()))
        call this%f_logUtil%jm_putF_3(('Button State: ' // JR_intString(this%f_mouseActionScriptInputInterface%jm_getButtonClicks_0())), this, 'update')
        if (this%f_button1JCheckBox%jm_isSelected_0()) then
            if (((iand(this%f_mouseActionScriptInputInterface%jm_getButtonClicks_0(), InputEvent_jstatic_BUTTON1_MASK())) == 0)) then
                call this%f_mouseActionScriptInputInterface%jm_setButtonClicks_1(ior(this%f_mouseActionScriptInputInterface%jm_getButtonClicks_0(), InputEvent_jstatic_BUTTON1_MASK()))
                call this%f_logUtil%jm_putF_3(('Button 1 Selected: ' // JR_intString(this%f_mouseActionScriptInputInterface%jm_getButtonClicks_0())), this, 'update')
            end if
        else
            if (((iand(this%f_mouseActionScriptInputInterface%jm_getButtonClicks_0(), InputEvent_jstatic_BUTTON1_MASK())) /= 0)) then
                call this%f_mouseActionScriptInputInterface%jm_setButtonClicks_1(ieor(this%f_mouseActionScriptInputInterface%jm_getButtonClicks_0(), InputEvent_jstatic_BUTTON1_MASK()))
                call this%f_logUtil%jm_putF_3(('Button 1 Deselected: ' // JR_intString(this%f_mouseActionScriptInputInterface%jm_getButtonClicks_0())), this, 'update')
            end if
        end if
        if (this%f_button2JCheckBox%jm_isSelected_0()) then
            if (((iand(this%f_mouseActionScriptInputInterface%jm_getButtonClicks_0(), InputEvent_jstatic_BUTTON2_MASK())) == 0)) then
                call this%f_mouseActionScriptInputInterface%jm_setButtonClicks_1(ior(this%f_mouseActionScriptInputInterface%jm_getButtonClicks_0(), InputEvent_jstatic_BUTTON2_MASK()))
                call this%f_logUtil%jm_putF_3(('Button 2 Selected: ' // JR_intString(this%f_mouseActionScriptInputInterface%jm_getButtonClicks_0())), this, 'update')
            end if
        else
            if (((iand(this%f_mouseActionScriptInputInterface%jm_getButtonClicks_0(), InputEvent_jstatic_BUTTON2_MASK())) /= 0)) then
                call this%f_mouseActionScriptInputInterface%jm_setButtonClicks_1(ieor(this%f_mouseActionScriptInputInterface%jm_getButtonClicks_0(), InputEvent_jstatic_BUTTON2_MASK()))
                call this%f_logUtil%jm_putF_3(('Button 2 Deselected: ' // JR_intString(this%f_mouseActionScriptInputInterface%jm_getButtonClicks_0())), this, 'update')
            end if
        end if
        j_mouseXString = this%f_mouseXJTextField%jm_getText_0()
        jtemp7 => StringValidationUtil_jm_getInstance_0()
        jsc_N72359 = (.not. jtemp7%jm_isEmpty_1(j_mouseXString))
        if (jsc_N72359) then
            jtemp8 => StringValidationUtil_jm_getInstance_0()
            jsc_N72359 = jtemp8%jm_isNumber_1(j_mouseXString)
        end if
        if (jsc_N72359) then
            jtemp9 => this%f_mouseActionScriptInputInterface%jm_getPoint_0()
            jtemp9%f_x = Integer_jm_parseInt_1(j_mouseXString)
        end if
        j_mouseYString = this%f_mouseYJTextField%jm_getText_0()
        jtemp10 => StringValidationUtil_jm_getInstance_0()
        jsc_N72559 = (.not. jtemp10%jm_isEmpty_1(j_mouseYString))
        if (jsc_N72559) then
            jtemp11 => StringValidationUtil_jm_getInstance_0()
            jsc_N72559 = jtemp11%jm_isNumber_1(j_mouseYString)
        end if
        if (jsc_N72559) then
            jtemp12 => this%f_mouseActionScriptInputInterface%jm_getPoint_0()
            jtemp12%f_y = Integer_jm_parseInt_1(j_mouseYString)
        end if
        call this%f_mouseActionScriptInputInterface%jm_log_0()
  end subroutine

  recursive function MouseActionScriptInputJPanel_jm_getMouseActionJDialog_0(this) result(jresult)
    class(MouseActionScriptInputJPanel), target :: this
    class(JDialog), pointer :: jresult
        jresult => this%f_mouseActionJDialog
        return
  end function

  recursive subroutine MouseActionScriptInputJPanel_jm_setMouseActionJDialog_1(this, j_mouseActionJDialog)
    class(MouseActionScriptInputJPanel), target :: this
    class(JDialog), target, optional :: j_mouseActionJDialog
        this%f_mouseActionJDialog => j_mouseActionJDialog
  end subroutine

  recursive subroutine MouseActionScriptInputJPanel_jm_initComponents_0(this)
    class(MouseActionScriptInputJPanel), target :: this
    class(GroupLayout), pointer :: j_mouseActionJDialogLayout
    class(GroupLayout), pointer :: j_layout
    class(CommonPhoneStrings), pointer :: jtemp13
    class(CommonPhoneStrings), pointer :: jtemp14
    class(CommonPhoneStrings), pointer :: jtemp15
    class(CommonPhoneStrings), pointer :: jtemp16
    class(JObject), pointer :: jtemp17
    class(JObject), pointer :: jtemp18
    class(JObject), pointer :: jtemp19
    class(JObject), pointer :: jtemp20
    class(JObject), pointer :: jtemp21
    class(JObject), pointer :: jtemp22
    class(JObject), pointer :: jtemp23
    class(JObject), pointer :: jtemp24
    class(JObject), pointer :: jtemp25
    class(JObject), pointer :: jtemp26
    class(JObject), pointer :: jtemp27
    class(JObject), pointer :: jtemp28
    class(JObject), pointer :: jtemp29
    class(JObject), pointer :: jtemp30
    class(JObject), pointer :: jtemp31
    class(JObject), pointer :: jtemp32
    class(JObject), pointer :: jtemp33
    class(JObject), pointer :: jtemp34
    class(JObject), pointer :: jtemp35
    class(JObject), pointer :: jtemp36
    class(JObject), pointer :: jtemp37
    class(JObject), pointer :: jtemp38
    class(JObject), pointer :: jtemp39
    class(JObject), pointer :: jtemp40
    class(JObject), pointer :: jtemp41
    class(JObject), pointer :: jtemp42
    class(JObject), pointer :: jtemp43
    class(JObject), pointer :: jtemp44
    class(JObject), pointer :: jtemp45
    class(JObject), pointer :: jtemp46
    class(JObject), pointer :: jtemp47
    class(JObject), pointer :: jtemp48
    class(JObject), pointer :: jtemp49
    class(JObject), pointer :: jtemp50
    class(JObject), pointer :: jtemp51
    class(JObject), pointer :: jtemp52
    class(JObject), pointer :: jtemp53
    class(JObject), pointer :: jtemp54
    class(JObject), pointer :: jtemp55
    class(JObject), pointer :: jtemp56
    class(JObject), pointer :: jtemp57
    class(JObject), pointer :: jtemp58
    class(JObject), pointer :: jtemp59
    class(JObject), pointer :: jtemp60
    class(JObject), pointer :: jtemp61
    class(JObject), pointer :: jtemp62
    class(JObject), pointer :: jtemp63
    class(JObject), pointer :: jtemp64
    class(JObject), pointer :: jtemp65
    class(JObject), pointer :: jtemp66
    class(JObject), pointer :: jtemp67
    class(JObject), pointer :: jtemp68
    class(JObject), pointer :: jtemp69
    class(JObject), pointer :: jtemp70
    class(JObject), pointer :: jtemp71
    class(JObject), pointer :: jtemp72
    class(JObject), pointer :: jtemp73
    class(JObject), pointer :: jtemp74
    class(JObject), pointer :: jtemp75
    class(JObject), pointer :: jtemp76
    class(JObject), pointer :: jtemp77
    class(JObject), pointer :: jtemp78
    class(JObject), pointer :: jtemp79
    class(JObject), pointer :: jtemp80
    class(JObject), pointer :: jtemp81
    class(JObject), pointer :: jtemp82
    class(JObject), pointer :: jtemp83
    class(JObject), pointer :: jtemp84
    class(JObject), pointer :: jtemp85
    class(JObject), pointer :: jtemp86
    class(JObject), pointer :: jtemp87
    class(JObject), pointer :: jtemp88
    class(JObject), pointer :: jtemp89
    class(JObject), pointer :: jtemp90
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_mouseActionJDialog => JDialog_jnew_0()
        this%f_titleJLabel => JLabel_jnew_0()
        this%f_okJButton => JButton_jnew_0()
        this%f_jLabel2 => JLabel_jnew_0()
        this%f_jLabel3 => JLabel_jnew_0()
        this%f_button1JCheckBox => JCheckBox_jnew_0()
        this%f_button2JCheckBox => JCheckBox_jnew_0()
        this%f_jLabel4 => JLabel_jnew_0()
        this%f_mouseXJTextField => JTextField_jnew_0()
        this%f_jLabel5 => JLabel_jnew_0()
        this%f_mouseYJTextField => JTextField_jnew_0()
        this%f_inputTypeJLabel => JLabel_jnew_0()
        this%f_inputAutomationTypeJComboBox => JComboBox_jnew_0()
        this%f_jLabel6 => JLabel_jnew_0()
        this%f_mouseDelayJTextField => JTextField_jnew_0()
        this%f_mouseActionJButton => JButton_jnew_0()
        this%f_jLabel1 => JLabel_jnew_0()
        call this%f_mouseActionJDialog%jm_setMinimumSize_1(Dimension_jnew_2(275, 185))
        call this%f_titleJLabel%jm_setText_1('Mouse Input Options')
        call this%f_okJButton%jm_setText_1('OK')
        call this%f_okJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel2%jm_setText_1('Buttons:')
        call this%f_jLabel3%jm_setText_1('Move To:')
        jtemp13 => CommonPhoneStrings_jm_getInstance_0()
        call this%f_button1JCheckBox%jm_setText_1(jtemp13%f_ONE)
        call this%f_button1JCheckBox%jm_setBorder_1(BorderFactory_jm_createEmptyBorder_4(0, 0, 0, 0))
        call this%f_button1JCheckBox%jm_setMargin_1(Insets_jnew_4(0, 0, 0, 0))
        jtemp14 => CommonPhoneStrings_jm_getInstance_0()
        call this%f_button2JCheckBox%jm_setText_1(jtemp14%f_TWO)
        call this%f_button2JCheckBox%jm_setBorder_1(BorderFactory_jm_createEmptyBorder_4(0, 0, 0, 0))
        call this%f_button2JCheckBox%jm_setMargin_1(Insets_jnew_4(0, 0, 0, 0))
        call this%f_button2JCheckBox%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel4%jm_setText_1('x:')
        jtemp15 => CommonPhoneStrings_jm_getInstance_0()
        call this%f_mouseXJTextField%jm_setText_1(jtemp15%f_ZERO)
        call this%f_jLabel5%jm_setText_1('y:')
        jtemp16 => CommonPhoneStrings_jm_getInstance_0()
        call this%f_mouseYJTextField%jm_setText_1(jtemp16%f_ZERO)
        call this%f_inputTypeJLabel%jm_setText_1('Input Type:')
        call this%f_jLabel6%jm_setText_1('Delay:')
        call this%f_mouseDelayJTextField%jm_setText_1('100')
        j_mouseActionJDialogLayout => GroupLayout_jnew_1(this%f_mouseActionJDialog%jm_getContentPane_0())
        jtemp17 => this%f_mouseActionJDialog%jm_getContentPane_0()
        call jtemp17%jm_setLayout_1(j_mouseActionJDialogLayout)
        associate (jstatic_N74558 => GroupLayout_jstatic_Alignment(), jstatic_N74657 => GroupLayout_jstatic_Alignment(), jstatic_N74697 => GroupLayout_jstatic_Alignment(), jstatic_N74784 => GroupLayout_jstatic_Alignment(), jstatic_N74812 => GroupLayout_jstatic_Alignment(), jstatic_N74961 => GroupLayout_jstatic_Alignment(), jstatic_N75015 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N75099 => GroupLayout_jstatic_Alignment(), jstatic_N75135 => GroupLayout_jstatic_Alignment(), jstatic_N75261 => GroupLayout_jstatic_Alignment(), jstatic_N75317 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N75434 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N75560 => GroupLayout_jstatic_Alignment(), jstatic_N75620 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N75713 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N75813 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N75853 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp54 => j_mouseActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp57 => j_mouseActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp53 => jtemp54%jm_addPreferredGap_1(jstatic_N75620%f_RELATED)
        jtemp56 => jtemp57%jm_addComponent_1(this%f_jLabel4)
        jtemp55 => jtemp56%jm_addPreferredGap_3(jstatic_N75713%f_RELATED, 5, Short_jstatic_MAX_VALUE())
        jtemp52 => j_mouseActionJDialogLayout%jm_createParallelGroup_1(jstatic_N75560%f_TRAILING)
        jtemp51 => jtemp52%jm_addGroup_1(jtemp53%jm_addComponent_1(this%f_okJButton))
        jtemp33 => j_mouseActionJDialogLayout%jm_createParallelGroup_1(jstatic_N74961%f_LEADING)
        jtemp32 => jtemp33%jm_addComponent_1(this%f_jLabel3)
        jtemp40 => j_mouseActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp50 => j_mouseActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp29 => j_mouseActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp39 => jtemp40%jm_addComponent_1(this%f_titleJLabel)
        jtemp42 => j_mouseActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp45 => j_mouseActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp49 => jtemp50%jm_addGroup_1(jtemp51%jm_addGroup_1(jtemp55%jm_addComponent_4(this%f_mouseXJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), 59, GroupLayout_jstatic_PREFERRED_SIZE())))
        jtemp28 => jtemp29%jm_addComponent_1(this%f_jLabel2)
        jtemp31 => j_mouseActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp38 => j_mouseActionJDialogLayout%jm_createParallelGroup_1(jstatic_N75099%f_LEADING)
        jtemp41 => jtemp42%jm_addPreferredGap_1(jstatic_N75317%f_RELATED)
        jtemp44 => jtemp45%jm_addComponent_1(this%f_button1JCheckBox)
        jtemp48 => jtemp49%jm_addPreferredGap_1(jstatic_N75813%f_RELATED)
        jtemp30 => jtemp31%jm_addGroup_1(jtemp32%jm_addComponent_1(this%f_jLabel6))
        jtemp37 => jtemp38%jm_addComponent_5(this%f_mouseDelayJTextField, jstatic_N75135%f_TRAILING, GroupLayout_jstatic_DEFAULT_SIZE(), 154, Short_jstatic_MAX_VALUE())
        jtemp43 => jtemp44%jm_addPreferredGap_1(jstatic_N75434%f_RELATED)
        jtemp47 => jtemp48%jm_addComponent_1(this%f_jLabel5)
        jtemp27 => j_mouseActionJDialogLayout%jm_createParallelGroup_1(jstatic_N74784%f_LEADING)
        jtemp36 => jtemp37%jm_addGroup_1(jtemp39%jm_addGap_3(45, 45, 45))
        jtemp46 => jtemp47%jm_addPreferredGap_1(jstatic_N75853%f_RELATED)
        jtemp26 => jtemp27%jm_addGroup_2(jstatic_N74812%f_TRAILING, jtemp28%jm_addGap_3(25, 25, 25))
        jtemp35 => jtemp36%jm_addGroup_2(jstatic_N75261%f_TRAILING, jtemp41%jm_addComponent_4(this%f_inputAutomationTypeJComboBox, 0, 154, Short_jstatic_MAX_VALUE()))
        jtemp34 => jtemp35%jm_addGroup_1(jtemp43%jm_addComponent_1(this%f_button2JCheckBox))
        jtemp25 => j_mouseActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp24 => jtemp25%jm_addGroup_1(jtemp26%jm_addGroup_1(jtemp30%jm_addPreferredGap_1(jstatic_N75015%f_RELATED)))
        jtemp23 => j_mouseActionJDialogLayout%jm_createParallelGroup_1(jstatic_N74657%f_LEADING)
        jtemp22 => jtemp23%jm_addComponent_1(this%f_inputTypeJLabel)
        jtemp21 => j_mouseActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp20 => jtemp21%jm_addContainerGap_0()
        jtemp19 => jtemp20%jm_addGroup_1(jtemp22%jm_addGroup_2(jstatic_N74697%f_TRAILING, jtemp24%jm_addGroup_1(jtemp34%jm_addGroup_1(jtemp46%jm_addComponent_4(this%f_mouseYJTextField, GroupLayout_jstatic_DEFAULT_SIZE(), 62, Short_jstatic_MAX_VALUE())))))
        jtemp18 => j_mouseActionJDialogLayout%jm_createParallelGroup_1(jstatic_N74558%f_LEADING)
        call j_mouseActionJDialogLayout%jm_setHorizontalGroup_1(jtemp18%jm_addGroup_1(jtemp19%jm_addContainerGap_0()))
        end associate
        associate (jstatic_N75985 => GroupLayout_jstatic_Alignment(), jstatic_N76127 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N76186 => GroupLayout_jstatic_Alignment(), jstatic_N76288 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N76347 => GroupLayout_jstatic_Alignment(), jstatic_N76454 => GroupLayout_jstatic_Alignment(), jstatic_N76510 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N76569 => GroupLayout_jstatic_Alignment(), jstatic_N76671 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N76751 => GroupLayout_jstatic_Alignment(), jstatic_N76937 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp72 => j_mouseActionJDialogLayout%jm_createParallelGroup_1(jstatic_N76186%f_BASELINE)
        jtemp76 => j_mouseActionJDialogLayout%jm_createParallelGroup_1(jstatic_N76454%f_BASELINE)
        jtemp70 => j_mouseActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp71 => jtemp72%jm_addComponent_1(this%f_inputTypeJLabel)
        jtemp75 => jtemp76%jm_addComponent_1(this%f_button1JCheckBox)
        jtemp69 => jtemp70%jm_addComponent_1(this%f_titleJLabel)
        jtemp74 => j_mouseActionJDialogLayout%jm_createParallelGroup_1(jstatic_N76347%f_LEADING)
        jtemp68 => jtemp69%jm_addPreferredGap_1(jstatic_N76127%f_RELATED)
        jtemp73 => jtemp74%jm_addComponent_4(this%f_jLabel2, GroupLayout_jstatic_PREFERRED_SIZE(), 15, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp83 => j_mouseActionJDialogLayout%jm_createParallelGroup_1(jstatic_N76751%f_BASELINE)
        jtemp67 => jtemp68%jm_addGroup_1(jtemp71%jm_addComponent_4(this%f_inputAutomationTypeJComboBox, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp78 => j_mouseActionJDialogLayout%jm_createParallelGroup_1(jstatic_N76569%f_BASELINE)
        jtemp82 => jtemp83%jm_addComponent_1(this%f_jLabel3)
        jtemp66 => jtemp67%jm_addPreferredGap_1(jstatic_N76288%f_RELATED)
        jtemp77 => jtemp78%jm_addComponent_1(this%f_jLabel6)
        jtemp81 => jtemp82%jm_addComponent_1(this%f_jLabel4)
        jtemp65 => jtemp66%jm_addGroup_1(jtemp73%jm_addGroup_1(jtemp75%jm_addComponent_1(this%f_button2JCheckBox)))
        jtemp80 => jtemp81%jm_addComponent_1(this%f_jLabel5)
        jtemp64 => jtemp65%jm_addPreferredGap_1(jstatic_N76510%f_RELATED)
        jtemp79 => jtemp80%jm_addComponent_4(this%f_mouseYJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp63 => jtemp64%jm_addGroup_1(jtemp77%jm_addComponent_4(this%f_mouseDelayJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp62 => jtemp63%jm_addPreferredGap_1(jstatic_N76671%f_RELATED)
        jtemp61 => jtemp62%jm_addGroup_1(jtemp79%jm_addComponent_4(this%f_mouseXJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp60 => jtemp61%jm_addPreferredGap_3(jstatic_N76937%f_RELATED, GroupLayout_jstatic_DEFAULT_SIZE(), Short_jstatic_MAX_VALUE())
        jtemp59 => jtemp60%jm_addComponent_1(this%f_okJButton)
        jtemp58 => j_mouseActionJDialogLayout%jm_createParallelGroup_1(jstatic_N75985%f_LEADING)
        call j_mouseActionJDialogLayout%jm_setVerticalGroup_1(jtemp58%jm_addGroup_1(jtemp59%jm_addContainerGap_0()))
        end associate
        call this%jm_setMinimumSize_1(Dimension_jnew_2(100, 0))
        call this%f_mouseActionJButton%jm_setText_1('Edit')
        call this%f_mouseActionJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel1%jm_setText_1('Mouse:')
        j_layout => GroupLayout_jnew_1(this)
        call this%jm_setLayout_1(j_layout)
        associate (jstatic_N77335 => GroupLayout_jstatic_Alignment(), jstatic_N77414 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp87 => j_layout%jm_createSequentialGroup_0()
        jtemp86 => jtemp87%jm_addComponent_1(this%f_jLabel1)
        jtemp85 => jtemp86%jm_addPreferredGap_3(jstatic_N77414%f_RELATED, 36, Short_jstatic_MAX_VALUE())
        jtemp84 => j_layout%jm_createParallelGroup_1(jstatic_N77335%f_LEADING)
        call j_layout%jm_setHorizontalGroup_1(jtemp84%jm_addGroup_1(jtemp85%jm_addComponent_1(this%f_mouseActionJButton)))
        end associate
        associate (jstatic_N77521 => GroupLayout_jstatic_Alignment(), jstatic_N77580 => GroupLayout_jstatic_Alignment())
        jtemp90 => j_layout%jm_createParallelGroup_1(jstatic_N77580%f_BASELINE)
        jtemp89 => jtemp90%jm_addComponent_1(this%f_jLabel1)
        jtemp88 => j_layout%jm_createParallelGroup_1(jstatic_N77521%f_LEADING)
        call j_layout%jm_setVerticalGroup_1(jtemp88%jm_addGroup_1(jtemp89%jm_addComponent_1(this%f_mouseActionJButton)))
        end associate
  end subroutine

  recursive subroutine MouseActionScriptInputJPanel_jm_button2JCheckBoxAction_49d66734(this, j_evt)
    class(MouseActionScriptInputJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive subroutine MouseActionScriptInputJPanel_jm_okJButtonActionPerformed_1(this, j_evt)
    class(MouseActionScriptInputJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JDialog), pointer :: jtemp91
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%jm_update_0()
            jtemp91 => this%jm_getMouseActionJDialog_0()
            call jtemp91%jm_setVisible_1(.false.)
  end subroutine

  recursive subroutine MouseActionScriptInputJPanel_jm_mouseActionJButtonActi_eda882c0(this, j_evt)
    class(MouseActionScriptInputJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JDialog), pointer :: jtemp92
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp92 => this%jm_getMouseActionJDialog_0()
        call jtemp92%jm_setVisible_1(.true.)
  end subroutine
end module MouseActionScriptInputJPanel_m

