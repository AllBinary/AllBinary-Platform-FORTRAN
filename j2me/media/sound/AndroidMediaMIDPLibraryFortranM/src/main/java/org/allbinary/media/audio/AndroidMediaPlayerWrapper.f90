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
! package org.allbinary.media.audio
module AndroidMediaPlayerWrapper_m
  use JR_m
  use MediaException_m
  use Player_m
  use PlayerListener_m
  use MediaPlayer_m
  use NullAndroidCanvas_m
  use ResourceUtil_m
  use NullUtil_m
  use LogUtil_m
  use StringMaker_m
  use StringUtil_m
  use BasicPlayer_m
  use Integer_m
  implicit none

  type, extends(BasicPlayer) :: AndroidMediaPlayerWrapper
    class(LogUtil), pointer :: f_logUtil => null()
    class(MediaPlayer), pointer :: f_mediaPlayer => null()
  contains
    procedure :: jm_setLoopCount_1 => AndroidMediaPlayerWrapper_jm_setLoopCount_1
    procedure :: jm_addPlayerListener_1 => AndroidMediaPlayerWrapper_jm_addPlayerListener_1
    procedure :: jm_removePlayerListener_1 => AndroidMediaPlayerWrapper_jm_removePlayerListener_1
    procedure :: jm_getState_0 => AndroidMediaPlayerWrapper_jm_getState_0
    procedure :: jm_close_0 => AndroidMediaPlayerWrapper_jm_close_0
    procedure :: jm_start_0 => AndroidMediaPlayerWrapper_jm_start_0
    procedure :: jm_stop_0 => AndroidMediaPlayerWrapper_jm_stop_0
    procedure :: jm_update_1 => AndroidMediaPlayerWrapper_jm_update_1
    procedure :: jm_setVolume_2 => AndroidMediaPlayerWrapper_jm_setVolume_2
    procedure :: jm_getDuration_0 => AndroidMediaPlayerWrapper_jm_getDuration_0
    procedure :: jm_setMediaPlayer_1 => AndroidMediaPlayerWrapper_jm_setMediaPlayer_1
    procedure :: jm_getMediaPlayer_0 => AndroidMediaPlayerWrapper_jm_getMediaPlayer_0
  end type

  class(AndroidMediaPlayerWrapper), pointer, save :: AndroidMediaPlayerWrapper_jcell_NULL_ANDROID_MEDIA_PLA_3e42df43 => null()
  logical, save :: AndroidMediaPlayerWrapper_jset_NULL_ANDROID_MEDIA_PLAY_975d30b3 = .false.

contains

  function AndroidMediaPlayerWrapper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AndroidMediaPlayerWrapper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AndroidMediaPlayerWrapper)
      jresult => object
    end select
  end function

  function AndroidMediaPlayerWrapper_jstatic_NULL_ANDROID_MEDIA_P_89fbef4f() result(jresult)
    class(AndroidMediaPlayerWrapper), pointer :: jresult
    if (.not. AndroidMediaPlayerWrapper_jset_NULL_ANDROID_MEDIA_PLAY_975d30b3) then
      AndroidMediaPlayerWrapper_jset_NULL_ANDROID_MEDIA_PLAY_975d30b3 = .true.
      AndroidMediaPlayerWrapper_jcell_NULL_ANDROID_MEDIA_PLA_3e42df43 => AndroidMediaPlayerWrapper_jm_createPlayerWrapper_0()
    end if
    jresult => AndroidMediaPlayerWrapper_jcell_NULL_ANDROID_MEDIA_PLA_3e42df43
  end function

  subroutine AndroidMediaPlayerWrapper_jsetstatic_NULL_ANDROID_MEDI_7d930821(jvalue)
    class(AndroidMediaPlayerWrapper), target, optional :: jvalue
    AndroidMediaPlayerWrapper_jset_NULL_ANDROID_MEDIA_PLAY_975d30b3 = .true.
    if (present(jvalue)) then
      AndroidMediaPlayerWrapper_jcell_NULL_ANDROID_MEDIA_PLA_3e42df43 => jvalue
    else
      AndroidMediaPlayerWrapper_jcell_NULL_ANDROID_MEDIA_PLA_3e42df43 => null()
    end if
  end subroutine

  recursive function AndroidMediaPlayerWrapper_jnew_1(j_resource) result(this)
    character(len=*), intent(in) :: j_resource
    class(AndroidMediaPlayerWrapper), pointer :: this
    class(ResourceUtil), pointer :: j_resourceUtil
    class(MediaPlayer), pointer :: j_mediaPlayer
    class(StringUtil), pointer :: jtemp2
    integer(4) :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    integer(4) :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AndroidMediaPlayerWrapper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_mediaPlayer => NullAndroidCanvas_jstatic_NULL_MEDIA_PLAYER()
        continue ! try
            jtemp2 => StringUtil_jm_getInstance_0()
            if (JR_strEquals(j_resource, jtemp2%f_EMPTY_STRING)) then
                continue
            else
                j_resourceUtil => ResourceUtil_jm_getInstance_0()
                jtemp3 = j_resourceUtil%jm_getResourceId_1(j_resource)
                j_mediaPlayer => MediaPlayer_jm_create_2(j_resourceUtil%jm_getContext_0(), int(jtemp3, 4))
                if ((.not. associated(j_mediaPlayer))) then
                    jtemp8 => StringMaker_jnew_0()
                    jtemp7 => jtemp8%jm_append_1('Failed to create media player for: ')
                    jtemp9 = j_resourceUtil%jm_getResourceId_1(j_resource)
                    jtemp6 => jtemp7%jm_append_1(j_resource)
                    jtemp5 => jtemp6%jm_append_1(' with id: ')
                    jtemp4 => jtemp5%jm_append_1(JR_toString(jtemp9))
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
                call this%jm_setMediaPlayer_1(j_mediaPlayer)
                call this%f_mediaPlayer%jm_setLooping_1(.false.)
            end if
  end function

  recursive function AndroidMediaPlayerWrapper_jm_createPlayerWrapper_0() result(jresult)
    class(AndroidMediaPlayerWrapper), pointer :: jresult
    class(StringUtil), pointer :: jtemp1
        continue ! try
            jtemp1 => StringUtil_jm_getInstance_0()
            jresult => AndroidMediaPlayerWrapper_jnew_1(jtemp1%f_EMPTY_STRING)
            return
  end function

  recursive subroutine AndroidMediaPlayerWrapper_jm_setLoopCount_1(this, j_count)
    class(AndroidMediaPlayerWrapper), target :: this
    integer(4), value :: j_count
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%BasicPlayer%jm_setLoopCount_1(j_count)
        if (((.not. JR_same(this%f_mediaPlayer, NullAndroidCanvas_jstatic_NULL_MEDIA_PLAYER())) .and. associated(this%f_mediaPlayer))) then
            if ((j_count == 0)) then
                call this%f_mediaPlayer%jm_setLooping_1(.false.)
            else
                continue
            end if
        end if
  end subroutine

  recursive subroutine AndroidMediaPlayerWrapper_jm_addPlayerListener_1(this, j_playerListener)
    class(AndroidMediaPlayerWrapper), target :: this
    class(PlayerListener), target, optional :: j_playerListener
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%BasicPlayer%jm_addPlayerListener_1(j_playerListener)
  end subroutine

  recursive subroutine AndroidMediaPlayerWrapper_jm_removePlayerListener_1(this, j_playerListener)
    class(AndroidMediaPlayerWrapper), target :: this
    class(PlayerListener), target, optional :: j_playerListener
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%BasicPlayer%jm_removePlayerListener_1(j_playerListener)
  end subroutine

  recursive function AndroidMediaPlayerWrapper_jm_getState_0(this) result(jresult)
    class(AndroidMediaPlayerWrapper), target :: this
    integer(4) :: jresult
        if (this%f_mediaPlayer%jm_isPlaying_0()) then
            jresult = Player_jstatic_STARTED()
            return
        else
            jresult = Player_jstatic_PREFETCHED()
            return
        end if
  end function

  recursive subroutine AndroidMediaPlayerWrapper_jm_close_0(this)
    class(AndroidMediaPlayerWrapper), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_mediaPlayer%jm_release_0()
            this%f_mediaPlayer => NullAndroidCanvas_jstatic_NULL_MEDIA_PLAYER()
  end subroutine

  recursive subroutine AndroidMediaPlayerWrapper_jm_start_0(this)
    class(AndroidMediaPlayerWrapper), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if (this%f_mediaPlayer%jm_isPlaying_0()) then
                call this%f_mediaPlayer%jm_pause_0()
                call this%f_mediaPlayer%jm_seekTo_1(0)
            end if
            call this%f_mediaPlayer%jm_start_0()
            call this%BasicPlayer%jm_start_0()
  end subroutine

  recursive subroutine AndroidMediaPlayerWrapper_jm_stop_0(this)
    class(AndroidMediaPlayerWrapper), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_mediaPlayer%jm_stop_0()
            call this%f_mediaPlayer%jm_prepare_0()
            call this%BasicPlayer%jm_stop_0()
  end subroutine

  recursive subroutine AndroidMediaPlayerWrapper_jm_update_1(this, j_event)
    class(AndroidMediaPlayerWrapper), target :: this
    character(len=*), intent(in) :: j_event
    integer(4) :: j_size
    class(PlayerListener), pointer :: j_listener
    integer(4) :: j_index
    class(NullUtil), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(('LineEvent: ' // j_event), this, this%f_commonStrings%f_UPDATE)
        j_size = this%f_listenersList%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_listener => PlayerListener_jcast(this%f_listenersList%f_objectArray((j_index) + 1)%v)
            jtemp10 => NullUtil_jm_getInstance_0()
            call j_listener%jm_playerUpdate_3(this, j_event, jtemp10%f_NULL_OBJECT)
            j_index = j_index + 1
        end do
  end subroutine

  recursive subroutine AndroidMediaPlayerWrapper_jm_setVolume_2(this, j_leftVolume, j_rightVolume)
    class(AndroidMediaPlayerWrapper), target :: this
    integer(4), value :: j_leftVolume
    integer(4), value :: j_rightVolume
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_mediaPlayer%jm_setVolume_2(((real(j_leftVolume, 4)) / 100.0), ((real(j_rightVolume, 4)) / 100.0))
  end subroutine

  recursive function AndroidMediaPlayerWrapper_jm_getDuration_0(this) result(jresult)
    class(AndroidMediaPlayerWrapper), target :: this
    integer(8) :: jresult
        jresult = int(this%f_mediaPlayer%jm_getDuration_0(), 8)
        return
  end function

  recursive subroutine AndroidMediaPlayerWrapper_jm_setMediaPlayer_1(this, j_mediaPlayer)
    class(AndroidMediaPlayerWrapper), target :: this
    class(MediaPlayer), target, optional :: j_mediaPlayer
        this%f_mediaPlayer => j_mediaPlayer
  end subroutine

  recursive function AndroidMediaPlayerWrapper_jm_getMediaPlayer_0(this) result(jresult)
    class(AndroidMediaPlayerWrapper), target :: this
    class(MediaPlayer), pointer :: jresult
        jresult => this%f_mediaPlayer
        return
  end function
end module AndroidMediaPlayerWrapper_m

function AndroidMediaPlayerWrapper_jnew_1_jext(p1) result(this)
  use AndroidMediaPlayerWrapper_m, only: JObject, AndroidMediaPlayerWrapper_jnew_1
  implicit none
      character(len=*), intent(in) :: p1
  class(JObject), pointer :: this
  this => AndroidMediaPlayerWrapper_jnew_1(p1)
end function

