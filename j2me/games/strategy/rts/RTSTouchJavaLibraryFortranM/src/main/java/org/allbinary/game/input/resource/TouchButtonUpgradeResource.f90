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
module TouchButtonUpgradeResource_m
  use JR_m
  use TouchButtonResource_m
  implicit none

  type, extends(TouchButtonResource) :: TouchButtonUpgradeResource
  end type

  class(TouchButtonResource), pointer, save :: TouchButtonUpgradeResource_jcell_instance => null()
  logical, save :: TouchButtonUpgradeResource_jset_instance = .false.

contains

  function TouchButtonUpgradeResource_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TouchButtonUpgradeResource), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TouchButtonUpgradeResource)
      jresult => object
    end select
  end function

  function TouchButtonUpgradeResource_jstatic_instance() result(jresult)
    class(TouchButtonResource), pointer :: jresult
    if (.not. TouchButtonUpgradeResource_jset_instance) then
      TouchButtonUpgradeResource_jset_instance = .true.
      TouchButtonUpgradeResource_jcell_instance => TouchButtonUpgradeResource_jnew_0()
    end if
    jresult => TouchButtonUpgradeResource_jcell_instance
  end function

  subroutine TouchButtonUpgradeResource_jsetstatic_instance(jvalue)
    class(TouchButtonResource), target, optional :: jvalue
    TouchButtonUpgradeResource_jset_instance = .true.
    if (present(jvalue)) then
      TouchButtonUpgradeResource_jcell_instance => jvalue
    else
      TouchButtonUpgradeResource_jcell_instance => null()
    end if
  end subroutine

  recursive function TouchButtonUpgradeResource_jnew_0() result(this)
    class(TouchButtonUpgradeResource), pointer :: this
    allocate(this)
    this%jclass = 'TouchButtonUpgradeResource'
        continue ! super()
  end function

  recursive function TouchButtonUpgradeResource_jm_getInstance_0() result(jresult)
    class(TouchButtonResource), pointer :: jresult
        jresult => TouchButtonUpgradeResource_jstatic_instance()
        return
  end function
end module TouchButtonUpgradeResource_m

function TouchButtonUpgradeResource_jnew_0_jext() result(this)
  use TouchButtonUpgradeResource_m, only: JObject, TouchButtonUpgradeResource_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => TouchButtonUpgradeResource_jnew_0()
end function

