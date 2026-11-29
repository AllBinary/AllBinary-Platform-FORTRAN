! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
module MusicService_m
  use JR_m
  use BaseMusicService_m
  implicit none

  type, extends(BaseMusicService) :: MusicService
  end type


contains

  function MusicService_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MusicService), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MusicService)
      jresult => object
    end select
  end function

  function MusicService_jnew_0() result(this)
    class(MusicService), pointer :: this
    allocate(this)
    this%jclass = 'MusicService'
  end function
end module MusicService_m

function MusicService_jnew_0_jext() result(this)
  use MusicService_m, only: JObject, MusicService_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => MusicService_jnew_0()
end function

