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
! package org.allbinary.media.graphics.geography.pathfinding
module PathCacheFactory_m
  use JR_m
  use StdUtil_m
  use ABHashtable_m
  use BasicArrayList_m
  use BasicArrayListUtil_m
  use Integer_m
  implicit none

  type, extends(JObject) :: PathCacheFactory
    class(BasicArrayListUtil), pointer :: f_basicArrayListUtil => null()
    class(ABHashtable), pointer :: f_hashtable => null()
  contains
    procedure :: jm_getSize_0 => PathCacheFactory_jm_getSize_0
    procedure :: jm_add_2 => PathCacheFactory_jm_add_2
    procedure :: jm_remove_1 => PathCacheFactory_jm_remove_1
    procedure :: jm_removeAll_0 => PathCacheFactory_jm_removeAll_0
    procedure :: jm_getOrCreate_1 => PathCacheFactory_jm_getOrCreate_1
  end type

  class(PathCacheFactory), pointer, save :: PathCacheFactory_jcell_pathFactory => null()
  logical, save :: PathCacheFactory_jset_pathFactory = .false.

contains

  function PathCacheFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PathCacheFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PathCacheFactory)
      jresult => object
    end select
  end function

  function PathCacheFactory_jstatic_pathFactory() result(jresult)
    class(PathCacheFactory), pointer :: jresult
    if (.not. PathCacheFactory_jset_pathFactory) then
      PathCacheFactory_jset_pathFactory = .true.
      PathCacheFactory_jcell_pathFactory => PathCacheFactory_jnew_0()
    end if
    jresult => PathCacheFactory_jcell_pathFactory
  end function

  subroutine PathCacheFactory_jsetstatic_pathFactory(jvalue)
    class(PathCacheFactory), target, optional :: jvalue
    PathCacheFactory_jset_pathFactory = .true.
    if (present(jvalue)) then
      PathCacheFactory_jcell_pathFactory => jvalue
    else
      PathCacheFactory_jcell_pathFactory => null()
    end if
  end subroutine

  recursive function PathCacheFactory_jnew_0() result(this)
    class(PathCacheFactory), pointer :: this
    class(StdUtil), pointer :: jtemp1
    allocate(this)
    this%jclass = 'PathCacheFactory'
    this%f_basicArrayListUtil => BasicArrayListUtil_jm_getInstance_0()
    jtemp1 => StdUtil_jm_getInstance_0()
    this%f_hashtable => jtemp1%jm_createHashtable_0()
        continue
  end function

  recursive function PathCacheFactory_jm_getInstance_0() result(jresult)
    class(PathCacheFactory), pointer :: jresult
        jresult => PathCacheFactory_jstatic_pathFactory()
        return
  end function

  recursive function PathCacheFactory_jm_getSize_0(this) result(jresult)
    class(PathCacheFactory), target :: this
    integer(4) :: jresult
        jresult = this%f_hashtable%jm_size_0()
        return
  end function

  recursive subroutine PathCacheFactory_jm_add_2(this, j_pathId, j_list)
    class(PathCacheFactory), target :: this
    integer(4), value :: j_pathId
    class(BasicArrayList), target, optional :: j_list
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardRef => this%f_hashtable%jm_put_2(j_pathId, j_list)
  end subroutine

  recursive subroutine PathCacheFactory_jm_remove_1(this, j_pathId)
    class(PathCacheFactory), target :: this
    integer(4), value :: j_pathId
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardRef => this%f_hashtable%jm_remove_1(JR_boxInt(j_pathId))
  end subroutine

  recursive subroutine PathCacheFactory_jm_removeAll_0(this)
    class(PathCacheFactory), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_hashtable%jm_clear_0()
        if ((this%f_hashtable%jm_size_0() > 0)) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end subroutine

  recursive function PathCacheFactory_jm_getOrCreate_1(this, j_pathIdInteger) result(jresult)
    class(PathCacheFactory), target :: this
    integer(4), value :: j_pathIdInteger
    class(BasicArrayList), pointer :: jresult
    class(JObject), pointer :: j_listCanBeNull
        j_listCanBeNull => this%f_hashtable%jm_get_1(JR_boxInt(j_pathIdInteger))
        if ((.not. associated(j_listCanBeNull))) then
            j_listCanBeNull => this%f_basicArrayListUtil%jm_getImmutableInstance_0()
        end if
        jresult => BasicArrayList_jcast(j_listCanBeNull)
        return
  end function
end module PathCacheFactory_m

