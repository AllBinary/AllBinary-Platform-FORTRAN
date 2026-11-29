! Generated Code Do Not Modify
! package org.allbinary.media.graphics.geography.pathfinding
module BasicGeographicMapExtractedPathsCacheFactory_m
  use JR_m
  use BasicArrayList_m
  use BaseBasicArrayListCache_m
  use BasicArrayListS_m
  use BasicGeographicMapExtractedPathCacheFactory_m
  implicit none

  type, extends(BaseBasicArrayListCache) :: BasicGeographicMapExtractedPathsCacheFactory
    integer(4) :: f_maxConcurrentPaths = 0
    integer(4) :: f_maxPaths = 0
  contains
    procedure :: jm_init_2 => BasicGeographicMapExtractedPathsCacheFactory_jm_init_2
    procedure :: jm_getPaths_0 => BasicGeographicMapExtractedPathsCacheFactory_jm_getPaths_0
    procedure :: jm_release_1 => BasicGeographicMapExtractedPathsCacheFactory_jm_release_1
  end type

  class(BasicGeographicMapExtractedPathsCacheFactory), pointer, save :: BasicGeographicMapExtractedPathsCacheFactory_jcell_instance => null()
  logical, save :: BasicGeographicMapExtractedPathsCacheFactory_jset_instance = .false.

contains

  function BasicGeographicMapExtractedPathsCacheFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicGeographicMapExtractedPathsCacheFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicGeographicMapExtractedPathsCacheFactory)
      jresult => object
    end select
  end function

  function BasicGeographicMapExtractedPathsCacheFactory_jstatic_instance() result(jresult)
    class(BasicGeographicMapExtractedPathsCacheFactory), pointer :: jresult
    if (.not. BasicGeographicMapExtractedPathsCacheFactory_jset_instance) then
      BasicGeographicMapExtractedPathsCacheFactory_jset_instance = .true.
      BasicGeographicMapExtractedPathsCacheFactory_jcell_instance => BasicGeographicMapExtractedPathsCacheFactory_jnew_0()
    end if
    jresult => BasicGeographicMapExtractedPathsCacheFactory_jcell_instance
  end function

  subroutine BasicGeographicMapExtractedPathsCacheFactory_jsetstati_5ec77edc(jvalue)
    class(BasicGeographicMapExtractedPathsCacheFactory), target, optional :: jvalue
    BasicGeographicMapExtractedPathsCacheFactory_jset_instance = .true.
    if (present(jvalue)) then
      BasicGeographicMapExtractedPathsCacheFactory_jcell_instance => jvalue
    else
      BasicGeographicMapExtractedPathsCacheFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function BasicGeographicMapExtractedPathsCacheFactory_jnew_0() result(this)
    class(BasicGeographicMapExtractedPathsCacheFactory), pointer :: this
    allocate(this)
    this%jclass = 'BasicGeographicMapExtractedPathsCacheFactory'
    
    
        continue
  end function

  recursive function BasicGeographicMapExtractedPathsCacheFactory_jm_getInstance_0() result(jresult)
    class(BasicGeographicMapExtractedPathsCacheFactory), pointer :: jresult
        jresult => BasicGeographicMapExtractedPathsCacheFactory_jstatic_instance()
        return
  end function

  recursive subroutine BasicGeographicMapExtractedPathsCacheFactory_jm_init_2(this, j_maxConcurrentPaths, j_maxPaths)
    class(BasicGeographicMapExtractedPathsCacheFactory), target :: this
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

  recursive function BasicGeographicMapExtractedPathsCacheFactory_jm_getPaths_0(this) result(jresult)
    class(BasicGeographicMapExtractedPathsCacheFactory), target :: this
    class(BasicArrayList), pointer :: jresult
        if ((this%f_list%jm_size_0() > 0)) then
            jresult => BasicArrayList_jcast(this%f_list%jm_removeAt_1(0))
            return
        else
            jresult => BasicArrayListS_jnew_1(this%f_maxPaths)
            return
        end if
  end function

  recursive subroutine BasicGeographicMapExtractedPathsCacheFactory_jm_release_1(this, j_list)
    class(BasicGeographicMapExtractedPathsCacheFactory), target :: this
    class(BasicArrayList), target, optional :: j_list
    integer(4) :: j_index
    class(BasicGeographicMapExtractedPathCacheFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_index = (j_list%jm_size_0() - 1)
        do while ((j_index >= 0))
            jtemp1 => BasicGeographicMapExtractedPathCacheFactory_jm_getInstance_0()
            call jtemp1%jm_release_1(BasicArrayList_jcast(j_list%jm_get_1(j_index)))
            j_index = j_index - 1
        end do
        call j_list%jm_clear_0()
        jdiscardBoolean = this%f_list%jm_add_1(j_list)
  end subroutine
end module BasicGeographicMapExtractedPathsCacheFactory_m

function BasicGeographicMapExtractedPathsCacheFactory_jnew_0_jext() result(this)
  use BasicGeographicMapExtractedPathsCacheFactory_m, only: JObject, BasicGeographicMapExtractedPathsCacheFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => BasicGeographicMapExtractedPathsCacheFactory_jnew_0()
end function

