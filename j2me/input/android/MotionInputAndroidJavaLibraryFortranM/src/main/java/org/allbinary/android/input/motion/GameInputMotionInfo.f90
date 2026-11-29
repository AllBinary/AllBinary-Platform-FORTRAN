!
! AllBinary Open License Version 1
! Copyright (c) 2009 AllBinary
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
! package org.allbinary.android.input.motion
module GameInputMotionInfo_m
  use JR_m
  implicit none

  type, extends(JObject) :: GameInputMotionInfo
    integer(4) :: f_MAX_API = 0
    integer(4) :: f_MAX_POINTERS = 0
  end type


contains

  function GameInputMotionInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GameInputMotionInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GameInputMotionInfo)
      jresult => object
    end select
  end function

  recursive function GameInputMotionInfo_jnew_2(j_maxApi, j_maxPointers) result(this)
    integer(4), value :: j_maxApi
    integer(4), value :: j_maxPointers
    class(GameInputMotionInfo), pointer :: this
    allocate(this)
    this%jclass = 'GameInputMotionInfo'
    
    
        this%f_MAX_API = j_maxApi
        this%f_MAX_POINTERS = j_maxPointers
  end function
end module GameInputMotionInfo_m

