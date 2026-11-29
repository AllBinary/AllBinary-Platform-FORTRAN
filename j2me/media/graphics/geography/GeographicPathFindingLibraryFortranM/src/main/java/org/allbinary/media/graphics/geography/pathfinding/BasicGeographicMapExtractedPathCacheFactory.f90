! Generated Code Do Not Modify
! package org.allbinary.media.graphics.geography.pathfinding
module BasicGeographicMapExtractedPathCacheFactory_m
  use JR_m
  use BaseBasicArrayListCache_m
  use BasicArrayList_m
  use BasicArrayListS_m
  implicit none

  type, extends(BaseBasicArrayListCache) :: BasicGeographicMapExtractedPathCacheFactory
    integer(4) :: f_maxConcurrentPaths = 0
    integer(4) :: f_maxPaths = 0
  contains
    procedure :: jm_init_2 => BasicGeographicMapExtractedPathCacheFactory_jm_init_2
    procedure :: jm_getPath_0 => BasicGeographicMapExtractedPathCacheFactory_jm_getPath_0
    procedure :: jm_release_1 => BasicGeographicMapExtractedPathCacheFactory_jm_release_1
  end type

  class(BasicGeographicMapExtractedPathCacheFactory), pointer, save :: BasicGeographicMapExtractedPathCacheFactory_jcell_instance => null()
  logical, save :: BasicGeographicMapExtractedPathCacheFactory_jset_instance = .false.

contains

  function BasicGeographicMapExtractedPathCacheFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicGeographicMapExtractedPathCacheFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicGeographicMapExtractedPathCacheFactory)
      jresult => object
    end select
  end function

  function BasicGeographicMapExtractedPathCacheFactory_jstatic_instance() result(jresult)
    class(BasicGeographicMapExtractedPathCacheFactory), pointer :: jresult
    if (.not. BasicGeographicMapExtractedPathCacheFactory_jset_instance) then
      BasicGeographicMapExtractedPathCacheFactory_jset_instance = .true.
      BasicGeographicMapExtractedPathCacheFactory_jcell_instance => BasicGeographicMapExtractedPathCacheFactory_jnew_0()
    end if
    jresult => BasicGeographicMapExtractedPathCacheFactory_jcell_instance
  end function

  subroutine BasicGeographicMapExtractedPathCacheFactory_jsetstatic_instance(jvalue)
    class(BasicGeographicMapExtractedPathCacheFactory), target, optional :: jvalue
    BasicGeographicMapExtractedPathCacheFactory_jset_instance = .true.
    if (present(jvalue)) then
      BasicGeographicMapExtractedPathCacheFactory_jcell_instance => jvalue
    else
      BasicGeographicMapExtractedPathCacheFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function BasicGeographicMapExtractedPathCacheFactory_jnew_0() result(this)
    class(BasicGeographicMapExtractedPathCacheFactory), pointer :: this
    allocate(this)
    this%jclass = 'BasicGeographicMapExtractedPathCacheFactory'
    
    
        continue
  end function

  recursive function BasicGeographicMapExtractedPathCacheFactory_jm_getInstance_0() result(jresult)
    class(BasicGeographicMapExtractedPathCacheFactory), pointer :: jresult
        jresult => BasicGeographicMapExtractedPathCacheFactory_jstatic_instance()
        return
  end function

  recursive subroutine BasicGeographicMapExtractedPathCacheFactory_jm_init_2(this, j_maxConcurrentPaths, j_maxPaths)
    class(BasicGeographicMapExtractedPathCacheFactory), target :: this
    integer(4), value :: j_maxConcurrentPaths
    integer(4), value :: j_maxPaths
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((j_maxConcurrentPaths /= this%f_maxConcurrentPaths)) then
            j_index = j_maxConcurrentPaths
            do while ((j_index >= this%f_maxConcurrentPaths))
                jdiscardBoolean = this%f_list%jm_add_1(BasicArrayListS_jnew_1(j_maxPaths))
                j_index = j_index - 1
            end do
            this%f_maxConcurrentPaths = j_maxConcurrentPaths
        end if
        this%f_maxPaths = j_maxPaths
  end subroutine

  recursive function BasicGeographicMapExtractedPathCacheFactory_jm_getPath_0(this) result(jresult)
    class(BasicGeographicMapExtractedPathCacheFactory), target :: this
    class(BasicArrayList), pointer :: jresult
        if ((this%f_list%jm_size_0() > 0)) then
            jresult => BasicArrayList_jcast(this%f_list%jm_removeAt_1(0))
            return
        else
            jresult => BasicArrayListS_jnew_1(this%f_maxPaths)
            return
        end if
  end function

  recursive subroutine BasicGeographicMapExtractedPathCacheFactory_jm_release_1(this, j_list)
    class(BasicGeographicMapExtractedPathCacheFactory), target :: this
    class(BasicArrayList), target, optional :: j_list
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_list%jm_clear_0()
        jdiscardBoolean = this%f_list%jm_add_1(j_list)
  end subroutine
end module BasicGeographicMapExtractedPathCacheFactory_m

function BasicGeographicMapExtractedPathCacheFactory_jnew_0_jext() result(this)
  use BasicGeographicMapExtractedPathCacheFactory_m, only: JObject, BasicGeographicMapExtractedPathCacheFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => BasicGeographicMapExtractedPathCacheFactory_jnew_0()
end function

