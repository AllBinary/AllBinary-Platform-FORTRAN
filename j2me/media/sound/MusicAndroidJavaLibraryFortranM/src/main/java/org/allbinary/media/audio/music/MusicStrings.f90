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
! package org.allbinary.media.audio.music
module MusicStrings_m
  use JR_m
  implicit none

  type, extends(JObject) :: MusicStrings
    character(len=:), allocatable :: f_SONG_EXTRA
    character(len=:), allocatable :: f_LEFT_VOLUME
    character(len=:), allocatable :: f_RIGHT_VOLUME
  end type

  class(MusicStrings), pointer, save :: MusicStrings_jcell_instance => null()
  logical, save :: MusicStrings_jset_instance = .false.

contains

  function MusicStrings_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MusicStrings), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MusicStrings)
      jresult => object
    end select
  end function

  function MusicStrings_jstatic_instance() result(jresult)
    class(MusicStrings), pointer :: jresult
    if (.not. MusicStrings_jset_instance) then
      MusicStrings_jset_instance = .true.
      MusicStrings_jcell_instance => MusicStrings_jnew_0()
    end if
    jresult => MusicStrings_jcell_instance
  end function

  subroutine MusicStrings_jsetstatic_instance(jvalue)
    class(MusicStrings), target, optional :: jvalue
    MusicStrings_jset_instance = .true.
    if (present(jvalue)) then
      MusicStrings_jcell_instance => jvalue
    else
      MusicStrings_jcell_instance => null()
    end if
  end subroutine

  function MusicStrings_jnew_0() result(this)
    class(MusicStrings), pointer :: this
    allocate(this)
    this%jclass = 'MusicStrings'
    this%f_SONG_EXTRA = ''
    this%f_LEFT_VOLUME = ''
    this%f_RIGHT_VOLUME = ''
    this%f_SONG_EXTRA = 'SONG'
    this%f_LEFT_VOLUME = 'LEFT_VOLUME'
    this%f_RIGHT_VOLUME = 'RIGHT_VOLUME'
  end function

  recursive function MusicStrings_jm_getInstance_0() result(jresult)
    class(MusicStrings), pointer :: jresult
        jresult => MusicStrings_jstatic_instance()
        return
  end function
end module MusicStrings_m

