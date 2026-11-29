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
! package org.allbinary.game.media.graphics.geography.map.racetrack
module DynamicRaceTracksPathPrinter_m
  use JR_m
  use BasicArrayList_m
  use CommonStrings_m
  use LogUtil_m
  use SmallIntegerSingletonFactory_m
  use BasicGeographicMap_m
  use RaceTrackGeographicMapInterfaceFactoryInterface_m
  use RaceTrackRoadsGeographicMapCellHistoryFactory_m
  use RaceTracksPathPrinter_m
  use PathFindingInfo_m
  use PathGenerator_m
  use System_m
  implicit none

  type, extends(RaceTracksPathPrinter) :: DynamicRaceTracksPathPrinter
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_printAllPaths_3 => DynamicRaceTracksPathPrinter_jm_printAllPaths_3
  end type


contains

  function DynamicRaceTracksPathPrinter_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DynamicRaceTracksPathPrinter), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DynamicRaceTracksPathPrinter)
      jresult => object
    end select
  end function

  function DynamicRaceTracksPathPrinter_jnew_0() result(this)
    class(DynamicRaceTracksPathPrinter), pointer :: this
    allocate(this)
    this%jclass = 'DynamicRaceTracksPathPrinter'
    this%f_logUtil => LogUtil_jm_getInstance_0()
  end function

  recursive subroutine DynamicRaceTracksPathPrinter_jm_printAllPaths_3(this, j_raceTrackGeographicMapInterfaceFactoryInterface, j_pathFindingInfo, j_size)
    class(DynamicRaceTracksPathPrinter), target :: this
    class(RaceTrackGeographicMapInterfaceFactoryInterface), target, optional :: j_raceTrackGeographicMapInterfaceFactoryInterface
    class(PathFindingInfo), target, optional :: j_pathFindingInfo
    integer(4), value :: j_size
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(BasicArrayList), pointer :: j_list
    integer(4) :: j_index
    class(CommonStrings), pointer :: j_commonStrings
    class(SmallIntegerSingletonFactory), pointer :: jtemp1
    class(PathGenerator), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_index = 0
            do while ((j_index < j_size))
                jtemp1 => SmallIntegerSingletonFactory_jm_getInstance_0()
                j_geographicMapInterface => j_raceTrackGeographicMapInterfaceFactoryInterface%jm_getTrackInstance_1(jtemp1%jm_getAt_1(j_index))
                jtemp2 => PathGenerator_jm_getInstance_0()
                j_list => jtemp2%jm_createList_4(j_geographicMapInterface, RaceTrackRoadsGeographicMapCellHistoryFactory_jm_getInstance_0(), j_pathFindingInfo, 10)
                call JR_println(('Track ' // JR_intString(j_index)))
                call this%jm_printPaths_1(j_list)
                j_index = j_index + 1
            end do
  end subroutine
end module DynamicRaceTracksPathPrinter_m

function DynamicRaceTracksPathPrinter_jnew_0_jext() result(this)
  use DynamicRaceTracksPathPrinter_m, only: JObject, DynamicRaceTracksPathPrinter_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => DynamicRaceTracksPathPrinter_jnew_0()
end function

