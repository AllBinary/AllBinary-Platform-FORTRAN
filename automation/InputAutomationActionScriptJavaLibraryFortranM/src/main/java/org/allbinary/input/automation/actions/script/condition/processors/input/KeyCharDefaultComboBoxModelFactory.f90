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
module KeyCharDefaultComboBoxModelFactory_m
  use JR_m
  use KeyStrokeMap_m
  use KeySingletonFactory_m
  use Integer_m
  use Character_m
  use DefaultComboBoxModel_m
  use KeyStroke_m
  implicit none

  type, extends(JObject) :: KeyCharDefaultComboBoxModelFactory
  end type


contains

  function KeyCharDefaultComboBoxModelFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(KeyCharDefaultComboBoxModelFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (KeyCharDefaultComboBoxModelFactory)
      jresult => object
    end select
  end function

  recursive function KeyCharDefaultComboBoxModelFactory_jnew_0() result(this)
    class(KeyCharDefaultComboBoxModelFactory), pointer :: this
    allocate(this)
    this%jclass = 'KeyCharDefaultComboBoxModelFactory'
        continue
  end function

  recursive function KeyCharDefaultComboBoxModelFactory_jm_getInstance_0() result(jresult)
    class(DefaultComboBoxModel), pointer :: jresult
    class(DefaultComboBoxModel), pointer :: j_defaultComboBoxModel
    integer(4), allocatable :: j_keyArray(:)
    integer(4) :: j_nextKey
    class(KeyStroke), pointer :: j_keyStroke
    integer(4) :: j_keyChar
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
            j_nextKey = j_keyArray((j_index) + 1)
            j_keyStroke => KeyStroke_jm_getKeyStroke_2(int(j_nextKey, 4), 0)
            j_keyChar = KeyStrokeMap_jm_getChar_1(j_keyStroke)
            call j_defaultComboBoxModel%jm_addElement_1(JR_charString(j_keyChar))
            j_index = j_index + 1
        end do
        jresult => j_defaultComboBoxModel
        return
  end function
end module KeyCharDefaultComboBoxModelFactory_m

