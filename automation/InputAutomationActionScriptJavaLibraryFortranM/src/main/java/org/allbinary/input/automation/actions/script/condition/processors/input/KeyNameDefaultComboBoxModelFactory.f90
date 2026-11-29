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
module KeyNameDefaultComboBoxModelFactory_m
  use JR_m
  use KeyEvent_m
  use KeySingletonFactory_m
  use Integer_m
  use DefaultComboBoxModel_m
  implicit none

  type, extends(JObject) :: KeyNameDefaultComboBoxModelFactory
  end type


contains

  function KeyNameDefaultComboBoxModelFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(KeyNameDefaultComboBoxModelFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (KeyNameDefaultComboBoxModelFactory)
      jresult => object
    end select
  end function

  recursive function KeyNameDefaultComboBoxModelFactory_jnew_0() result(this)
    class(KeyNameDefaultComboBoxModelFactory), pointer :: this
    allocate(this)
    this%jclass = 'KeyNameDefaultComboBoxModelFactory'
        continue
  end function

  recursive function KeyNameDefaultComboBoxModelFactory_jm_getInstance_0() result(jresult)
    class(DefaultComboBoxModel), pointer :: jresult
    class(DefaultComboBoxModel), pointer :: j_defaultComboBoxModel
    integer(4), allocatable :: j_keyArray(:)
    character(len=:), allocatable :: j_keyAsString
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_defaultComboBoxModel => DefaultComboBoxModel_jnew_0()
        j_keyArray = KeySingletonFactory_jm_getArray_0()
        j_index = 0
        do while ((j_index < size(j_keyArray, 1)))
            j_keyAsString = KeyEvent_jm_getKeyText_1(j_keyArray((j_index) + 1))
            call j_defaultComboBoxModel%jm_addElement_1(j_keyAsString)
            j_index = j_index + 1
        end do
        jresult => j_defaultComboBoxModel
        return
  end function
end module KeyNameDefaultComboBoxModelFactory_m

