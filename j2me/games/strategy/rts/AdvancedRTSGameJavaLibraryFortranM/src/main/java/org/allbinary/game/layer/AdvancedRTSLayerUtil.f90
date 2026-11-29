! 
! AllBinary Open License Version 1 
! Copyright (c) 2002 AllBinary 
!  
! By agreeing to this license you and any business entity you represent are 
! legally bound to the AllBinary Open License Version 1 legal agreement. 
!  
! You may obtain the AllBinary Open License Version 1 legal agreement from 
! AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
!  
! Created By: Travis Berthelot  
! Generated Code Do Not Modify
! package org.allbinary.game.layer
module AdvancedRTSLayerUtil_m
  use JR_m
  use WorkWaypoint_m
  use SmallIntegerSingletonFactory_m
  use BaseRaceTrackGeographicMap_m
  use ABHashtable_m
  use RTSLayerUtil_m
  implicit none

  type, extends(JObject) :: AdvancedRTSLayerUtil
  contains
    procedure :: jm_createFakeRTSLayerHashtable_1 => AdvancedRTSLayerUtil_jm_createFakeRTSLayerHashtable_1
  end type

  class(AdvancedRTSLayerUtil), pointer, save :: AdvancedRTSLayerUtil_jcell_instance => null()
  logical, save :: AdvancedRTSLayerUtil_jset_instance = .false.

contains

  function AdvancedRTSLayerUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvancedRTSLayerUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvancedRTSLayerUtil)
      jresult => object
    end select
  end function

  function AdvancedRTSLayerUtil_jstatic_instance() result(jresult)
    class(AdvancedRTSLayerUtil), pointer :: jresult
    if (.not. AdvancedRTSLayerUtil_jset_instance) then
      AdvancedRTSLayerUtil_jset_instance = .true.
      AdvancedRTSLayerUtil_jcell_instance => AdvancedRTSLayerUtil_jnew_0()
    end if
    jresult => AdvancedRTSLayerUtil_jcell_instance
  end function

  subroutine AdvancedRTSLayerUtil_jsetstatic_instance(jvalue)
    class(AdvancedRTSLayerUtil), target, optional :: jvalue
    AdvancedRTSLayerUtil_jset_instance = .true.
    if (present(jvalue)) then
      AdvancedRTSLayerUtil_jcell_instance => jvalue
    else
      AdvancedRTSLayerUtil_jcell_instance => null()
    end if
  end subroutine

  function AdvancedRTSLayerUtil_jnew_0() result(this)
    class(AdvancedRTSLayerUtil), pointer :: this
    allocate(this)
    this%jclass = 'AdvancedRTSLayerUtil'
  end function

  recursive function AdvancedRTSLayerUtil_jm_getInstance_0() result(jresult)
    class(AdvancedRTSLayerUtil), pointer :: jresult
        jresult => AdvancedRTSLayerUtil_jstatic_instance()
        return
  end function

  recursive function AdvancedRTSLayerUtil_jm_createFakeRTSLayerHashtable_1(this, j_baseRaceTrackGeographicMap) result(jresult)
    class(AdvancedRTSLayerUtil), target :: this
    class(BaseRaceTrackGeographicMap), target, optional :: j_baseRaceTrackGeographicMap
    class(ABHashtable), pointer :: jresult
    class(ABHashtable), pointer :: j_hashtable
    class(RTSLayerUtil), pointer :: jtemp1
    class(SmallIntegerSingletonFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => RTSLayerUtil_jm_getInstance_0()
        j_hashtable => jtemp1%jm_createFakeRTSLayerHashtable_1(j_baseRaceTrackGeographicMap)
        jtemp2 => SmallIntegerSingletonFactory_jm_getInstance_0()
        jdiscardRef => j_hashtable%jm_put_2(WorkWaypoint_jstatic_ID(), jtemp2%jm_getAt_1(50))
        jresult => j_hashtable
        return
  end function
end module AdvancedRTSLayerUtil_m

