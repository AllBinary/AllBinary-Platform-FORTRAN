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
module AllBinaryMediaManager_m
  use JR_m
  use IOException_m
  use InputStream_m
  use MediaException_m
  use Player_m
  use TsUtil_m
  use Features_m
  use GameFeatureFactory_m
  use ProgressCanvasFactory_m
  use LogUtil_m
  use CommonLabels_m
  use CommonStrings_m
  use Sounds_m
  use SoundsFactoryInterface_m
  use Sound_m
  use AndroidMediaPlayerWrapper_m
  use PlayerComposite_m
  use MediaPlayerUtil_m
  use NoPlayer_m
  use ProgressCanvas_m
  implicit none

  type, extends(JObject) :: AllBinaryMediaManager
  end type

  character(len=:), allocatable, save :: AllBinaryMediaManager_jcell_THIS
  logical, save :: AllBinaryMediaManager_jset_THIS = .false.
  integer(4), save :: AllBinaryMediaManager_jcell_mostUsedTotal
  logical, save :: AllBinaryMediaManager_jset_mostUsedTotal = .false.

contains

  function AllBinaryMediaManager_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AllBinaryMediaManager), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AllBinaryMediaManager)
      jresult => object
    end select
  end function

  function AllBinaryMediaManager_jstatic_THIS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AllBinaryMediaManager_jset_THIS) then
      AllBinaryMediaManager_jset_THIS = .true.
      AllBinaryMediaManager_jcell_THIS = 'AllBinaryMediaManagerAndroid'
    end if
    jresult = AllBinaryMediaManager_jcell_THIS
  end function

  subroutine AllBinaryMediaManager_jsetstatic_THIS(jvalue)
    character(len=*), intent(in) :: jvalue
    AllBinaryMediaManager_jset_THIS = .true.
    AllBinaryMediaManager_jcell_THIS = jvalue
  end subroutine

  function AllBinaryMediaManager_jstatic_mostUsedTotal() result(jresult)
    integer(4) :: jresult
    if (.not. AllBinaryMediaManager_jset_mostUsedTotal) then
      AllBinaryMediaManager_jset_mostUsedTotal = .true.
      AllBinaryMediaManager_jcell_mostUsedTotal = 0
    end if
    jresult = AllBinaryMediaManager_jcell_mostUsedTotal
  end function

  subroutine AllBinaryMediaManager_jsetstatic_mostUsedTotal(jvalue)
    integer(4), value :: jvalue
    AllBinaryMediaManager_jset_mostUsedTotal = .true.
    AllBinaryMediaManager_jcell_mostUsedTotal = jvalue
  end subroutine

  recursive function AllBinaryMediaManager_jnew_0() result(this)
    class(AllBinaryMediaManager), pointer :: this
    allocate(this)
    this%jclass = 'AllBinaryMediaManager'
        continue
  end function

  recursive function AllBinaryMediaManager_jm_isMuted_0() result(jresult)
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive subroutine AllBinaryMediaManager_jm_setMuted_1(j_aMuted)
    logical, value :: j_aMuted
    continue
  end subroutine

  recursive function AllBinaryMediaManager_jm_update_0() result(jresult)
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive subroutine AllBinaryMediaManager_jm_init_1(j_soundsFactoryInterface)
    class(SoundsFactoryInterface), target, optional :: j_soundsFactoryInterface
    class(LogUtil), pointer :: j_logUtil
    class(CommonStrings), pointer :: j_commonString
    class(ProgressCanvas), pointer :: jtemp1
    class(TsUtil), pointer :: jtemp2
    class(Sounds), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_logUtil => LogUtil_jm_getInstance_0()
        j_commonString => CommonStrings_jm_getInstance_0()
        call j_logUtil%jm_putF_3(j_commonString%f_START, JR_boxString(AllBinaryMediaManager_jstatic_THIS()), j_commonString%f_INIT)
        call AllBinaryMediaManager_jm_shutdown_1(j_soundsFactoryInterface)
        jtemp1 => ProgressCanvasFactory_jm_getInstance_0()
        call jtemp1%jm_addNormalPortion_2(50, 'Media Manager')
        jtemp2 => TsUtil_jm_getInstance_0()
        call jtemp2%jm_gc_0()
        jtemp3 => Sounds_jnew_1(j_soundsFactoryInterface)
        call jtemp3%jm_init_0()
        call j_logUtil%jm_putF_3(j_commonString%f_END, JR_boxString(AllBinaryMediaManager_jstatic_THIS()), j_commonString%f_INIT)
  end subroutine

  recursive subroutine AllBinaryMediaManager_jm_shutdown_1(j_soundsFactoryInterface)
    class(SoundsFactoryInterface), target, optional :: j_soundsFactoryInterface
    class(LogUtil), pointer :: j_logUtil
    class(CommonStrings), pointer :: j_commonString
    type(JRef), allocatable :: j_soundInterfaceArray(:)
    class(Player), pointer :: j_player
    class(Player), pointer :: j_player2
    class(AndroidMediaPlayerWrapper), pointer :: j_androidMediaPlayerWrapper
    integer(4) :: j_i
    class(Sounds), pointer :: jtemp4
    character(len=:), allocatable :: jtemp5
    class(MediaPlayerUtil), pointer :: jtemp6
    class(Sounds), pointer :: jtemp7
    class(TsUtil), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_logUtil => LogUtil_jm_getInstance_0()
        j_commonString => CommonStrings_jm_getInstance_0()
        call j_logUtil%jm_putF_3(j_commonString%f_START, JR_boxString(AllBinaryMediaManager_jstatic_THIS()), 'shutdown')
        if (j_soundsFactoryInterface%jm_isInitialized_0()) then
            jtemp4 => Sounds_jnew_1(j_soundsFactoryInterface)
            call jtemp4%jm_stopAll_0()
            j_soundInterfaceArray = j_soundsFactoryInterface%jm_getSoundInterfaceArray_0()
            continue
            continue
            continue
            j_i = 0
            do while ((j_i < size(j_soundInterfaceArray, 1)))
                if (associated(Sound_jcast(j_soundInterfaceArray((j_i) + 1)%v))) then
                    associate (jstaticref1 => Sound_jcast(j_soundInterfaceArray((j_i) + 1)%v))
                    j_player => jstaticref1%jm_getPlayerP_0()
                    end associate
                    if (associated(j_player)) then
                        associate (jstatic_N76463 => PlayerComposite_jcast(j_player))
                        j_player2 => jstatic_N76463%jm_getPlayerP_0()
                        end associate
                        if ((JR_className(j_player2) == 'AndroidMediaPlayerWrapper')) then
                            j_androidMediaPlayerWrapper => AndroidMediaPlayerWrapper_jcast(j_player2)
                            jtemp6 => MediaPlayerUtil_jm_getInstance_0()
                            call jtemp6%jm_waitForMediaPlayer_1(j_androidMediaPlayerWrapper%jm_getMediaPlayer_0())
                        else
                            jtemp5 = JR_className(j_player)
                            error stop JR_toString(JR_newJObject('Exception'))
                        end if
                    end if
                end if
                j_i = j_i + 1
            end do
            jtemp7 => Sounds_jnew_1(j_soundsFactoryInterface)
            call jtemp7%jm_closeAll_0()
            jtemp8 => TsUtil_jm_getInstance_0()
            call jtemp8%jm_gc_0()
            call j_soundsFactoryInterface%jm_setInitialized_1(.false.)
            call AllBinaryMediaManager_jsetstatic_mostUsedTotal(0)
        end if
        call j_logUtil%jm_putF_3(j_commonString%f_START, JR_boxString(AllBinaryMediaManager_jstatic_THIS()), 'shutdown')
  end subroutine

  recursive function AllBinaryMediaManager_jm_createPlayer_1(j_resource) result(jresult)
    character(len=*), intent(in) :: j_resource
    class(Player), pointer :: jresult
    class(LogUtil), pointer :: j_logUtil
    class(Features), pointer :: jtemp9
    class(GameFeatureFactory), pointer :: jtemp10
    class(CommonLabels), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call AllBinaryMediaManager_jsetstatic_mostUsedTotal(AllBinaryMediaManager_jstatic_mostUsedTotal() + 1)
        j_logUtil => LogUtil_jm_getInstance_0()
        jtemp10 => GameFeatureFactory_jm_getInstance_0()
        jtemp9 => Features_jm_getInstance_0()
        if (jtemp9%jm_isFeature_1(jtemp10%f_SOUND)) then
            continue ! try
                jresult => AndroidMediaPlayerWrapper_jnew_1(j_resource)
                return
        else
            jresult => NoPlayer_jstatic_NO_PLAYER()
            return
        end if
  end function

  recursive function AllBinaryMediaManager_jm_createPlayerFromInputStream_2(j_stream, j_type) result(jresult)
    class(InputStream), target, optional :: j_stream
    character(len=*), intent(in) :: j_type
    class(Player), pointer :: jresult
        error stop JR_toString(MediaException_jnew_1('No Input Stream Player'))
  end function

  recursive subroutine AllBinaryMediaManager_jm_playTone_3(j_frequency, j_time, j_volume)
    integer(4), value :: j_frequency
    integer(4), value :: j_time
    integer(4), value :: j_volume
        error stop JR_toString(MediaException_jnew_1('No Tone Player'))
  end subroutine

  recursive function AllBinaryMediaManager_jm_isInitialized_0() result(jresult)
    logical :: jresult
        jresult = .true.
        return
  end function
end module AllBinaryMediaManager_m

