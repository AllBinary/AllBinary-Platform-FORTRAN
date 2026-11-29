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
! package org.allbinary.logic.io
module InputTypeData_m
  use JR_m
  implicit none

  type, extends(JObject) :: InputTypeData
    character(len=:), allocatable :: f_NAME
  end type

  class(InputTypeData), pointer, save :: InputTypeData_jcell_instance => null()
  logical, save :: InputTypeData_jset_instance = .false.

contains

  function InputTypeData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputTypeData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputTypeData)
      jresult => object
    end select
  end function

  function InputTypeData_jstatic_instance() result(jresult)
    class(InputTypeData), pointer :: jresult
    if (.not. InputTypeData_jset_instance) then
      InputTypeData_jset_instance = .true.
      InputTypeData_jcell_instance => InputTypeData_jnew_0()
    end if
    jresult => InputTypeData_jcell_instance
  end function

  subroutine InputTypeData_jsetstatic_instance(jvalue)
    class(InputTypeData), target, optional :: jvalue
    InputTypeData_jset_instance = .true.
    if (present(jvalue)) then
      InputTypeData_jcell_instance => jvalue
    else
      InputTypeData_jcell_instance => null()
    end if
  end subroutine

  recursive function InputTypeData_jnew_0() result(this)
    class(InputTypeData), pointer :: this
    allocate(this)
    this%jclass = 'InputTypeData'
    this%f_NAME = ''
    this%f_NAME = 'INPUT_TYPE_NAME'
        continue
  end function

  recursive function InputTypeData_jm_getInstance_0() result(jresult)
    class(InputTypeData), pointer :: jresult
        jresult => InputTypeData_jstatic_instance()
        return
  end function
end module InputTypeData_m

