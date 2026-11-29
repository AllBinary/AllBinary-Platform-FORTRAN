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
! package org.allbinary.media.graphics.geography.map.racetrack
module RaceTrackGeographicMapCellType_m
  use JR_m
  use GeographicMapCellType_m
  implicit none

  type, extends(GeographicMapCellType) :: RaceTrackGeographicMapCellType
    character(len=:), allocatable :: f_name
    integer(4) :: f_travelCost = 0
  contains
    procedure :: jm_getTravelCost_0 => RaceTrackGeographicMapCellType_jm_getTravelCost_0
  end type


contains

  function RaceTrackGeographicMapCellType_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RaceTrackGeographicMapCellType), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RaceTrackGeographicMapCellType)
      jresult => object
    end select
  end function

  recursive function RaceTrackGeographicMapCellType_jnew_4(j_name, j_type, j_travelCost, j_reset) result(this)
    character(len=*), intent(in) :: j_name
    integer(4), value :: j_type
    integer(4), value :: j_travelCost
    integer(4), value :: j_reset
    class(RaceTrackGeographicMapCellType), pointer :: this
    allocate(this)
    this%jclass = 'RaceTrackGeographicMapCellType'
    this%f_name = ''
    
    
        continue ! super()
        this%f_name = j_name
        this%f_travelCost = j_travelCost
  end function

  recursive function RaceTrackGeographicMapCellType_jm_getTravelCost_0(this) result(jresult)
    class(RaceTrackGeographicMapCellType), target :: this
    integer(4) :: jresult
        jresult = this%f_travelCost
        return
  end function
end module RaceTrackGeographicMapCellType_m

function RaceTrackGeographicMapCellType_jnew_4_jext(p1, p2, p3, p4) result(this)
  use RaceTrackGeographicMapCellType_m, only: JObject, RaceTrackGeographicMapCellType_jnew_4
  implicit none
      character(len=*), intent(in) :: p1
      integer(4), value :: p2
      integer(4), value :: p3
      integer(4), value :: p4
  class(JObject), pointer :: this
  this => RaceTrackGeographicMapCellType_jnew_4(p1, p2, p3, p4)
end function

