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
! package org.allbinary.game.input
module PreGameSelectionGameInputProcessor_m
  use JR_m
  use Canvas_m
  use BasicArrayList_m
  use LockedFeatureNotificationUtil_m
  use LockedUtil_m
  use Processor_m
  use AllBinaryGameCanvas_m
  use PreGameSelectorPaintable_m
  use GameKeyEventHandler_m
  use GameKeyEventUtil_m
  use GameState_m
  use AllBinaryLayerManager_m
  use LogUtil_m
  use CommonStrings_m
  use SecondaryPlayerQueueFactory_m
  use SelectSound_m
  use ABRunnable_m
  use ThreadObjectUtil_m
  use TimeDelayHelper_m
  use GameInputProcessorInterface_m
  use PlayerGameInputCompositeInterface_m
  use PlayerGameInput_m
  use GameInputProcessorComposite_m
  use PlayerQueue_m
  use PreGameScrollSelectionForm_m
  implicit none

  type, extends(Processor) :: PreGameSelectionGameInputProcessor
    class(LogUtil), pointer :: f_logUtil => null()
    class(AllBinaryGameCanvas), pointer :: f_gameCanvas => null()
    class(PreGameSelectorPaintable), pointer :: f_preGameSelectorPaintable => null()
    class(TimeDelayHelper), pointer :: f_inputTimeHelper => null()
    class(GameState), pointer :: f_nextGameState => null()
    class(PlayerGameInput), pointer :: f_playerGameInput => null()
    integer(4) :: f_lockedIndex = 0
    class(ABRunnable), pointer :: f_abRunnable => null()
  contains
    procedure :: jm_process_0 => PreGameSelectionGameInputProcessor_jm_process_0
    procedure :: jm_onInput_1 => PreGameSelectionGameInputProcessor_jm_onInput_1
    procedure :: jm_getPreGameSelectorPaintable_0 => PreGameSelectionGameInputProcessor_jm_getPreGameSelect_1d257f3d
    procedure :: jm_processInput_1 => PreGameSelectionGameInputProcessor_jm_processInput_1
    procedure :: jm_initInputProcessors_0 => PreGameSelectionGameInputProcessor_jm_initInputProcessors_0
    procedure :: jm_getName_0 => PreGameSelectionGameInputProcessor_jm_getName_0
    procedure :: jm_getPlayerGameInput_0 => PreGameSelectionGameInputProcessor_jm_getPlayerGameInput_0
  end type

  ! PreGameSelectionGameInputProcessor used as a GameInputProcessorInterface
  type, extends(GameInputProcessorInterface) :: PreGameSelectionGameInputProcessor_jas_GameInputProces_ace126ae
    class(PreGameSelectionGameInputProcessor), pointer :: jtarget => null()
  contains
    procedure :: jm_onInput_1 => PreGameSelectionGameInputProcessor_jas_GameInputProces_fc653812
  end type

  ! PreGameSelectionGameInputProcessor used as a PlayerGameInputCompositeInterface
  type, extends(PlayerGameInputCompositeInterface) :: PreGameSelectionGameInputProcessor_jas_PlayerGameInput_d2fe5578
    class(PreGameSelectionGameInputProcessor), pointer :: jtarget => null()
  contains
    procedure :: jm_getPlayerGameInput_0 => PreGameSelectionGameInputProcessor_jas_PlayerGameInput_55d11607
  end type


contains

  function PreGameSelectionGameInputProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PreGameSelectionGameInputProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PreGameSelectionGameInputProcessor)
      jresult => object
    class is (PreGameSelectionGameInputProcessor_jas_GameInputProces_ace126ae)
      jresult => object%jtarget
    class is (PreGameSelectionGameInputProcessor_jas_PlayerGameInput_d2fe5578)
      jresult => object%jtarget
    end select
  end function

  function PreGameSelectionGameInputProcessor_jas_GameInputProces_3e3e67e7(object) result(jresult)
    class(PreGameSelectionGameInputProcessor), target :: object
    class(PreGameSelectionGameInputProcessor_jas_GameInputProces_ace126ae), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'PreGameSelectionGameInputProcessor'
    jresult%jtarget => object
  end function

  recursive subroutine PreGameSelectionGameInputProcessor_jas_GameInputProces_fc653812(this, j_list)
    class(PreGameSelectionGameInputProcessor_jas_GameInputProces_ace126ae), target :: this
    class(BasicArrayList), target, optional :: j_list
    call this%jtarget%jm_onInput_1(j_list)
  end subroutine

  function PreGameSelectionGameInputProcessor_jas_PlayerGameInput_39e0e75d(object) result(jresult)
    class(PreGameSelectionGameInputProcessor), target :: object
    class(PreGameSelectionGameInputProcessor_jas_PlayerGameInput_d2fe5578), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'PreGameSelectionGameInputProcessor'
    jresult%jtarget => object
  end function

  recursive function PreGameSelectionGameInputProcessor_jas_PlayerGameInput_55d11607(this) result(jresult)
    class(PreGameSelectionGameInputProcessor_jas_PlayerGameInput_d2fe5578), target :: this
    class(PlayerGameInput), pointer :: jresult
    jresult => this%jtarget%jm_getPlayerGameInput_0()
  end function

  recursive function PreGameSelectionGameInputProcessor_jnew_4(j_gameCanvas, j_preGameSelectorPaintable, j_nextGameState, j_lockedIndex) result(this)
    class(AllBinaryGameCanvas), target, optional :: j_gameCanvas
    class(PreGameSelectorPaintable), target, optional :: j_preGameSelectorPaintable
    class(GameState), target, optional :: j_nextGameState
    integer(4), value :: j_lockedIndex
    class(PreGameSelectionGameInputProcessor), pointer :: this
    allocate(this)
    this%jclass = 'PreGameSelectionGameInputProcessor'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    this%f_inputTimeHelper => TimeDelayHelper_jnew_1(650)
    
    
    
    this%f_abRunnable => PreGameSelectionRunnable_jnew_1(this)
        this%f_gameCanvas => j_gameCanvas
        this%f_preGameSelectorPaintable => j_preGameSelectorPaintable
        this%f_nextGameState => j_nextGameState
        this%f_playerGameInput => GameInputProcessorComposite_jnew_2('Pre Game Selection', PreGameSelectionGameInputProcessor_jas_GameInputProces_3e3e67e7(this))
        this%f_lockedIndex = j_lockedIndex
  end function

  recursive subroutine PreGameSelectionGameInputProcessor_jm_process_0(this)
    class(PreGameSelectionGameInputProcessor), target :: this
    class(PlayerGameInput), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp3 => this%jm_getPlayerGameInput_0()
        call jtemp3%jm_update_0()
  end subroutine

  recursive subroutine PreGameSelectionGameInputProcessor_jm_onInput_1(this, j_list)
    class(PreGameSelectionGameInputProcessor), target :: this
    class(BasicArrayList), target, optional :: j_list
    integer(4) :: j_size
    class(JObject), pointer :: j_anyType
    integer(4) :: j_key
    integer(4) :: j_selectedIndex
    integer(4) :: j_index
    class(PreGameScrollSelectionForm), pointer :: jtemp4
    class(LockedUtil), pointer :: jtemp5
    class(LockedFeatureNotificationUtil), pointer :: jtemp6
    class(ThreadObjectUtil), pointer :: jtemp7
    class(PlayerQueue), pointer :: jtemp8
    class(PreGameScrollSelectionForm), pointer :: jtemp9
    class(PreGameSelectorPaintable), pointer :: jtemp10
    logical :: jsc_N85345
    logical :: jsc_N85349
    logical :: jsc_N85353
    logical :: jsc_N85570
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_size = j_list%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_anyType => j_list%jm_get_1(j_index)
            j_key = GameKeyEventUtil_jm_getKey_1(j_anyType)
            jsc_N85353 = (j_key == Canvas_jstatic_LEFT())
            if (.not. jsc_N85353) then
                jsc_N85353 = (j_key == Canvas_jstatic_RIGHT())
            end if
            jsc_N85349 = jsc_N85353
            if (.not. jsc_N85349) then
                jsc_N85349 = (j_key == Canvas_jstatic_UP())
            end if
            jsc_N85345 = jsc_N85349
            if (.not. jsc_N85345) then
                jsc_N85345 = (j_key == Canvas_jstatic_DOWN())
            end if
            if (jsc_N85345) then
                if (this%f_inputTimeHelper%jm_isTimeTNT_0()) then
                    jtemp8 => SecondaryPlayerQueueFactory_jm_getInstance_0()
                    call jtemp8%jm_add_1(SelectSound_jm_getInstance_0())
                    jtemp10 => this%jm_getPreGameSelectorPaintable_0()
                    jtemp9 => jtemp10%jm_getPreGameSelectionForm_0()
                    jdiscardInt = jtemp9%jm_processInputKey_1(j_key)
                    exit
                end if
            else if ((j_key == Canvas_jstatic_KEY_NUM0())) then
                jtemp4 => this%f_preGameSelectorPaintable%jm_getPreGameSelectionForm_0()
                j_selectedIndex = jtemp4%jm_getSelectedIndex_0()
                jsc_N85570 = (j_selectedIndex < this%f_lockedIndex)
                if (.not. jsc_N85570) then
                    jtemp5 => LockedUtil_jm_getInstance_0()
                    jsc_N85570 = (.not. jtemp5%jm_isLocked_0())
                end if
                if (jsc_N85570) then
                    if ((.not. this%f_abRunnable%jm_isRunning_0())) then
                        call this%f_abRunnable%jm_setRunning_1(.true.)
                        jtemp7 => ThreadObjectUtil_jm_getInstance_0()
                        call jtemp7%jm_processThread_1(this%f_abRunnable)
                    end if
                    exit
                else
                    jtemp6 => LockedFeatureNotificationUtil_jm_getInstance_0()
                    call jtemp6%jm_fire_0()
                end if
            end if
            j_index = j_index + 1
        end do
        call j_list%jm_clear_0()
  end subroutine

  recursive function PreGameSelectionGameInputProcessor_jm_getPreGameSelect_1d257f3d(this) result(jresult)
    class(PreGameSelectionGameInputProcessor), target :: this
    class(PreGameSelectorPaintable), pointer :: jresult
        jresult => this%f_preGameSelectorPaintable
        return
  end function

  recursive subroutine PreGameSelectionGameInputProcessor_jm_processInput_1(this, j_layerManager)
    class(PreGameSelectionGameInputProcessor), target :: this
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    continue
  end subroutine

  recursive subroutine PreGameSelectionGameInputProcessor_jm_initInputProcessors_0(this)
    class(PreGameSelectionGameInputProcessor), target :: this
    continue
  end subroutine

  recursive function PreGameSelectionGameInputProcessor_jm_getName_0(this) result(jresult)
    class(PreGameSelectionGameInputProcessor), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%jm_toString_0()
        return
  end function

  recursive function PreGameSelectionGameInputProcessor_jm_getPlayerGameInput_0(this) result(jresult)
    class(PreGameSelectionGameInputProcessor), target :: this
    class(PlayerGameInput), pointer :: jresult
        jresult => this%f_playerGameInput
        return
  end function
end module PreGameSelectionGameInputProcessor_m

