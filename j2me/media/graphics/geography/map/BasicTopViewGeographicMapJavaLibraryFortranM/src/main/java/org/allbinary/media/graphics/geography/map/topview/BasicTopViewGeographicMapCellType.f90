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
! package org.allbinary.media.graphics.geography.map.topview
module BasicTopViewGeographicMapCellType_m
  use JR_m
  use LogUtil_m
  use StringMaker_m
  use GeographicMapCellType_m
  use GeographicMapCellTypeFactory_m
  use RaceTrackGeographicMapCellType_m
  use CommonSeps_m
  use BasicArrayList_m
  use BasicArrayListS_m
  use Integer_m
  implicit none

  type, extends(JObject) :: BasicTopViewGeographicMapCellType
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_name
    integer(4) :: f_cost = 0
    integer(4), allocatable :: f_types(:)
  contains
    procedure :: jm_isType_1 => BasicTopViewGeographicMapCellType_jm_isType_1
    procedure :: jm_hasType_1 => BasicTopViewGeographicMapCellType_jm_hasType_1
    procedure :: jm_getTypes_0 => BasicTopViewGeographicMapCellType_jm_getTypes_0
    procedure :: jm_toString_0 => BasicTopViewGeographicMapCellType_jm_toString_0
  end type


contains

  function BasicTopViewGeographicMapCellType_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicTopViewGeographicMapCellType), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicTopViewGeographicMapCellType)
      jresult => object
    end select
  end function

  recursive function BasicTopViewGeographicMapCellType_jnew_3(j_name, j_types, j_cost) result(this)
    character(len=*), intent(in) :: j_name
    class(BasicArrayList), target, optional :: j_types
    integer(4), value :: j_cost
    class(BasicTopViewGeographicMapCellType), pointer :: this
    integer(4) :: j_size
    integer(4), allocatable :: j_typeArray(:)
    integer(4) :: j_typeAsInteger
    integer(4) :: j_type
    integer(4) :: j_index
    class(GeographicMapCellTypeFactory), pointer :: jtemp1
    allocate(this)
    this%jclass = 'BasicTopViewGeographicMapCellType'
    this%f_name = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
        j_size = j_types%jm_size_0()
        j_typeArray = JR_newIntArray(j_size)
        continue
        continue
        j_index = 0
        do while ((j_index < j_size))
            j_typeAsInteger = JR_unboxInt(j_types%jm_get_1(j_index))
            j_type = int(j_typeAsInteger, 4)
            jtemp1 => GeographicMapCellTypeFactory_jm_getInstance_0()
            associate (jstaticref1 => jtemp1%jm_getGeographicMapCellTypeArray_0())
            if ((.not. associated(jstaticref1((j_type) + 1)))) then
                RaceTrackGeographicMapCellType_jnew_4(j_name, j_type, j_cost, 0)
            else
                continue
            end if
            end associate
            j_typeArray((j_index) + 1) = j_type
            j_index = j_index + 1
        end do
        this%f_name = j_name
        this%f_cost = j_cost
        this%f_types = j_typeArray
  end function

  recursive function BasicTopViewGeographicMapCellType_jm_createType_3(j_name, j_type, j_cost) result(jresult)
    character(len=*), intent(in) :: j_name
    integer(4), value :: j_type
    integer(4), value :: j_cost
    class(BasicTopViewGeographicMapCellType), pointer :: jresult
    class(BasicArrayList), pointer :: j_types
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_types => BasicArrayListS_jnew_1(1)
        jdiscardBoolean = j_types%jm_add_1(j_type)
        jresult => BasicTopViewGeographicMapCellType_jnew_3(j_name, j_types, j_cost)
        return
  end function

  recursive function BasicTopViewGeographicMapCellType_jm_isType_1(this, j_type) result(jresult)
    class(BasicTopViewGeographicMapCellType), target :: this
    class(GeographicMapCellType), target, optional :: j_type
    logical :: jresult
        jresult = this%jm_hasType_1(j_type%jm_getType_0())
        return
  end function

  recursive function BasicTopViewGeographicMapCellType_jm_hasType_1(this, j_type) result(jresult)
    class(BasicTopViewGeographicMapCellType), target :: this
    integer(4), value :: j_type
    logical :: jresult
    integer(4) :: j_size
    integer(4) :: j_index
        j_size = size(this%f_types, 1)
        j_index = 0
        do while ((j_index < j_size))
            if ((this%f_types((j_index) + 1) == j_type)) then
                jresult = .true.
                return
            end if
            j_index = j_index + 1
        end do
        jresult = .false.
        return
  end function

  recursive function BasicTopViewGeographicMapCellType_jm_getTypes_0(this) result(jresult)
    class(BasicTopViewGeographicMapCellType), target :: this
    integer(4), allocatable :: jresult(:)
        jresult = this%f_types
        return
  end function

  recursive function BasicTopViewGeographicMapCellType_jm_toString_0(this) result(jresult)
    class(BasicTopViewGeographicMapCellType), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringMaker
    integer(4) :: j_size
    integer(4) :: j_index
    class(StringMaker), pointer :: jtemp2
    class(CommonSeps), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringMaker => StringMaker_jnew_0()
        j_size = size(this%f_types, 1)
        j_index = 0
        do while ((j_index < j_size))
            jtemp3 => CommonSeps_jm_getInstance_0()
            jtemp2 => j_stringMaker%jm_appendint_1(this%f_types((j_index) + 1))
            jdiscardRef => jtemp2%jm_append_1(jtemp3%f_COMMA)
            j_index = j_index + 1
        end do
        jresult = j_stringMaker%jm_toString_0()
        return
  end function
end module BasicTopViewGeographicMapCellType_m

