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
module MapSelectionGameInputProcessor_m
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
  use AllBinaryLayerManager_m
  use LogUtil_m
  use CommonStrings_m
  use SecondaryPlayerQueueFactory_m
  use SelectSound_m
  use MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface_m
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

  type, extends(Processor) :: MapSelectionGameInputProcessor
    class(LogUtil), pointer :: f_logUtil => null()
    class(AllBinaryGameCanvas), pointer :: f_gameCanvas => null()
    class(MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface), pointer :: f_raceTrackGeographicMapInterfaceFactoryInterface => null()
    class(PreGameSelectorPaintable), pointer :: f_preGameSelectorPaintable => null()
    class(TimeDelayHelper), pointer :: f_inputTimeHelper => null()
    class(PlayerGameInput), pointer :: f_playerGameInput => null()
    integer(4) :: f_lockedIndex = 0
    class(ABRunnable), pointer :: f_abRunnable => null()
  contains
    procedure :: jm_process_0 => MapSelectionGameInputProcessor_jm_process_0
    procedure :: jm_onInput_1 => MapSelectionGameInputProcessor_jm_onInput_1
    procedure :: jm_processInput_1 => MapSelectionGameInputProcessor_jm_processInput_1
    procedure :: jm_initInputProcessors_0 => MapSelectionGameInputProcessor_jm_initInputProcessors_0
    procedure :: jm_getName_0 => MapSelectionGameInputProcessor_jm_getName_0
    procedure :: jm_getPlayerGameInput_0 => MapSelectionGameInputProcessor_jm_getPlayerGameInput_0
  end type

  ! MapSelectionGameInputProcessor used as a GameInputProcessorInterface
  type, extends(GameInputProcessorInterface) :: MapSelectionGameInputProcessor_jas_GameInputProcessorInterface
    class(MapSelectionGameInputProcessor), pointer :: jtarget => null()
  contains
    procedure :: jm_onInput_1 => MapSelectionGameInputProcessor_jas_GameInputProcessorI_3dbe9539
  end type

  ! MapSelectionGameInputProcessor used as a PlayerGameInputCompositeInterface
  type, extends(PlayerGameInputCompositeInterface) :: MapSelectionGameInputProcessor_jas_PlayerGameInputComp_9e6c6631
    class(MapSelectionGameInputProcessor), pointer :: jtarget => null()
  contains
    procedure :: jm_getPlayerGameInput_0 => MapSelectionGameInputProcessor_jas_PlayerGameInputComp_c2f6cbc0
  end type


contains

  function MapSelectionGameInputProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MapSelectionGameInputProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MapSelectionGameInputProcessor)
      jresult => object
    class is (MapSelectionGameInputProcessor_jas_GameInputProcessorInterface)
      jresult => object%jtarget
    class is (MapSelectionGameInputProcessor_jas_PlayerGameInputComp_9e6c6631)
      jresult => object%jtarget
    end select
  end function

  function MapSelectionGameInputProcessor_jas_GameInputProcessorI_86dedc0e(object) result(jresult)
    class(MapSelectionGameInputProcessor), target :: object
    class(MapSelectionGameInputProcessor_jas_GameInputProcessorInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'MapSelectionGameInputProcessor'
    jresult%jtarget => object
  end function

  recursive subroutine MapSelectionGameInputProcessor_jas_GameInputProcessorI_3dbe9539(this, j_list)
    class(MapSelectionGameInputProcessor_jas_GameInputProcessorInterface), target :: this
    class(BasicArrayList), target, optional :: j_list
    call this%jtarget%jm_onInput_1(j_list)
  end subroutine

  function MapSelectionGameInputProcessor_jas_PlayerGameInputComp_ec6d6244(object) result(jresult)
    class(MapSelectionGameInputProcessor), target :: object
    class(MapSelectionGameInputProcessor_jas_PlayerGameInputComp_9e6c6631), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'MapSelectionGameInputProcessor'
    jresult%jtarget => object
  end function

  recursive function MapSelectionGameInputProcessor_jas_PlayerGameInputComp_c2f6cbc0(this) result(jresult)
    class(MapSelectionGameInputProcessor_jas_PlayerGameInputComp_9e6c6631), target :: this
    class(PlayerGameInput), pointer :: jresult
    jresult => this%jtarget%jm_getPlayerGameInput_0()
  end function

  recursive function MapSelectionGameInputProcessor_jnew_4(j_gameCanvas, j_raceTrackGeographicMapInterfaceFactoryInterface, j_mapSelectorPaintable, j_lockedIndex) result(this)
    class(AllBinaryGameCanvas), target, optional :: j_gameCanvas
    class(MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface), target, optional :: j_raceTrackGeographicMapInterfaceFactoryInterface
    class(PreGameSelectorPaintable), target, optional :: j_mapSelectorPaintable
    integer(4), value :: j_lockedIndex
    class(MapSelectionGameInputProcessor), pointer :: this
    allocate(this)
    this%jclass = 'MapSelectionGameInputProcessor'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    this%f_inputTimeHelper => TimeDelayHelper_jnew_1(650)
    
    
    this%f_abRunnable => MapSelectionRunnable_jnew_1(this)
        this%f_gameCanvas => j_gameCanvas
        this%f_raceTrackGeographicMapInterfaceFactoryInterface => j_raceTrackGeographicMapInterfaceFactoryInterface
        this%f_preGameSelectorPaintable => j_mapSelectorPaintable
        this%f_playerGameInput => GameInputProcessorComposite_jnew_2('Map Selection', MapSelectionGameInputProcessor_jas_GameInputProcessorI_86dedc0e(this))
        this%f_lockedIndex = j_lockedIndex
  end function

  recursive subroutine MapSelectionGameInputProcessor_jm_process_0(this)
    class(MapSelectionGameInputProcessor), target :: this
    class(PlayerGameInput), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp6 => this%jm_getPlayerGameInput_0()
        call jtemp6%jm_update_0()
  end subroutine

  recursive subroutine MapSelectionGameInputProcessor_jm_onInput_1(this, j_list)
    class(MapSelectionGameInputProcessor), target :: this
    class(BasicArrayList), target, optional :: j_list
    integer(4) :: j_size
    class(JObject), pointer :: j_anyType
    integer(4) :: j_key
    integer(4) :: j_selectedIndex
    integer(4) :: j_index
    class(PreGameScrollSelectionForm), pointer :: jtemp7
    class(LockedUtil), pointer :: jtemp8
    class(LockedFeatureNotificationUtil), pointer :: jtemp9
    class(ThreadObjectUtil), pointer :: jtemp10
    class(PlayerQueue), pointer :: jtemp11
    class(PreGameScrollSelectionForm), pointer :: jtemp12
    logical :: jsc_N86127
    logical :: jsc_N86131
    logical :: jsc_N86135
    logical :: jsc_N86352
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
            jsc_N86135 = (j_key == Canvas_jstatic_LEFT())
            if (.not. jsc_N86135) then
                jsc_N86135 = (j_key == Canvas_jstatic_RIGHT())
            end if
            jsc_N86131 = jsc_N86135
            if (.not. jsc_N86131) then
                jsc_N86131 = (j_key == Canvas_jstatic_UP())
            end if
            jsc_N86127 = jsc_N86131
            if (.not. jsc_N86127) then
                jsc_N86127 = (j_key == Canvas_jstatic_DOWN())
            end if
            if (jsc_N86127) then
                if (this%f_inputTimeHelper%jm_isTimeTNT_0()) then
                    jtemp11 => SecondaryPlayerQueueFactory_jm_getInstance_0()
                    call jtemp11%jm_add_1(SelectSound_jm_getInstance_0())
                    jtemp12 => this%f_preGameSelectorPaintable%jm_getPreGameSelectionForm_0()
                    jdiscardInt = jtemp12%jm_processInputKey_1(j_key)
                    exit
                end if
            else if ((j_key == Canvas_jstatic_KEY_NUM0())) then
                jtemp7 => this%f_preGameSelectorPaintable%jm_getPreGameSelectionForm_0()
                j_selectedIndex = jtemp7%jm_getSelectedIndex_0()
                jsc_N86352 = (j_selectedIndex < this%f_lockedIndex)
                if (.not. jsc_N86352) then
                    jtemp8 => LockedUtil_jm_getInstance_0()
                    jsc_N86352 = (.not. jtemp8%jm_isLocked_0())
                end if
                if (jsc_N86352) then
                    if ((.not. this%f_abRunnable%jm_isRunning_0())) then
                        call this%f_abRunnable%jm_setRunning_1(.true.)
                        jtemp10 => ThreadObjectUtil_jm_getInstance_0()
                        call jtemp10%jm_processThread_1(this%f_abRunnable)
                    end if
                    exit
                else
                    jtemp9 => LockedFeatureNotificationUtil_jm_getInstance_0()
                    call jtemp9%jm_fire_0()
                end if
            end if
            call j_list%jm_clear_0()
            j_index = j_index + 1
        end do
  end subroutine

  recursive subroutine MapSelectionGameInputProcessor_jm_processInput_1(this, j_layerManager)
    class(MapSelectionGameInputProcessor), target :: this
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    continue
  end subroutine

  recursive subroutine MapSelectionGameInputProcessor_jm_initInputProcessors_0(this)
    class(MapSelectionGameInputProcessor), target :: this
    continue
  end subroutine

  recursive function MapSelectionGameInputProcessor_jm_getName_0(this) result(jresult)
    class(MapSelectionGameInputProcessor), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%jm_toString_0()
        return
  end function

  recursive function MapSelectionGameInputProcessor_jm_getPlayerGameInput_0(this) result(jresult)
    class(MapSelectionGameInputProcessor), target :: this
    class(PlayerGameInput), pointer :: jresult
        jresult => this%f_playerGameInput
        return
  end function
end module MapSelectionGameInputProcessor_m

