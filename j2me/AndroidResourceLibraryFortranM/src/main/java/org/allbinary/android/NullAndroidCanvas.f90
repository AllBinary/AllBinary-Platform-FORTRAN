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
! package org.allbinary.android
module NullAndroidCanvas_m
  use JR_m
  use Canvas_m
  use MediaPlayer_m
  implicit none

  type, extends(JObject) :: NullAndroidCanvas
  end type

  class(Canvas), pointer, save :: NullAndroidCanvas_jcell_NULL_CANVAS => null()
  logical, save :: NullAndroidCanvas_jset_NULL_CANVAS = .false.
  class(MediaPlayer), pointer, save :: NullAndroidCanvas_jcell_NULL_MEDIA_PLAYER => null()
  logical, save :: NullAndroidCanvas_jset_NULL_MEDIA_PLAYER = .false.

contains

  function NullAndroidCanvas_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NullAndroidCanvas), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NullAndroidCanvas)
      jresult => object
    end select
  end function

  function NullAndroidCanvas_jstatic_NULL_CANVAS() result(jresult)
    class(Canvas), pointer :: jresult
    if (.not. NullAndroidCanvas_jset_NULL_CANVAS) then
      NullAndroidCanvas_jset_NULL_CANVAS = .true.
      NullAndroidCanvas_jcell_NULL_CANVAS => Canvas_jnew_0()
    end if
    jresult => NullAndroidCanvas_jcell_NULL_CANVAS
  end function

  subroutine NullAndroidCanvas_jsetstatic_NULL_CANVAS(jvalue)
    class(Canvas), target, optional :: jvalue
    NullAndroidCanvas_jset_NULL_CANVAS = .true.
    if (present(jvalue)) then
      NullAndroidCanvas_jcell_NULL_CANVAS => jvalue
    else
      NullAndroidCanvas_jcell_NULL_CANVAS => null()
    end if
  end subroutine

  function NullAndroidCanvas_jstatic_NULL_MEDIA_PLAYER() result(jresult)
    class(MediaPlayer), pointer :: jresult
    if (.not. NullAndroidCanvas_jset_NULL_MEDIA_PLAYER) then
      NullAndroidCanvas_jset_NULL_MEDIA_PLAYER = .true.
      NullAndroidCanvas_jcell_NULL_MEDIA_PLAYER => MediaPlayer_jnew_0()
    end if
    jresult => NullAndroidCanvas_jcell_NULL_MEDIA_PLAYER
  end function

  subroutine NullAndroidCanvas_jsetstatic_NULL_MEDIA_PLAYER(jvalue)
    class(MediaPlayer), target, optional :: jvalue
    NullAndroidCanvas_jset_NULL_MEDIA_PLAYER = .true.
    if (present(jvalue)) then
      NullAndroidCanvas_jcell_NULL_MEDIA_PLAYER => jvalue
    else
      NullAndroidCanvas_jcell_NULL_MEDIA_PLAYER => null()
    end if
  end subroutine

  function NullAndroidCanvas_jnew_0() result(this)
    class(NullAndroidCanvas), pointer :: this
    allocate(this)
    this%jclass = 'NullAndroidCanvas'
  end function
end module NullAndroidCanvas_m

