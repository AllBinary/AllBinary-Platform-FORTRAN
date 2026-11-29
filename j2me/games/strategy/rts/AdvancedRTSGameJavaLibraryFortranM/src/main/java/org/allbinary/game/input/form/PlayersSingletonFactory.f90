! 
! AllBinary Open License Version 1 
! Copyright (c) 2006 AllBinary 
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
! package org.allbinary.game.input.form
module PlayersSingletonFactory_m
  use JR_m
  implicit none

  type, extends(JObject) :: PlayersSingletonFactory
  end type

  integer(4), save :: PlayersSingletonFactory_jcell_total
  logical, save :: PlayersSingletonFactory_jset_total = .false.

contains

  function PlayersSingletonFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PlayersSingletonFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PlayersSingletonFactory)
      jresult => object
    end select
  end function

  function PlayersSingletonFactory_jstatic_total() result(jresult)
    integer(4) :: jresult
    if (.not. PlayersSingletonFactory_jset_total) then
      PlayersSingletonFactory_jset_total = .true.
    end if
    jresult = PlayersSingletonFactory_jcell_total
  end function

  subroutine PlayersSingletonFactory_jsetstatic_total(jvalue)
    integer(4), value :: jvalue
    PlayersSingletonFactory_jset_total = .true.
    PlayersSingletonFactory_jcell_total = jvalue
  end subroutine

  function PlayersSingletonFactory_jnew_0() result(this)
    class(PlayersSingletonFactory), pointer :: this
    allocate(this)
    this%jclass = 'PlayersSingletonFactory'
  end function
end module PlayersSingletonFactory_m

