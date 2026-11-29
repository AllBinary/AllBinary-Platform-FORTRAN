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
! package org.allbinary.business
module DynamicObjectData_m
  use JR_m
  implicit none

  type, extends(JObject) :: DynamicObjectData
  end type

  character(len=:), allocatable, save :: DynamicObjectData_jcell_NAME
  logical, save :: DynamicObjectData_jset_NAME = .false.

contains

  function DynamicObjectData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DynamicObjectData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DynamicObjectData)
      jresult => object
    end select
  end function

  function DynamicObjectData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DynamicObjectData_jset_NAME) then
      DynamicObjectData_jset_NAME = .true.
      DynamicObjectData_jcell_NAME = 'DYNAMICCOMPONENT_NAME'
    end if
    jresult = DynamicObjectData_jcell_NAME
  end function

  subroutine DynamicObjectData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    DynamicObjectData_jset_NAME = .true.
    DynamicObjectData_jcell_NAME = jvalue
  end subroutine

  recursive function DynamicObjectData_jnew_0() result(this)
    class(DynamicObjectData), pointer :: this
    allocate(this)
    this%jclass = 'DynamicObjectData'
        continue
  end function
end module DynamicObjectData_m

