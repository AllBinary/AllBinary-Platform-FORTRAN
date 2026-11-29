! Generated Code Do Not Modify
! package org.allbinary.media.audio.music
module BaseMusicService_m
  use JR_m
  use Service_m
  use Intent_m
  use MediaPlayer_m
  use IBinder_m
  use NullAndroidCanvas_m
  use LogUtil_m
  use CommonLabels_m
  use CommonStateStrings_m
  use CommonStrings_m
  use ARunnable_m
  use System_m
  use Thread_m
  use MusicStrings_m
  implicit none

  type, extends(Service) :: BaseMusicService
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(CommonStateStrings), pointer :: f_commonStateStrings => null()
    character(len=:), allocatable :: f_ALREADY_PLAYING
    character(len=:), allocatable :: f_WAITING_FOR_MUSIC_TO_END
    class(MediaPlayer), pointer :: f_player => null()
    integer(4) :: f_songId = 0
    integer(4) :: f_leftVolume = 0
    integer(4) :: f_rightVolume = 0
  contains
    procedure :: jm_onBind_1 => BaseMusicService_jm_onBind_1
    procedure :: jm_onCreate_0 => BaseMusicService_jm_onCreate_0
    procedure :: jm_onDestroy_0 => BaseMusicService_jm_onDestroy_0
    procedure :: jm_pause_0 => BaseMusicService_jm_pause_0
    procedure :: jm_resume_0 => BaseMusicService_jm_resume_0
    procedure :: jm_start_0 => BaseMusicService_jm_start_0
    procedure :: jm_onStart_2 => BaseMusicService_jm_onStart_2
    procedure :: jm_onStartCommand_3 => BaseMusicService_jm_onStartCommand_3
    procedure :: jm_onStartCommandIntent_1 => BaseMusicService_jm_onStartCommandIntent_1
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
    this%f_ALREADY_PLAYING = ''
    this%f_WAITING_FOR_MUSIC_TO_END = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_commonStateStrings => CommonStateStrings_jm_getInstance_0()
    this%f_ALREADY_PLAYING = 'This is one song per music service'
    this%f_WAITING_FOR_MUSIC_TO_END = 'Waiting for music to end'
    this%f_player => NullAndroidCanvas_jstatic_NULL_MEDIA_PLAYER()
    this%f_songId = (-1)
    this%f_leftVolume = (-1)
    this%f_rightVolume = (-1)
  end function

  recursive function BaseMusicService_jm_onBind_1(this, j_intent) result(jresult)
    class(BaseMusicService), target :: this
    class(Intent), target, optional :: j_intent
    class(IBinder), pointer :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStateStrings%f_BIND)
        jresult => null()
        return
  end function

  recursive subroutine BaseMusicService_jm_onCreate_0(this)
    class(BaseMusicService), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStateStrings%f_CREATE)
  end subroutine

  recursive subroutine BaseMusicService_jm_onDestroy_0(this)
    class(BaseMusicService), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStateStrings%f_DESTROY)
        if ((.not. JR_same(this%f_player, NullAndroidCanvas_jstatic_NULL_MEDIA_PLAYER()))) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStateStrings%f_PAUSE)
            call this%f_player%jm_stop_0()
            call this%f_player%jm_reset_0()
            call this%f_player%jm_release_0()
        end if
  end subroutine

  recursive subroutine BaseMusicService_jm_pause_0(this)
    class(BaseMusicService), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. JR_same(this%f_player, NullAndroidCanvas_jstatic_NULL_MEDIA_PLAYER()))) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStateStrings%f_PAUSE)
            call this%f_player%jm_pause_0()
        end if
  end subroutine

  recursive subroutine BaseMusicService_jm_resume_0(this)
    class(BaseMusicService), target :: this
    logical :: jsc_N71315
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jsc_N71315 = (.not. JR_same(this%f_player, NullAndroidCanvas_jstatic_NULL_MEDIA_PLAYER()))
        if (jsc_N71315) then
            jsc_N71315 = (.not. this%f_player%jm_isPlaying_0())
        end if
        if (jsc_N71315) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStateStrings%f_RESUME)
            call this%f_player%jm_start_0()
        end if
  end subroutine

  recursive subroutine BaseMusicService_jm_start_0(this)
    class(BaseMusicService), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_player => MediaPlayer_jm_create_2(this, this%f_songId)
        call this%f_player%jm_setVolume_2(((real(this%f_leftVolume, 4)) / 100.0), ((real(this%f_rightVolume, 4)) / 100.0))
        call this%f_player%jm_setLooping_1(.false.)
        call this%f_player%jm_start_0()
  end subroutine

  recursive subroutine BaseMusicService_jm_onStart_2(this, j_intent, j_startid)
    class(BaseMusicService), target :: this
    class(Intent), target, optional :: j_intent
    integer(4), value :: j_startid
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_onStartCommandIntent_1(j_intent)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStateStrings%f_START)
  end subroutine

  recursive function BaseMusicService_jm_onStartCommand_3(this, j_intent, j_flags, j_startId) result(jresult)
    class(BaseMusicService), target :: this
    class(Intent), target, optional :: j_intent
    integer(4), value :: j_flags
    integer(4), value :: j_startId
    integer(4) :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_onStartCommandIntent_1(j_intent)
        jresult = Service_jstatic_START_STICKY()
        return
  end function

  recursive subroutine BaseMusicService_jm_onStartCommandIntent_1(this, j_intent)
    class(BaseMusicService), target :: this
    class(Intent), target, optional :: j_intent
    class(MusicStrings), pointer :: j_musicStrings
    integer(4) :: j_command
    class(MediaPlayer), pointer :: j_player
    class(JObject), pointer :: j_runnable
    class(Thread), pointer :: j_thread
    class(CommonLabels), pointer :: jtemp1
    logical :: jsc_N72741
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStateStrings%f_ON_START_COMMAND)
        j_musicStrings => MusicStrings_jm_getInstance_0()
        if (present(j_intent)) then
            j_command = j_intent%jm_getIntExtra_2(this%f_commonStateStrings%f_ON_START_COMMAND, (-1))
            jtemp1 => CommonLabels_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3((jtemp1%f_COMMAND_LABEL // JR_intString(j_command)), this, this%f_commonStateStrings%f_ON_START_COMMAND)
            if ((j_command == 1)) then
                call this%jm_pause_0()
                return
            else if ((j_command == 2)) then
                call this%jm_resume_0()
                return
            else
                this%f_songId = j_intent%jm_getIntExtra_2(j_musicStrings%f_SONG_EXTRA, (-1))
                this%f_leftVolume = j_intent%jm_getIntExtra_2(j_musicStrings%f_LEFT_VOLUME, (-1))
                this%f_rightVolume = j_intent%jm_getIntExtra_2(j_musicStrings%f_RIGHT_VOLUME, (-1))
            end if
        else
            error stop JR_toString(JR_newJObject('RuntimeException'))
        end if
        if ((this%f_songId /= (-1))) then
            call System_jm_gc_0()
            jsc_N72741 = (.not. JR_same(this%f_player, NullAndroidCanvas_jstatic_NULL_MEDIA_PLAYER()))
            if (jsc_N72741) then
                jsc_N72741 = this%f_player%jm_isPlaying_0()
            end if
            if (jsc_N72741) then
                j_player => this%f_player
                call this%f_logUtil%jm_putF_3(this%f_ALREADY_PLAYING, this, this%f_commonStateStrings%f_ON_START_COMMAND)
                j_runnable => MusicRunnable_jnew_3(this, j_player, j_intent)
                j_thread => Thread_jnew_1(j_runnable)
                call j_thread%jm_start_0()
                return
            end if
            call this%jm_start_0()
        end if
  end subroutine
end module BaseMusicService_m

function BaseMusicService_jnew_0_jext() result(this)
  use BaseMusicService_m, only: JObject, BaseMusicService_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => BaseMusicService_jnew_0()
end function

