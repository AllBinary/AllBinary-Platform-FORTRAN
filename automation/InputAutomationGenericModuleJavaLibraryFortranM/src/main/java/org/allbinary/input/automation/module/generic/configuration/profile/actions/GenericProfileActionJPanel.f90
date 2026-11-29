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
! package org.allbinary.input.automation.module.generic.configuration.profile.actions
module GenericProfileActionJPanel_m
  use JR_m
  use JTreeInterfaceFactory_m
  use AlwaysActionScriptCondition_m
  use ColorAtActionScriptCondition_m
  use ProfileActionScriptConditionInterface_m
  use TimeIntervalActionScriptCondition_m
  use GenericProfileActionScriptJPanel_m
  use LogUtil_m
  use Dimension_m
  use ActionEvent_m
  use ActionListener_m
  use Short_m
  use GenericProfileAction_m
  use GenericProfileActionScript_m
  implicit none

  type, extends(JPanel) :: GenericProfileActionJPanel
    class(LogUtil), pointer :: f_logUtil => null()
    class(GenericProfileAction), pointer :: f_genericProfileAction => null()
    class(GenericProfileActionScriptJPanel), pointer :: f_genericProfileActionScriptJPanel => null()
    class(JPanel), pointer :: f_blankProfileActionScriptJPanel => null()
    class(JScrollPane), pointer :: f_genericProfileActionScriptJScrollPane => null()
    class(JLabel), pointer :: f_ifJLabel => null()
    class(JButton), pointer :: f_newAlwaysJButton => null()
    class(JButton), pointer :: f_newColorAtJButton => null()
    class(JButton), pointer :: f_newTimeIntervalJButton => null()
  contains
    procedure :: jm_updateProfileActionUI_0 => GenericProfileActionJPanel_jm_updateProfileActionUI_0
    procedure :: jm_getGenericProfileAction_0 => GenericProfileActionJPanel_jm_getGenericProfileAction_0
    procedure :: jm_setGenericProfileAction_1 => GenericProfileActionJPanel_jm_setGenericProfileAction_1
    procedure :: jm_getGenericProfileActionScriptJPanel_0 => GenericProfileActionJPanel_jm_getGenericProfileActionS_be5e0695
    procedure :: jm_setGenericProfileActionScriptJPanel_1 => GenericProfileActionJPanel_jm_setGenericProfileActionS_aa3bf0a2
    procedure :: jm_initComponents_0 => GenericProfileActionJPanel_jm_initComponents_0
    procedure :: jm_newTimeIntervalJButtonActionPerformed_1 => GenericProfileActionJPanel_jm_newTimeIntervalJButtonAc_a5803bd3
    procedure :: jm_newAlwaysJButtonActionPerformed_1 => GenericProfileActionJPanel_jm_newAlwaysJButtonActionPerformed_1
    procedure :: jm_newColorAtJButtonActionPerformed_1 => GenericProfileActionJPanel_jm_newColorAtJButtonActionP_fc1dc675
  end type


contains

  function GenericProfileActionJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericProfileActionJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericProfileActionJPanel)
      jresult => object
    end select
  end function

  recursive function GenericProfileActionJPanel_jnew_0() result(this)
    class(GenericProfileActionJPanel), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GenericProfileActionJPanel'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
    
    
        call this%jm_initComponents_0()
  end function

  recursive subroutine GenericProfileActionJPanel_jm_updateProfileActionUI_0(this)
    class(GenericProfileActionJPanel), target :: this
    class(GenericProfileActionScriptJPanel), pointer :: j_genericProfileActionScriptJPanel
    class(GroupLayout), pointer :: j_layout
    class(JTreeInterfaceFactory), pointer :: jtemp1
    class(GenericProfileActionScriptJPanel), pointer :: jtemp2
    class(GenericProfileAction), pointer :: jtemp3
    class(GenericProfileActionScriptJPanel), pointer :: jtemp4
    class(JObject), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(JObject), pointer :: jtemp7
    class(JObject), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_blankProfileActionScriptJPanel%jm_removeAll_0()
        j_genericProfileActionScriptJPanel => GenericProfileActionScriptJPanel_jnew_0()
        jtemp1 => JTreeInterfaceFactory_jm_getInstance_0()
        call jtemp1%jm_set_1(GenericProfileActionScriptJPanel_jas_JTreeInterface_jnew(j_genericProfileActionScriptJPanel))
        call this%jm_setGenericProfileActionScriptJPanel_1(j_genericProfileActionScriptJPanel)
        jtemp3 => this%jm_getGenericProfileAction_0()
        jtemp2 => this%jm_getGenericProfileActionScriptJPanel_0()
        call jtemp2%jm_setGenericProfileActionScript_1(jtemp3%jm_getGenericProfileActionScript_0())
        jtemp4 => this%jm_getGenericProfileActionScriptJPanel_0()
        call jtemp4%jm_updateJTree_0()
        j_layout => GroupLayout_jcast(this%f_blankProfileActionScriptJPanel%jm_getLayout_0())
        associate (jstatic_N70269 => GroupLayout_jstatic_Alignment())
        jtemp6 => j_layout%jm_createParallelGroup_1(jstatic_N70269%f_LEADING)
        jtemp5 => jtemp6%jm_addGap_3(0, 395, Short_jstatic_MAX_VALUE())
        call j_layout%jm_setHorizontalGroup_1(jtemp5%jm_addComponent_4(this%jm_getGenericProfileActionScriptJPanel_0(), GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
        end associate
        associate (jstatic_N70440 => GroupLayout_jstatic_Alignment())
        jtemp8 => j_layout%jm_createParallelGroup_1(jstatic_N70440%f_LEADING)
        jtemp7 => jtemp8%jm_addGap_3(0, 256, Short_jstatic_MAX_VALUE())
        call j_layout%jm_setVerticalGroup_1(jtemp7%jm_addComponent_4(this%jm_getGenericProfileActionScriptJPanel_0(), GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
        end associate
        call this%f_logUtil%jm_putF_3('Updated UI', this, 'updateUI')
  end subroutine

  recursive function GenericProfileActionJPanel_jm_getGenericProfileAction_0(this) result(jresult)
    class(GenericProfileActionJPanel), target :: this
    class(GenericProfileAction), pointer :: jresult
        jresult => this%f_genericProfileAction
        return
  end function

  recursive subroutine GenericProfileActionJPanel_jm_setGenericProfileAction_1(this, j_genericProfileAction)
    class(GenericProfileActionJPanel), target :: this
    class(GenericProfileAction), target, optional :: j_genericProfileAction
        this%f_genericProfileAction => j_genericProfileAction
  end subroutine

  recursive function GenericProfileActionJPanel_jm_getGenericProfileActionS_be5e0695(this) result(jresult)
    class(GenericProfileActionJPanel), target :: this
    class(GenericProfileActionScriptJPanel), pointer :: jresult
        jresult => this%f_genericProfileActionScriptJPanel
        return
  end function

  recursive subroutine GenericProfileActionJPanel_jm_setGenericProfileActionS_aa3bf0a2(this, j_genericProfileActionScriptJPanel)
    class(GenericProfileActionJPanel), target :: this
    class(GenericProfileActionScriptJPanel), target, optional :: j_genericProfileActionScriptJPanel
        this%f_genericProfileActionScriptJPanel => j_genericProfileActionScriptJPanel
  end subroutine

  recursive subroutine GenericProfileActionJPanel_jm_initComponents_0(this)
    class(GenericProfileActionJPanel), target :: this
    class(GroupLayout), pointer :: j_blankProfileActionScriptJPanelLayout
    class(GroupLayout), pointer :: j_layout
    class(JObject), pointer :: jtemp9
    class(JObject), pointer :: jtemp10
    class(JObject), pointer :: jtemp11
    class(JObject), pointer :: jtemp12
    class(JObject), pointer :: jtemp13
    class(JObject), pointer :: jtemp14
    class(JObject), pointer :: jtemp15
    class(JObject), pointer :: jtemp16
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
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_genericProfileActionScriptJScrollPane => JScrollPane_jnew_0()
        this%f_blankProfileActionScriptJPanel => JPanel_jnew_0()
        this%f_ifJLabel => JLabel_jnew_0()
        this%f_newColorAtJButton => JButton_jnew_0()
        this%f_newTimeIntervalJButton => JButton_jnew_0()
        this%f_newAlwaysJButton => JButton_jnew_0()
        call this%jm_setMinimumSize_1(Dimension_jnew_2(440, 275))
        call this%jm_setPreferredSize_1(Dimension_jnew_2(440, 275))
        call this%f_genericProfileActionScriptJScrollPane%jm_setPreferredSize_1(Dimension_jnew_2(474, 270))
        call this%f_blankProfileActionScriptJPanel%jm_setMinimumSize_1(Dimension_jnew_2(400, 200))
        j_blankProfileActionScriptJPanelLayout => GroupLayout_jnew_1(this%f_blankProfileActionScriptJPanel)
        call this%f_blankProfileActionScriptJPanel%jm_setLayout_1(j_blankProfileActionScriptJPanelLayout)
        associate (jstatic_N71355 => GroupLayout_jstatic_Alignment())
        jtemp9 => j_blankProfileActionScriptJPanelLayout%jm_createParallelGroup_1(jstatic_N71355%f_LEADING)
        call j_blankProfileActionScriptJPanelLayout%jm_setHorizontalGroup_1(jtemp9%jm_addGap_3(0, 9996, Short_jstatic_MAX_VALUE()))
        end associate
        associate (jstatic_N71456 => GroupLayout_jstatic_Alignment())
        jtemp10 => j_blankProfileActionScriptJPanelLayout%jm_createParallelGroup_1(jstatic_N71456%f_LEADING)
        call j_blankProfileActionScriptJPanelLayout%jm_setVerticalGroup_1(jtemp10%jm_addGap_3(0, 9967, Short_jstatic_MAX_VALUE()))
        end associate
        call this%f_genericProfileActionScriptJScrollPane%jm_setViewportView_1(this%f_blankProfileActionScriptJPanel)
        call this%f_ifJLabel%jm_setText_1('Conditions:')
        call this%f_newColorAtJButton%jm_setText_1('Color Range At')
        call this%f_newColorAtJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_newTimeIntervalJButton%jm_setText_1('Time Interval')
        call this%f_newTimeIntervalJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_newAlwaysJButton%jm_setText_1('Always On/Off')
        call this%f_newAlwaysJButton%jm_addActionListener_1(ActionListener_jnew_0())
        j_layout => GroupLayout_jnew_1(this)
        call this%jm_setLayout_1(j_layout)
        associate (jstatic_N72119 => GroupLayout_jstatic_Alignment(), jstatic_N72233 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N72273 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N72313 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp20 => j_layout%jm_createSequentialGroup_0()
        jtemp19 => jtemp20%jm_addComponent_1(this%f_ifJLabel)
        jtemp18 => jtemp19%jm_addPreferredGap_1(jstatic_N72233%f_RELATED)
        jtemp17 => jtemp18%jm_addComponent_1(this%f_newColorAtJButton)
        jtemp16 => jtemp17%jm_addPreferredGap_1(jstatic_N72273%f_RELATED)
        jtemp15 => jtemp16%jm_addComponent_1(this%f_newTimeIntervalJButton)
        jtemp14 => jtemp15%jm_addPreferredGap_1(jstatic_N72313%f_RELATED)
        jtemp13 => jtemp14%jm_addComponent_1(this%f_newAlwaysJButton)
        jtemp12 => j_layout%jm_createParallelGroup_1(jstatic_N72119%f_LEADING)
        jtemp11 => jtemp12%jm_addGroup_1(jtemp13%jm_addContainerGap_2(61, Short_jstatic_MAX_VALUE()))
        call j_layout%jm_setHorizontalGroup_1(jtemp11%jm_addComponent_4(this%f_genericProfileActionScriptJScrollPane, GroupLayout_jstatic_DEFAULT_SIZE(), 440, Short_jstatic_MAX_VALUE()))
        end associate
        associate (jstatic_N72472 => GroupLayout_jstatic_Alignment(), jstatic_N72584 => GroupLayout_jstatic_Alignment(), jstatic_N72698 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp28 => j_layout%jm_createParallelGroup_1(jstatic_N72584%f_BASELINE)
        jtemp27 => jtemp28%jm_addComponent_4(this%f_ifJLabel, GroupLayout_jstatic_PREFERRED_SIZE(), 14, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp26 => jtemp27%jm_addComponent_1(this%f_newColorAtJButton)
        jtemp25 => jtemp26%jm_addComponent_1(this%f_newTimeIntervalJButton)
        jtemp24 => j_layout%jm_createSequentialGroup_0()
        jtemp23 => jtemp24%jm_addGroup_1(jtemp25%jm_addComponent_1(this%f_newAlwaysJButton))
        jtemp22 => jtemp23%jm_addPreferredGap_1(jstatic_N72698%f_RELATED)
        jtemp21 => j_layout%jm_createParallelGroup_1(jstatic_N72472%f_LEADING)
        call j_layout%jm_setVerticalGroup_1(jtemp21%jm_addGroup_1(jtemp22%jm_addComponent_4(this%f_genericProfileActionScriptJScrollPane, GroupLayout_jstatic_DEFAULT_SIZE(), 246, Short_jstatic_MAX_VALUE())))
        end associate
  end subroutine

  recursive subroutine GenericProfileActionJPanel_jm_newTimeIntervalJButtonAc_a5803bd3(this, j_evt)
    class(GenericProfileActionJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(GenericProfileActionScript), pointer :: jtemp29
    class(GenericProfileAction), pointer :: jtemp30
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3('New Time Interval Action Condition', this, 'newTimeIntervalJButtonActionPerformed')
        jtemp30 => this%jm_getGenericProfileAction_0()
        jtemp29 => jtemp30%jm_getGenericProfileActionScript_0()
        call jtemp29%jm_addCondition_1(ProfileActionScriptConditionInterface_jcast(TimeIntervalActionScriptCondition_jnew_0()))
        call this%jm_updateProfileActionUI_0()
  end subroutine

  recursive subroutine GenericProfileActionJPanel_jm_newAlwaysJButtonActionPerformed_1(this, j_evt)
    class(GenericProfileActionJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(GenericProfileActionScript), pointer :: jtemp31
    class(GenericProfileAction), pointer :: jtemp32
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3('New EveryTime Action Condition', this, 'newEveryTimeJButtonActionPerformed')
        jtemp32 => this%jm_getGenericProfileAction_0()
        jtemp31 => jtemp32%jm_getGenericProfileActionScript_0()
        call jtemp31%jm_addCondition_1(ProfileActionScriptConditionInterface_jcast(AlwaysActionScriptCondition_jnew_0()))
        call this%jm_updateProfileActionUI_0()
  end subroutine

  recursive subroutine GenericProfileActionJPanel_jm_newColorAtJButtonActionP_fc1dc675(this, j_evt)
    class(GenericProfileActionJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(GenericProfileActionScript), pointer :: jtemp33
    class(GenericProfileAction), pointer :: jtemp34
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3('New Color At Action Condition', this, 'newColorAtJButtonActionPerformed')
        jtemp34 => this%jm_getGenericProfileAction_0()
        jtemp33 => jtemp34%jm_getGenericProfileActionScript_0()
        call jtemp33%jm_addCondition_1(ProfileActionScriptConditionInterface_jcast(ColorAtActionScriptCondition_jnew_0()))
        call this%jm_updateProfileActionUI_0()
  end subroutine
end module GenericProfileActionJPanel_m

function GenericProfileActionJPanel_jnew_0_jext() result(this)
  use GenericProfileActionJPanel_m, only: JObject, GenericProfileActionJPanel_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => GenericProfileActionJPanel_jnew_0()
end function

