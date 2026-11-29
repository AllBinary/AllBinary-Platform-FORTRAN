! 
! AllBinary Open License Version 1 
! Copyright (c) 2007 AllBinary 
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
! package org.allbinary.game.input.resource
module TouchButtonDowngradeResource_m
  use JR_m
  use TouchButtonResource_m
  implicit none

  type, extends(TouchButtonResource) :: TouchButtonDowngradeResource
  end type

  class(TouchButtonResource), pointer, save :: TouchButtonDowngradeResource_jcell_instance => null()
  logical, save :: TouchButtonDowngradeResource_jset_instance = .false.

contains

  function TouchButtonDowngradeResource_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TouchButtonDowngradeResource), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TouchButtonDowngradeResource)
      jresult => object
    end select
  end function

  function TouchButtonDowngradeResource_jstatic_instance() result(jresult)
    class(TouchButtonResource), pointer :: jresult
    if (.not. TouchButtonDowngradeResource_jset_instance) then
      TouchButtonDowngradeResource_jset_instance = .true.
      TouchButtonDowngradeResource_jcell_instance => TouchButtonDowngradeResource_jnew_0()
    end if
    jresult => TouchButtonDowngradeResource_jcell_instance
  end function

  subroutine TouchButtonDowngradeResource_jsetstatic_instance(jvalue)
    class(TouchButtonResource), target, optional :: jvalue
    TouchButtonDowngradeResource_jset_instance = .true.
    if (present(jvalue)) then
      TouchButtonDowngradeResource_jcell_instance => jvalue
    else
      TouchButtonDowngradeResource_jcell_instance => null()
    end if
  end subroutine

  recursive function TouchButtonDowngradeResource_jnew_0() result(this)
    class(TouchButtonDowngradeResource), pointer :: this
    allocate(this)
    this%jclass = 'TouchButtonDowngradeResource'
        continue ! super()
  end function

  recursive function TouchButtonDowngradeResource_jm_getInstance_0() result(jresult)
    class(TouchButtonResource), pointer :: jresult
        jresult => TouchButtonDowngradeResource_jstatic_instance()
        return
  end function
end module TouchButtonDowngradeResource_m

function TouchButtonDowngradeResource_jnew_0_jext() result(this)
  use TouchButtonDowngradeResource_m, only: JObject, TouchButtonDowngradeResource_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => TouchButtonDowngradeResource_jnew_0()
end function

