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
! package org.allbinary.media.graphics.geography.map
module GeographicMapCellHistoryProgress_m
  use JR_m
  use NullUtil_m
  use GeographicMapCellHistoryProgressBase_m
  use GeographicMapCellHistory_m
  implicit none

  type, extends(GeographicMapCellHistoryProgressBase) :: GeographicMapCellHistoryProgress
    integer(4), allocatable :: f_totalVisitedArray(:)
    type(JRef), allocatable :: f_geographicMapCellHistoryArray(:)
  contains
    procedure :: jm_init_0 => GeographicMapCellHistoryProgress_jm_init_0
    procedure :: jm_isAnyProgress_0 => GeographicMapCellHistoryProgress_jm_isAnyProgress_0
  end type


contains

  function GeographicMapCellHistoryProgress_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicMapCellHistoryProgress), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicMapCellHistoryProgress)
      jresult => object
    end select
  end function

  recursive function GeographicMapCellHistoryProgress_jnew_1(j_geographicMapCellHistoryArray) result(this)
    type(JRef) :: j_geographicMapCellHistoryArray(:)
    class(GeographicMapCellHistoryProgress), pointer :: this
    class(NullUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GeographicMapCellHistoryProgress'
    jtemp1 => NullUtil_jm_getInstance_0()
    this%f_totalVisitedArray = jtemp1%f_NULL_INT_ARRAY
    this%f_geographicMapCellHistoryArray = GeographicMapCellHistory_jstatic_NULL_GEOGRPAHIC_MAP_H_61832bc0()
        this%f_geographicMapCellHistoryArray = j_geographicMapCellHistoryArray
        call this%jm_init_0()
  end function

  recursive subroutine GeographicMapCellHistoryProgress_jm_init_0(this)
    class(GeographicMapCellHistoryProgress), target :: this
        this%f_totalVisitedArray = JR_newIntArray(size(this%f_geographicMapCellHistoryArray, 1))
  end subroutine

  recursive function GeographicMapCellHistoryProgress_jm_isAnyProgress_0(this) result(jresult)
    class(GeographicMapCellHistoryProgress), target :: this
    logical :: jresult
    logical :: j_isProgressing
    integer(4) :: j_size
    integer(4) :: j_currentTotalVisited
    integer(4) :: j_totalVisited
    integer(4) :: j_index
        j_isProgressing = .false.
        j_size = size(this%f_geographicMapCellHistoryArray, 1)
        continue
        continue
        j_index = 0
        do while ((j_index < j_size))
            associate (jstaticref1 => GeographicMapCellHistory_jcast(this%f_geographicMapCellHistoryArray((j_index) + 1)%v))
            j_totalVisited = jstaticref1%jm_getTotalVisited_0()
            end associate
            j_currentTotalVisited = this%f_totalVisitedArray((j_index) + 1)
            if ((j_currentTotalVisited < j_totalVisited)) then
                j_isProgressing = .true.
                this%f_totalVisitedArray((j_index) + 1) = j_totalVisited
            end if
            j_index = j_index + 1
        end do
        jresult = j_isProgressing
        return
  end function
end module GeographicMapCellHistoryProgress_m

