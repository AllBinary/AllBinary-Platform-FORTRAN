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
! package org.allbinary.input.automation.module.configuration
module BlankModuleConfigurationJPanel_m
  use JR_m
  use Short_m
  implicit none

  type, extends(JPanel) :: BlankModuleConfigurationJPanel
    class(JLabel), pointer :: f_jLabel1 => null()
  contains
    procedure :: jm_initComponents_0 => BlankModuleConfigurationJPanel_jm_initComponents_0
  end type


contains

  function BlankModuleConfigurationJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BlankModuleConfigurationJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BlankModuleConfigurationJPanel)
      jresult => object
    end select
  end function

  recursive function BlankModuleConfigurationJPanel_jnew_0() result(this)
    class(BlankModuleConfigurationJPanel), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BlankModuleConfigurationJPanel'
    
        call this%jm_initComponents_0()
  end function

  recursive subroutine BlankModuleConfigurationJPanel_jm_initComponents_0(this)
    class(BlankModuleConfigurationJPanel), target :: this
    class(GroupLayout), pointer :: j_layout
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jtemp3
    class(JObject), pointer :: jtemp4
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
        this%f_jLabel1 => JLabel_jnew_0()
        call this%f_jLabel1%jm_setText_1('No Configuration Available')
        j_layout => GroupLayout_jnew_1(this)
        call this%jm_setLayout_1(j_layout)
        associate (jstatic_N66285 => GroupLayout_jstatic_Alignment(), jstatic_N66313 => GroupLayout_jstatic_Alignment())
        jtemp4 => j_layout%jm_createSequentialGroup_0()
        jtemp3 => jtemp4%jm_addContainerGap_2(231, Short_jstatic_MAX_VALUE())
        jtemp2 => jtemp3%jm_addComponent_1(this%f_jLabel1)
        jtemp1 => j_layout%jm_createParallelGroup_1(jstatic_N66285%f_LEADING)
        call j_layout%jm_setHorizontalGroup_1(jtemp1%jm_addGroup_2(jstatic_N66313%f_TRAILING, jtemp2%jm_addGap_3(225, 225, 225)))
        end associate
        associate (jstatic_N66475 => GroupLayout_jstatic_Alignment())
        jtemp8 => j_layout%jm_createSequentialGroup_0()
        jtemp7 => jtemp8%jm_addContainerGap_0()
        jtemp6 => jtemp7%jm_addComponent_1(this%f_jLabel1)
        jtemp5 => j_layout%jm_createParallelGroup_1(jstatic_N66475%f_LEADING)
        call j_layout%jm_setVerticalGroup_1(jtemp5%jm_addGroup_1(jtemp6%jm_addContainerGap_2(362, Short_jstatic_MAX_VALUE())))
        end associate
  end subroutine
end module BlankModuleConfigurationJPanel_m

function BlankModuleConfigurationJPanel_jnew_0_jext() result(this)
  use BlankModuleConfigurationJPanel_m, only: JObject, BlankModuleConfigurationJPanel_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => BlankModuleConfigurationJPanel_jnew_0()
end function

