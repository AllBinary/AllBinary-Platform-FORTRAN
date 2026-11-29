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
module MusicManagerFactory_m
  use JR_m
  use BasicArrayList_m
  use MusicManager_m
  use MusicService_m
  implicit none

  type, extends(JObject) :: MusicManagerFactory
  end type


contains

  function MusicManagerFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MusicManagerFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MusicManagerFactory)
      jresult => object
    end select
  end function

  function MusicManagerFactory_jnew_0() result(this)
    class(MusicManagerFactory), pointer :: this
    allocate(this)
    this%jclass = 'MusicManagerFactory'
  end function

  recursive function MusicManagerFactory_jm_createMusicManager_1(j_soundList) result(jresult)
    class(BasicArrayList), target, optional :: j_soundList
    class(MusicManager), pointer :: jresult
        jresult => MusicManager_jnew_2('MusicService', j_soundList)
        return
  end function
end module MusicManagerFactory_m

