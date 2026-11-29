! 
! AllBinary Open License Version 1 
! Copyright (c) 2003 AllBinary 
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
! package org.allbinary.game.input
module RTSPlayerGameInputProcessor_m
  use JR_m
  use GameInputProcessor_m
  use RTSPlayerGameInput_m
  implicit none

  type, extends(GameInputProcessor) :: RTSPlayerGameInputProcessor
    class(RTSPlayerGameInput), pointer :: f_rtsPlayerGameInput => null()
  end type


contains

  function RTSPlayerGameInputProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RTSPlayerGameInputProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RTSPlayerGameInputProcessor)
      jresult => object
    end select
  end function

  recursive function RTSPlayerGameInputProcessor_jnew_1(j_rtsPlayerGameInput) result(this)
    class(RTSPlayerGameInput), target, optional :: j_rtsPlayerGameInput
    class(RTSPlayerGameInputProcessor), pointer :: this
    allocate(this)
    this%jclass = 'RTSPlayerGameInputProcessor'
    
        this%f_rtsPlayerGameInput => j_rtsPlayerGameInput
  end function
end module RTSPlayerGameInputProcessor_m

