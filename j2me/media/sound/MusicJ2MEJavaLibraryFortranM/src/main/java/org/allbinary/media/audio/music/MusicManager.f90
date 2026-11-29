! Generated Code Do Not Modify
! package org.allbinary.media.audio.music
module MusicManager_m
  use JR_m
  use Player_m
  use PlayerListener_m
  use AvianUtil_m
  use PreLogUtil_m
  use StringMaker_m
  use StringUtil_m
  use NoSound_m
  use PlayerStateUtil_m
  use Sound_m
  use CommonLabels_m
  use CommonSeps_m
  use CommonStrings_m
  use GameTickTimeDelayHelper_m
  use GameTickTimeDelayHelperFactory_m
  use TimeDelayHelper_m
  use BasicArrayList_m
  use BasicArrayListUtil_m
  use Thread_m
  implicit none

  type, extends(JObject) :: MusicManager
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(CommonSeps), pointer :: f_commonSeps => null()
    class(BasicArrayListUtil), pointer :: f_basicArrayListUtil => null()
    class(GameTickTimeDelayHelper), pointer :: f_gameTickTimeDelayHelper => null()
    class(PlayerStateUtil), pointer :: f_playerStateUtil => null()
    class(TimeDelayHelper), pointer :: f_timeDelayHelper => null()
    class(PlayerListener), pointer :: f_playerListener => null()
    character(len=:), allocatable :: f_PLAY
    character(len=:), allocatable :: f_SONG
    character(len=:), allocatable :: f_NEXT_SONG
    character(len=:), allocatable :: f_STOPPING
    character(len=:), allocatable :: f_ENDING
    character(len=:), allocatable :: f_WAITING_FOR_MEDIA_TO_END
    character(len=:), allocatable :: f_ALREADY_PLAYING
    character(len=:), allocatable :: f_ALREADY_ENDED
    class(BasicArrayList), pointer :: f_songList => null()
    class(Sound), pointer :: f_currentSongSound => null()
    class(Sound), pointer :: f_nextSongSound => null()
    logical :: f_reset = .false.
    logical :: f_noDuration = .false.
    logical :: f_stopped = .false.
  contains
    procedure :: jm_startNewSong_0 => MusicManager_jm_startNewSong_0
    procedure :: jm_nextSong_3 => MusicManager_jm_nextSong_3
    procedure :: jm_reset_0 => MusicManager_jm_reset_0
    procedure :: jm_process_0 => MusicManager_jm_process_0
    procedure :: jm_waitForStateChange_2 => MusicManager_jm_waitForStateChange_2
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
    class(CommonLabels), pointer :: jtemp1
    allocate(this)
    this%jclass = 'MusicManager'
    this%f_PLAY = ''
    this%f_SONG = ''
    this%f_NEXT_SONG = ''
    this%f_STOPPING = ''
    this%f_ENDING = ''
    this%f_WAITING_FOR_MEDIA_TO_END = ''
    this%f_ALREADY_PLAYING = ''
    this%f_ALREADY_ENDED = ''
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_commonSeps => CommonSeps_jm_getInstance_0()
    this%f_basicArrayListUtil => BasicArrayListUtil_jm_getInstance_0()
    this%f_gameTickTimeDelayHelper => GameTickTimeDelayHelperFactory_jm_getInstance_0()
    this%f_playerStateUtil => PlayerStateUtil_jm_getInstance_0()
    this%f_timeDelayHelper => TimeDelayHelper_jnew_1(0)
    this%f_playerListener => MusicManagerPlayerListener_jnew_1(this)
    this%f_PLAY = 'Play '
    this%f_SONG = ' for: '
    jtemp1 => CommonLabels_jm_getInstance_0()
    this%f_NEXT_SONG = (jtemp1%f_NEXT // ' Song: ')
    this%f_STOPPING = 'Stopping Current Song: '
    this%f_ENDING = 'Ending Current Song: '
    this%f_WAITING_FOR_MEDIA_TO_END = 'Waiting for media to end'
    this%f_ALREADY_PLAYING = 'Already Playing: '
    this%f_ALREADY_ENDED = 'Last Song already ended: '
    
    this%f_currentSongSound => NoSound_jm_getInstance_0()
    this%f_nextSongSound => NoSound_jm_getInstance_0()
    
    
    this%f_stopped = .true.
        this%f_songList => j_songList
  end function

  recursive subroutine MusicManager_jm_startNewSong_0(this)
    class(MusicManager), target :: this
    class(Sound), pointer :: j_randomSongSound
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (JR_same(this%f_nextSongSound, NoSound_jm_getInstance_0())) then
            j_randomSongSound => Sound_jcast(this%f_basicArrayListUtil%jm_getRandom_1(this%f_songList))
            call this%jm_nextSong_3(j_randomSongSound, 0, 0)
        end if
        call this%jm_process_0()
  end subroutine

  recursive subroutine MusicManager_jm_nextSong_3(this, j_nextSongSound, j_leftVolume, j_rightVolume)
    class(MusicManager), target :: this
    class(Sound), target, optional :: j_nextSongSound
    integer(4), value :: j_leftVolume
    integer(4), value :: j_rightVolume
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp4 => StringMaker_jnew_0()
        jtemp3 => jtemp4%jm_append_1(this%f_NEXT_SONG)
        jtemp2 => jtemp3%jm_append_1(j_nextSongSound%jm_getResource_0())
        call PreLogUtil_jm_put_3(jtemp2%jm_toString_0(), this, this%f_commonStrings%f_PROCESS)
        this%f_nextSongSound => j_nextSongSound
        call this%jm_reset_0()
        this%f_stopped = .false.
  end subroutine

  recursive subroutine MusicManager_jm_reset_0(this)
    class(MusicManager), target :: this
        this%f_reset = .true.
  end subroutine

  recursive subroutine MusicManager_jm_process_0(this)
    class(MusicManager), target :: this
    class(Sound), pointer :: j_endingCurrentSongSound
    class(Sound), pointer :: j_nextSongSound
    class(Sound), pointer :: j_startingCurrentSongSound
    integer(8) :: j_duration
    character(len=:), allocatable :: j_NO_DURATION_FOR
    character(len=:), allocatable :: j_resource
    class(BasicArrayListUtil), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(Player), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(StringMaker), pointer :: jtemp11
    class(StringMaker), pointer :: jtemp12
    class(StringMaker), pointer :: jtemp13
    class(StringMaker), pointer :: jtemp14
    class(Player), pointer :: jtemp15
    class(Player), pointer :: jtemp16
    class(Player), pointer :: jtemp17
    class(StringMaker), pointer :: jtemp18
    class(StringMaker), pointer :: jtemp19
    class(StringMaker), pointer :: jtemp20
    class(StringMaker), pointer :: jtemp21
    class(Player), pointer :: jtemp22
    class(Player), pointer :: jtemp23
    class(Player), pointer :: jtemp24
    class(StringMaker), pointer :: jtemp25
    class(StringMaker), pointer :: jtemp26
    class(StringMaker), pointer :: jtemp27
    class(StringMaker), pointer :: jtemp28
    class(StringMaker), pointer :: jtemp29
    class(Player), pointer :: jtemp30
    class(StringMaker), pointer :: jtemp31
    class(StringMaker), pointer :: jtemp32
    class(StringMaker), pointer :: jtemp33
    class(StringMaker), pointer :: jtemp34
    class(StringMaker), pointer :: jtemp35
    class(StringMaker), pointer :: jtemp36
    class(StringMaker), pointer :: jtemp37
    class(StringMaker), pointer :: jtemp38
    class(Player), pointer :: jtemp39
    class(StringUtil), pointer :: jtemp40
    logical :: jsc_N76763
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if (this%f_stopped) then
                return
            end if
            if ((this%f_songList%jm_size_0() == 0)) then
                return
            end if
            if ((((this%f_timeDelayHelper%jm_isTime_1(this%f_gameTickTimeDelayHelper%f_startTime) .and. (.not. this%f_noDuration))) .or. this%f_reset)) then
                this%f_reset = .false.
                this%f_noDuration = .false.
                j_endingCurrentSongSound => this%f_currentSongSound
                j_nextSongSound => this%f_nextSongSound
                this%f_nextSongSound => NoSound_jm_getInstance_0()
                if (JR_same(j_nextSongSound, NoSound_jm_getInstance_0())) then
                    jtemp5 => BasicArrayListUtil_jm_getInstance_0()
                    this%f_currentSongSound => Sound_jcast(jtemp5%jm_getRandom_1(this%f_songList))
                else
                    this%f_currentSongSound => j_nextSongSound
                end if
                j_startingCurrentSongSound => this%f_currentSongSound
                j_duration = int(this%f_currentSongSound%jm_getDuration_0(), 8)
                this%f_timeDelayHelper%f_delay = JR_l2i(j_duration)
                if ((j_duration <= 0_8)) then
                    j_NO_DURATION_FOR = 'No Duration for: '
                    jtemp8 => StringMaker_jnew_0()
                    jtemp7 => jtemp8%jm_append_1(j_NO_DURATION_FOR)
                    jtemp6 => jtemp7%jm_append_1(this%f_currentSongSound%jm_getResource_0())
                    call PreLogUtil_jm_put_3(jtemp6%jm_toString_0(), this, this%f_commonStrings%f_PROCESS)
                    jtemp9 => this%f_currentSongSound%jm_getPlayerP_0()
                    call jtemp9%jm_addPlayerListener_1(this%f_playerListener)
                    this%f_noDuration = .true.
                end if
                if ((.not. JR_same(j_endingCurrentSongSound, NoSound_jm_getInstance_0()))) then
                    jsc_N76763 = JR_same(j_endingCurrentSongSound, j_startingCurrentSongSound)
                    if (jsc_N76763) then
                        jtemp16 => j_endingCurrentSongSound%jm_getPlayerP_0()
                        jsc_N76763 = (jtemp16%jm_getState_0() == Player_jstatic_STARTED())
                    end if
                    if (jsc_N76763) then
                        jtemp33 => StringMaker_jnew_0()
                        jtemp32 => jtemp33%jm_append_1(this%f_ALREADY_PLAYING)
                        jtemp31 => jtemp32%jm_append_1(j_endingCurrentSongSound%jm_getResource_0())
                        call PreLogUtil_jm_put_3(jtemp31%jm_toString_0(), this, this%f_commonStrings%f_PROCESS)
                        jtemp38 => StringMaker_jnew_0()
                        jtemp37 => jtemp38%jm_append_1(this%f_STOPPING)
                        jtemp36 => jtemp37%jm_append_1(j_endingCurrentSongSound%jm_getResource_0())
                        jtemp35 => jtemp36%jm_append_1(this%f_SONG)
                        jtemp34 => jtemp35%jm_appendlong_1(j_duration)
                        call PreLogUtil_jm_put_3(jtemp34%jm_toString_0(), this, this%f_commonStrings%f_PROCESS)
                        jtemp39 => j_endingCurrentSongSound%jm_getPlayerP_0()
                        call jtemp39%jm_stop_0()
                        call this%jm_waitForStateChange_2(j_endingCurrentSongSound, j_startingCurrentSongSound)
                    else
                        jtemp17 => j_endingCurrentSongSound%jm_getPlayerP_0()
                        if ((jtemp17%jm_getState_0() == Player_jstatic_STARTED())) then
                            jtemp29 => StringMaker_jnew_0()
                            jtemp28 => jtemp29%jm_append_1(this%f_STOPPING)
                            jtemp27 => jtemp28%jm_append_1(j_endingCurrentSongSound%jm_getResource_0())
                            jtemp26 => jtemp27%jm_append_1(this%f_SONG)
                            jtemp25 => jtemp26%jm_appendlong_1(j_duration)
                            call PreLogUtil_jm_put_3(jtemp25%jm_toString_0(), this, this%f_commonStrings%f_PROCESS)
                            jtemp30 => j_endingCurrentSongSound%jm_getPlayerP_0()
                            call jtemp30%jm_stop_0()
                            call this%jm_waitForStateChange_2(j_endingCurrentSongSound, j_startingCurrentSongSound)
                        else
                            jtemp21 => StringMaker_jnew_0()
                            jtemp20 => jtemp21%jm_append_1(this%f_ALREADY_ENDED)
                            jtemp19 => jtemp20%jm_append_1(this%f_PLAY)
                            jtemp18 => jtemp19%jm_append_1(j_startingCurrentSongSound%jm_getResource_0())
                            call PreLogUtil_jm_put_3(jtemp18%jm_toString_0(), this, this%f_commonStrings%f_PROCESS)
                            if (AvianUtil_jm_isAvian_0()) then
                                jtemp22 => j_endingCurrentSongSound%jm_getPlayerP_0()
                                call jtemp22%jm_stop_0()
                                jtemp23 => j_startingCurrentSongSound%jm_getPlayerP_0()
                                call jtemp23%jm_stop_0()
                            end if
                            jtemp24 => j_startingCurrentSongSound%jm_getPlayerP_0()
                            call jtemp24%jm_start_0()
                        end if
                    end if
                else
                    jtemp14 => StringMaker_jnew_0()
                    jtemp13 => jtemp14%jm_append_1(this%f_PLAY)
                    jtemp12 => jtemp13%jm_append_1(this%f_currentSongSound%jm_getResource_0())
                    jtemp11 => jtemp12%jm_append_1(this%f_SONG)
                    jtemp10 => jtemp11%jm_appendlong_1(j_duration)
                    call PreLogUtil_jm_put_3(jtemp10%jm_toString_0(), this, this%f_commonStrings%f_PROCESS)
                    jtemp15 => this%f_currentSongSound%jm_getPlayerP_0()
                    call jtemp15%jm_start_0()
                end if
            end if
  end subroutine

  recursive subroutine MusicManager_jm_waitForStateChange_2(this, j_endingCurrentSongSound, j_startingCurrentSongSound)
    class(MusicManager), target :: this
    class(Sound), target, optional :: j_endingCurrentSongSound
    class(Sound), target, optional :: j_startingCurrentSongSound
    class(Player), pointer :: jtemp41
    class(StringMaker), pointer :: jtemp42
    class(StringMaker), pointer :: jtemp43
    class(StringMaker), pointer :: jtemp44
    class(StringMaker), pointer :: jtemp45
    class(StringMaker), pointer :: jtemp46
    class(Player), pointer :: jtemp47
    class(Player), pointer :: jtemp48
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        do
            jtemp41 => j_endingCurrentSongSound%jm_getPlayerP_0()
            if (.not. ((jtemp41%jm_getState_0() == Player_jstatic_STARTED()))) exit
            call PreLogUtil_jm_put_3(this%f_WAITING_FOR_MEDIA_TO_END, this, this%f_commonStrings%f_PROCESS)
            call Thread_jm_sleep_1(100)
        end do
        jtemp47 => j_endingCurrentSongSound%jm_getPlayerP_0()
        jtemp46 => StringMaker_jnew_0()
        jtemp45 => jtemp46%jm_append_1(this%f_playerStateUtil%jm_convert_1(jtemp47%jm_getState_0()))
        jtemp44 => jtemp45%jm_append_1(this%f_commonSeps%f_SPACE)
        jtemp43 => jtemp44%jm_append_1(this%f_PLAY)
        jtemp42 => jtemp43%jm_append_1(j_startingCurrentSongSound%jm_getResource_0())
        call PreLogUtil_jm_put_3(jtemp42%jm_toString_0(), this, this%f_commonStrings%f_PROCESS)
        jtemp48 => j_startingCurrentSongSound%jm_getPlayerP_0()
        call jtemp48%jm_start_0()
  end subroutine

  recursive subroutine MusicManager_jm_stop_0(this)
    class(MusicManager), target :: this
    class(Sound), pointer :: j_currentSongSound
    character(len=:), allocatable :: j_resource
    class(StringMaker), pointer :: jtemp49
    class(StringMaker), pointer :: jtemp50
    class(StringMaker), pointer :: jtemp51
    class(Player), pointer :: jtemp52
    class(StringMaker), pointer :: jtemp53
    class(StringMaker), pointer :: jtemp54
    class(StringMaker), pointer :: jtemp55
    class(StringUtil), pointer :: jtemp56
    class(StringUtil), pointer :: jtemp57
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_currentSongSound => this%f_currentSongSound
            if ((.not. JR_same(j_currentSongSound, NoSound_jm_getInstance_0()))) then
                this%f_stopped = .true.
                jtemp51 => StringMaker_jnew_0()
                jtemp50 => jtemp51%jm_append_1(this%f_ENDING)
                jtemp49 => jtemp50%jm_append_1(j_currentSongSound%jm_getResource_0())
                call PreLogUtil_jm_put_3(jtemp49%jm_toString_0(), this, this%f_commonStrings%f_PROCESS)
                jtemp52 => j_currentSongSound%jm_getPlayerP_0()
                call jtemp52%jm_stop_0()
            end if
            call this%f_timeDelayHelper%jm_setStartTime_1(int(0, 8))
            jtemp56 => StringUtil_jm_getInstance_0()
            jtemp55 => StringMaker_jnew_0()
            jtemp54 => jtemp55%jm_append_1(this%f_commonStrings%f_END)
            jtemp53 => jtemp54%jm_append_1(jtemp56%jm_toString_1(j_currentSongSound))
            call PreLogUtil_jm_put_3(jtemp53%jm_toString_0(), this, this%f_commonStrings%f_END)
  end subroutine
end module MusicManager_m

