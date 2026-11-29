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
module PathFindingInfoFactory_m
  use JR_m
  use CommonStrings_m
  use PreLogUtil_m
  use BasicGeographicMap_m
  use BasePathFindingInfoFactory_m
  use RaceTrackRoadsGeographicMapCellHistoryFactory_m
  use PathFindingInfo_m
  use PathFindingNodeCostInfoFactoryBase_m
  use BasicArrayListS_m
  use GeographicMapCellHistory_m
  implicit none

  type, extends(BasePathFindingInfoFactory) :: PathFindingInfoFactory
  contains
    procedure :: jm_getInstancePathFindingInfo_2 => PathFindingInfoFactory_jm_getInstancePathFindingInfo_2
  end type

  class(PathFindingInfoFactory), pointer, save :: PathFindingInfoFactory_jcell_instance => null()
  logical, save :: PathFindingInfoFactory_jset_instance = .false.

contains

  function PathFindingInfoFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PathFindingInfoFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PathFindingInfoFactory)
      jresult => object
    end select
  end function

  function PathFindingInfoFactory_jstatic_instance() result(jresult)
    class(PathFindingInfoFactory), pointer :: jresult
    if (.not. PathFindingInfoFactory_jset_instance) then
      PathFindingInfoFactory_jset_instance = .true.
      PathFindingInfoFactory_jcell_instance => PathFindingInfoFactory_jnew_0()
    end if
    jresult => PathFindingInfoFactory_jcell_instance
  end function

  subroutine PathFindingInfoFactory_jsetstatic_instance(jvalue)
    class(PathFindingInfoFactory), target, optional :: jvalue
    PathFindingInfoFactory_jset_instance = .true.
    if (present(jvalue)) then
      PathFindingInfoFactory_jcell_instance => jvalue
    else
      PathFindingInfoFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function PathFindingInfoFactory_jnew_0() result(this)
    class(PathFindingInfoFactory), pointer :: this
    allocate(this)
    this%jclass = 'PathFindingInfoFactory'
        continue
  end function

  recursive function PathFindingInfoFactory_jm_getInstance_0() result(jresult)
    class(PathFindingInfoFactory), pointer :: jresult
        jresult => PathFindingInfoFactory_jstatic_instance()
        return
  end function

  recursive function PathFindingInfoFactory_jm_getInstancePathFindingInfo_2(this, j_geographicMapInterface, j_graphArray) result(jresult)
    class(PathFindingInfoFactory), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    integer(4) :: j_graphArray(:,:)
    class(PathFindingInfo), pointer :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    class(PathFindingInfo), pointer :: j_pathFindingInfo
    class(GeographicMapCellHistory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonStrings => CommonStrings_jm_getInstance_0()
        call PreLogUtil_jm_put_3(j_commonStrings%f_START, this, j_commonStrings%f_GET_INSTANCE)
        j_pathFindingInfo => PathFindingInfo_jnew_3(PathFindingNodeCostInfoFactoryBase_jnew_0(), BasicArrayListS_jnew_1(1), BasicArrayListS_jnew_1(1))
        jtemp1 => RaceTrackRoadsGeographicMapCellHistoryFactory_jm_getInstance_0()
        call jtemp1%jm_init_0()
        call this%jm_init_3(j_geographicMapInterface, j_pathFindingInfo, j_graphArray)
        jresult => j_pathFindingInfo
        return
  end function
end module PathFindingInfoFactory_m

function PathFindingInfoFactory_jnew_0_jext() result(this)
  use PathFindingInfoFactory_m, only: JObject, PathFindingInfoFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => PathFindingInfoFactory_jnew_0()
end function

