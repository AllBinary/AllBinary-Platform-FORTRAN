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
module CachingGeographicMapCellPositionFactory_m
  use JR_m
  use CellPosition_m
  use ABHashtable_m
  use BasicGeographicMapCellPositionFactory_m
  use BasicGeographicMap_m
  use GeographicMapCellPositionFactory_m
  use GeographicMapCellPosition_m
  implicit none

  type, extends(BasicGeographicMapCellPositionFactory) :: CachingGeographicMapCellPositionFactory
  contains
    procedure :: jm_createInstance_4 => CachingGeographicMapCellPositionFactory_jm_createInstance_4
  end type


contains

  function CachingGeographicMapCellPositionFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CachingGeographicMapCellPositionFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CachingGeographicMapCellPositionFactory)
      jresult => object
    end select
  end function

  recursive function CachingGeographicMapCellPositionFactory_jnew_1(j_geographicMapInterface) result(this)
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(CachingGeographicMapCellPositionFactory), pointer :: this
    allocate(this)
    this%jclass = 'CachingGeographicMapCellPositionFactory'
        continue ! super()
  end function

  recursive function CachingGeographicMapCellPositionFactory_jm_createInstance_4(this, j_i_column, j_i_row, j_width, j_height) result(jresult)
    class(CachingGeographicMapCellPositionFactory), target :: this
    integer(4), value :: j_i_column
    integer(4), value :: j_i_row
    integer(4), value :: j_width
    integer(4), value :: j_height
    class(GeographicMapCellPosition), pointer :: jresult
    class(ABHashtable), pointer :: j_hashtable
    character(len=:), allocatable :: j_cellPositionKey
    class(JObject), pointer :: j_cellPositionCanBeNull
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_hashtable => GeographicMapCellPositionFactory_jm_getHashtable_0()
        j_cellPositionKey = CellPosition_jm_toStringColRow_2(j_i_column, j_i_row)
        j_cellPositionCanBeNull => j_hashtable%jm_get_1(JR_boxString(j_cellPositionKey))
        if ((.not. associated(j_cellPositionCanBeNull))) then
            j_cellPositionCanBeNull => this%f_geographicMapCellPositionFactoryInterface%jm_getInstance_7(this%f_geographicMapInterface, j_i_column, j_i_row, this%jm_getColumns_0(), this%jm_getRows_0(), j_width, j_height)
            this%f_geographicMapCellPositionArray((j_i_row) + 1)%v((j_i_column) + 1) => GeographicMapCellPosition_jcast(j_cellPositionCanBeNull)
            jdiscardRef => j_hashtable%jm_put_2(j_cellPositionKey, j_cellPositionCanBeNull)
        end if
        jresult => GeographicMapCellPosition_jcast(j_cellPositionCanBeNull)
        return
  end function
end module CachingGeographicMapCellPositionFactory_m

