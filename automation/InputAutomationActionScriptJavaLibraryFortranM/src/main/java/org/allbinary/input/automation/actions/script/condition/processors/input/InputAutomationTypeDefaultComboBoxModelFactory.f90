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
module InputAutomationTypeDefaultComboBoxModelFactory_m
  use JR_m
  use Set_m
  use InputRobotFactory_m
  use DefaultComboBoxModel_m
  use ABHashtable_m
  implicit none

  type, extends(JObject) :: InputAutomationTypeDefaultComboBoxModelFactory
  end type


contains

  function InputAutomationTypeDefaultComboBoxModelFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationTypeDefaultComboBoxModelFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationTypeDefaultComboBoxModelFactory)
      jresult => object
    end select
  end function

  recursive function InputAutomationTypeDefaultComboBoxModelFactory_jnew_0() result(this)
    class(InputAutomationTypeDefaultComboBoxModelFactory), pointer :: this
    allocate(this)
    this%jclass = 'InputAutomationTypeDefaultComboBoxModelFactory'
        continue
  end function

  recursive function InputAutomationTypeDefaultComboBoxModelFactory_jm_getInstance_0() result(jresult)
    class(DefaultComboBoxModel), pointer :: jresult
    class(DefaultComboBoxModel), pointer :: j_defaultComboBoxModel
    class(JObject), pointer :: j_set
    type(JRef), allocatable :: j_nameArray(:)
    integer(4) :: j_size
    integer(4) :: j_index
    class(ABHashtable), pointer :: jtemp1
    class(InputRobotFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_defaultComboBoxModel => DefaultComboBoxModel_jnew_0()
        jtemp2 => InputRobotFactory_jm_getInstance_0()
        jtemp1 => jtemp2%jm_get_0()
        j_set => jtemp1%jm_keySet_0()
        j_nameArray = j_set%jm_toArray_0()
        j_size = size(j_nameArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            call j_defaultComboBoxModel%jm_addElement_1(JR_toString(j_nameArray((j_index) + 1)%v))
            j_index = j_index + 1
        end do
        jresult => j_defaultComboBoxModel
        return
  end function
end module InputAutomationTypeDefaultComboBoxModelFactory_m

