! Generated Code Do Not Modify
! package org.allbinary.media.audio.music
module MusicManager_m
  use JR_m
  use Activity_m
  use Context_m
  use Intent_m
  use AndroidServicesUtil_m
  use ResourceUtil_m
  use PreLogUtil_m
  use StringMaker_m
  use StringUtil_m
  use NoSound_m
  use Sound_m
  use CommonStateStrings_m
  use CommonStrings_m
  use GameTickTimeDelayHelper_m
  use GameTickTimeDelayHelperFactory_m
  use TimeDelayHelper_m
  use BasicArrayList_m
  use BasicArrayListUtil_m
  use MusicStrings_m
  use Integer_m
  implicit none

  type, extends(JObject) :: MusicManager
    character(len=:), allocatable :: f_PLAY
    character(len=:), allocatable :: f_FOR
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(MusicStrings), pointer :: f_musicStrings => null()
    class(CommonStateStrings), pointer :: f_commonStateStrings => null()
    class(BasicArrayListUtil), pointer :: f_basicArrayListUtil => null()
    class(ResourceUtil), pointer :: f_resourceUtil => null()
    class(AndroidServicesUtil), pointer :: f_androidServicesUtil => null()
    class(GameTickTimeDelayHelper), pointer :: f_gameTickTimeDelayHelper => null()
    class(TimeDelayHelper), pointer :: f_timeDelayHelper => null()
    class(TimeDelayHelper), pointer :: f_timeDelayHelper2 => null()
    class(BasicArrayList), pointer :: f_songList => null()
    class(Sound), pointer :: f_currentSongSound => null()
    class(Sound), pointer :: f_nextSongSound => null()
    integer(4) :: f_leftVolume = 0
    integer(4) :: f_rightVolume = 0
    character(len=:), allocatable :: f_musicServiceClass
    class(Intent), pointer :: f_currentIntent => null()
  contains
    procedure :: jm_nextSong_3 => MusicManager_jm_nextSong_3
    procedure :: jm_reset_0 => MusicManager_jm_reset_0
    procedure :: jm_process_0 => MusicManager_jm_process_0
    procedure :: jm_show_0 => MusicManager_jm_show_0
    procedure :: jm_startNewSong_0 => MusicManager_jm_startNewSong_0
    procedure :: jm_stop_0 => MusicManager_jm_stop_0
  end type


contains

  function MusicManager_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MusicManager), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MusicManager)
      jresult => object
    end select
  end function

  recursive function MusicManager_jnew_2(j_musicServiceClass, j_songList) result(this)
    character(len=*), intent(in) :: j_musicServiceClass
    class(BasicArrayList), target, optional :: j_songList
    class(MusicManager), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'MusicManager'
    this%f_PLAY = ''
    this%f_FOR = ''
    this%f_musicServiceClass = ''
    this%f_PLAY = 'Play '
    this%f_FOR = ' for: '
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_musicStrings => MusicStrings_jm_getInstance_0()
    this%f_commonStateStrings => CommonStateStrings_jm_getInstance_0()
    this%f_basicArrayListUtil => BasicArrayListUtil_jm_getInstance_0()
    this%f_resourceUtil => ResourceUtil_jm_getInstance_0()
    this%f_androidServicesUtil => AndroidServicesUtil_jm_getInstance_0()
    this%f_gameTickTimeDelayHelper => GameTickTimeDelayHelperFactory_jm_getInstance_0()
    this%f_timeDelayHelper => TimeDelayHelper_jnew_1(0)
    this%f_timeDelayHelper2 => TimeDelayHelper_jnew_1(1200)
    
    this%f_currentSongSound => NoSound_jm_getInstance_0()
    this%f_nextSongSound => NoSound_jm_getInstance_0()
    this%f_leftVolume = 100
    this%f_rightVolume = 100
    
    
        call PreLogUtil_jm_put_3((this%f_commonStateStrings%f_CONTEXT // this%f_resourceUtil%jm_getContext_0()), this, this%f_commonStrings%f_CONSTRUCTOR)
        this%f_musicServiceClass = j_musicServiceClass
        this%f_currentIntent => Intent_jnew_2(this%f_resourceUtil%jm_getContext_0(), j_musicServiceClass)
        this%f_songList => j_songList
  end function

  recursive subroutine MusicManager_jm_nextSong_3(this, j_nextSongSound, j_leftVolume, j_rightVolume)
    class(MusicManager), target :: this
    class(Sound), target, optional :: j_nextSongSound
    class(Sound), pointer :: j_nextSongSound_jlocal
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
    j_nextSongSound_jlocal => null()
    if (present(j_nextSongSound)) j_nextSongSound_jlocal => j_nextSongSound
        if ((.not. associated(j_nextSongSound_jlocal))) then
            j_nextSongSound_jlocal => NoSound_jm_getInstance_0()
        end if
        this%f_nextSongSound => j_nextSongSound_jlocal
        this%f_leftVolume = j_leftVolume
        this%f_rightVolume = j_rightVolume
        call this%jm_reset_0()
  end subroutine

  recursive subroutine MusicManager_jm_reset_0(this)
    class(MusicManager), target :: this
        this%f_timeDelayHelper%f_delay = 0
  end subroutine

  recursive subroutine MusicManager_jm_process_0(this)
    class(MusicManager), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((this%f_songList%jm_size_0() == 0)) then
            return
        end if
        if (this%f_timeDelayHelper%jm_isTime_1(this%f_gameTickTimeDelayHelper%f_startTime)) then
            call this%jm_startNewSong_0()
            return
        end if
        if (this%f_timeDelayHelper2%jm_isTime_1(this%f_gameTickTimeDelayHelper%f_startTime)) then
            if (this%f_androidServicesUtil%jm_isServiceRunning_1(this%f_musicServiceClass)) then
                continue
            else
                call this%jm_startNewSong_0()
            end if
        end if
  end subroutine

  recursive subroutine MusicManager_jm_show_0(this)
    class(MusicManager), target :: this
    class(Sound), pointer :: j_sound
    integer(8) :: j_duration
    integer(4) :: j_index
    class(StringMaker), pointer :: jtemp1
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    integer(4) :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_index = this%f_songList%jm_size_0()
        do
            j_index = j_index - 1
        jtemp6 = j_index
            if (.not. ((jtemp6 >= 0))) exit
            j_sound => Sound_jcast(this%f_songList%jm_get_1(j_index))
            j_duration = int(j_sound%jm_getDuration_0(), 8)
            jtemp5 => StringMaker_jnew_0()
            jtemp4 => jtemp5%jm_append_1(this%f_PLAY)
            jtemp3 => jtemp4%jm_append_1(j_sound%jm_getResource_0())
            jtemp2 => jtemp3%jm_append_1(this%f_FOR)
            jtemp1 => jtemp2%jm_appendlong_1(j_duration)
            call PreLogUtil_jm_put_3(jtemp1%jm_toString_0(), this, this%f_commonStrings%f_PROCESS)
        end do
  end subroutine

  recursive subroutine MusicManager_jm_startNewSong_0(this)
    class(MusicManager), target :: this
    integer(8) :: j_duration
    character(len=:), allocatable :: j_resource
    class(Context), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(StringMaker), pointer :: jtemp11
    class(StringMaker), pointer :: jtemp12
    integer(4) :: jtemp13
    class(Context), pointer :: jtemp14
    class(StringUtil), pointer :: jtemp15
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp7 => this%f_resourceUtil%jm_getContext_0()
            call jtemp7%jm_stopService_1(this%f_currentIntent)
            if (JR_same(this%f_nextSongSound, NoSound_jm_getInstance_0())) then
                this%f_currentSongSound => Sound_jcast(this%f_basicArrayListUtil%jm_getRandom_1(this%f_songList))
            else
                this%f_currentSongSound => this%f_nextSongSound
                this%f_nextSongSound => NoSound_jm_getInstance_0()
            end if
            j_duration = int(this%f_currentSongSound%jm_getDuration_0(), 8)
            jtemp12 => StringMaker_jnew_0()
            jtemp11 => jtemp12%jm_append_1(this%f_PLAY)
            jtemp10 => jtemp11%jm_append_1(this%f_currentSongSound%jm_getResource_0())
            jtemp9 => jtemp10%jm_append_1(this%f_FOR)
            jtemp8 => jtemp9%jm_appendlong_1(j_duration)
            call PreLogUtil_jm_put_3(jtemp8%jm_toString_0(), this, this%f_commonStrings%f_PROCESS)
            this%f_timeDelayHelper%f_delay = JR_l2i(j_duration)
            jtemp13 = this%f_resourceUtil%jm_getResourceId_1(this%f_currentSongSound%jm_getResource_0())
            call this%f_currentIntent%jm_putExtra_2(this%f_musicStrings%f_SONG_EXTRA, int(jtemp13, 4))
            call this%f_currentIntent%jm_putExtra_2(this%f_musicStrings%f_LEFT_VOLUME, this%f_leftVolume)
            call this%f_currentIntent%jm_putExtra_2(this%f_musicStrings%f_RIGHT_VOLUME, this%f_rightVolume)
            jtemp14 => this%f_resourceUtil%jm_getContext_0()
            call jtemp14%jm_startService_1(this%f_currentIntent)
  end subroutine

  recursive subroutine MusicManager_jm_stop_0(this)
    class(MusicManager), target :: this
    class(Context), pointer :: jtemp16
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp16 => this%f_resourceUtil%jm_getContext_0()
        call jtemp16%jm_stopService_1(this%f_currentIntent)
  end subroutine

  recursive subroutine MusicManager_jm_pause_2(j_activity, j_musicServiceClass)
    class(Activity), target, optional :: j_activity
    character(len=*), intent(in) :: j_musicServiceClass
    class(CommonStateStrings), pointer :: j_commonStateStrings
    class(Intent), pointer :: j_musicPauseIntent
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonStateStrings => CommonStateStrings_jm_getInstance_0()
        j_musicPauseIntent => Intent_jnew_2(Context_jcast(j_activity), j_musicServiceClass)
        call j_musicPauseIntent%jm_putExtra_2(j_commonStateStrings%f_ON_START_COMMAND, 1)
        call j_activity%jm_startService_1(j_musicPauseIntent)
  end subroutine

  recursive subroutine MusicManager_jm_resume_2(j_activity, j_musicServiceClass)
    class(Activity), target, optional :: j_activity
    character(len=*), intent(in) :: j_musicServiceClass
    class(CommonStateStrings), pointer :: j_commonStateStrings
    class(Intent), pointer :: j_musicResumeIntent
    class(AndroidServicesUtil), pointer :: jtemp17
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp17 => AndroidServicesUtil_jm_getInstance_0()
        if (jtemp17%jm_isServiceRunning_1(j_musicServiceClass)) then
            j_commonStateStrings => CommonStateStrings_jm_getInstance_0()
            j_musicResumeIntent => Intent_jnew_2(j_activity, j_musicServiceClass)
            call j_musicResumeIntent%jm_putExtra_2(j_commonStateStrings%f_ON_START_COMMAND, 2)
            call j_activity%jm_startService_1(j_musicResumeIntent)
        end if
  end subroutine
end module MusicManager_m

