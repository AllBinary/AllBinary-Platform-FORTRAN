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
module InputAutomationTypeJPanel_m
  use JR_m
  use Short_m
  implicit none

  type, extends(JPanel) :: InputAutomationTypeJPanel
    class(JComboBox), pointer :: f_inputAutomationTypeJComboBox => null()
    class(JLabel), pointer :: f_jLabel1 => null()
  contains
    procedure :: jm_getInputAutomationTypeJComboBox_0 => InputAutomationTypeJPanel_jm_getInputAutomationTypeJComboBox_0
    procedure :: jm_setInputAutomationTypeJComboBox_1 => InputAutomationTypeJPanel_jm_setInputAutomationTypeJComboBox_1
    procedure :: jm_initComponents_0 => InputAutomationTypeJPanel_jm_initComponents_0
  end type


contains

  function InputAutomationTypeJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationTypeJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationTypeJPanel)
      jresult => object
    end select
  end function

  recursive function InputAutomationTypeJPanel_jnew_0() result(this)
    class(InputAutomationTypeJPanel), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InputAutomationTypeJPanel'
    
    
        call this%jm_initComponents_0()
  end function

  recursive function InputAutomationTypeJPanel_jm_getInputAutomationTypeJComboBox_0(this) result(jresult)
    class(InputAutomationTypeJPanel), target :: this
    class(JComboBox), pointer :: jresult
        jresult => this%f_inputAutomationTypeJComboBox
        return
  end function

  recursive subroutine InputAutomationTypeJPanel_jm_setInputAutomationTypeJComboBox_1(this, j_inputAutomationTypeJComboBox)
    class(InputAutomationTypeJPanel), target :: this
    class(JComboBox), target, optional :: j_inputAutomationTypeJComboBox
        this%f_inputAutomationTypeJComboBox => j_inputAutomationTypeJComboBox
  end subroutine

  recursive subroutine InputAutomationTypeJPanel_jm_initComponents_0(this)
    class(InputAutomationTypeJPanel), target :: this
    class(GroupLayout), pointer :: j_layout
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jtemp3
    class(JObject), pointer :: jtemp4
    class(JObject), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(JObject), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_inputAutomationTypeJComboBox => JComboBox_jnew_0()
        this%f_jLabel1 => JLabel_jnew_0()
        call this%f_inputAutomationTypeJComboBox%jm_setModel_1(DefaultComboBoxModel_jnew_1([JString :: JString('DirectX'), JString('DirectX 8'), JString('Low Level'), JString('Java Robot')]))
        call this%f_jLabel1%jm_setText_1('Input Type:')
        j_layout => GroupLayout_jnew_1(this)
        call this%jm_setLayout_1(j_layout)
        associate (jstatic_N66617 => GroupLayout_jstatic_Alignment(), jstatic_N66696 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp4 => j_layout%jm_createSequentialGroup_0()
        jtemp3 => jtemp4%jm_addComponent_1(this%f_jLabel1)
        jtemp2 => jtemp3%jm_addPreferredGap_1(jstatic_N66696%f_RELATED)
        jtemp1 => j_layout%jm_createParallelGroup_1(jstatic_N66617%f_LEADING)
        call j_layout%jm_setHorizontalGroup_1(jtemp1%jm_addGroup_1(jtemp2%jm_addComponent_4(this%f_inputAutomationTypeJComboBox, 0, 98, Short_jstatic_MAX_VALUE())))
        end associate
        associate (jstatic_N66807 => GroupLayout_jstatic_Alignment(), jstatic_N66866 => GroupLayout_jstatic_Alignment())
        jtemp7 => j_layout%jm_createParallelGroup_1(jstatic_N66866%f_BASELINE)
        jtemp6 => jtemp7%jm_addComponent_1(this%f_jLabel1)
        jtemp5 => j_layout%jm_createParallelGroup_1(jstatic_N66807%f_LEADING)
        call j_layout%jm_setVerticalGroup_1(jtemp5%jm_addGroup_1(jtemp6%jm_addComponent_4(this%f_inputAutomationTypeJComboBox, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())))
        end associate
  end subroutine
end module InputAutomationTypeJPanel_m

function InputAutomationTypeJPanel_jnew_0_jext() result(this)
  use InputAutomationTypeJPanel_m, only: JObject, InputAutomationTypeJPanel_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => InputAutomationTypeJPanel_jnew_0()
end function

