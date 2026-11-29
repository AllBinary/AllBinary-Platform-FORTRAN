! 
! AllBinary Open License Version 1 
! Copyright (c) 2025 AllBinary 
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
! package org.allbinary.media.audio.music
module BaseMusicService_m
  use JR_m
  implicit none

  type, extends(JObject) :: BaseMusicService
  end type


contains

  function BaseMusicService_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BaseMusicService), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BaseMusicService)
      jresult => object
    end select
  end function

  function BaseMusicService_jnew_0() result(this)
    class(BaseMusicService), pointer :: this
    allocate(this)
    this%jclass = 'BaseMusicService'
  end function
end module BaseMusicService_m

