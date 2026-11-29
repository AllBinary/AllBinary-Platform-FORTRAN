! Generated Code Do Not Modify
! package org.allbinary.android
module ViewSwapper_m
  use JR_m
  use Activity_m
  use View_m
  use ViewGroup_m
  implicit none

  type, extends(JObject) :: ViewSwapper
    integer(4) :: f_rootViewId = 0
    class(Activity), pointer :: f_activity => null()
    integer(4) :: f_currentMainViewId = 0
    type(JRef), allocatable :: f_mainViewArray(:)
    type(JRef), allocatable :: f_topViewArray(:)
  contains
    procedure :: jm_setMainViews_1 => ViewSwapper_jm_setMainViews_1
    procedure :: jm_setTopViewArray_1 => ViewSwapper_jm_setTopViewArray_1
    procedure :: jm_setMainView_1 => ViewSwapper_jm_setMainView_1
  end type

  type(JRef), allocatable, save :: ViewSwapper_jcell_NULL_VIEW_ARRAY(:)
  logical, save :: ViewSwapper_jset_NULL_VIEW_ARRAY = .false.

contains

  function ViewSwapper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ViewSwapper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ViewSwapper)
      jresult => object
    end select
  end function

  function ViewSwapper_jstatic_NULL_VIEW_ARRAY() result(jresult)
    type(JRef), allocatable :: jresult(:)
    if (.not. ViewSwapper_jset_NULL_VIEW_ARRAY) then
      ViewSwapper_jset_NULL_VIEW_ARRAY = .true.
      ViewSwapper_jcell_NULL_VIEW_ARRAY = JR_newRefArray(0)
    end if
    jresult = ViewSwapper_jcell_NULL_VIEW_ARRAY
  end function

  subroutine ViewSwapper_jsetstatic_NULL_VIEW_ARRAY(jvalue)
    type(JRef) :: jvalue(:)
    ViewSwapper_jset_NULL_VIEW_ARRAY = .true.
    ViewSwapper_jcell_NULL_VIEW_ARRAY = jvalue
  end subroutine

  recursive function ViewSwapper_jnew_2(j_activity, j_rootViewId) result(this)
    class(Activity), target, optional :: j_activity
    integer(4), value :: j_rootViewId
    class(ViewSwapper), pointer :: this
    allocate(this)
    this%jclass = 'ViewSwapper'
    
    
    this%f_currentMainViewId = (-1)
    this%f_mainViewArray = ViewSwapper_jstatic_NULL_VIEW_ARRAY()
    this%f_topViewArray = ViewSwapper_jstatic_NULL_VIEW_ARRAY()
        this%f_activity => j_activity
        this%f_rootViewId = j_rootViewId
  end function

  recursive subroutine ViewSwapper_jm_setMainViews_1(this, j_viewArray)
    class(ViewSwapper), target :: this
    type(JRef) :: j_viewArray(:)
        this%f_mainViewArray = j_viewArray
  end subroutine

  recursive subroutine ViewSwapper_jm_setTopViewArray_1(this, j_topViewArray)
    class(ViewSwapper), target :: this
    type(JRef) :: j_topViewArray(:)
        this%f_topViewArray = j_topViewArray
  end subroutine

  recursive subroutine ViewSwapper_jm_setMainView_1(this, j_id)
    class(ViewSwapper), target :: this
    integer(4), value :: j_id
    class(ViewGroup), pointer :: j_viewGroup
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_viewGroup => ViewGroup_jcast(this%f_activity%jm_findViewById_1(this%f_rootViewId))
        if ((j_id /= this%f_currentMainViewId)) then
            j_index = 0
            do while ((j_index < size(this%f_topViewArray, 1)))
                call j_viewGroup%jm_removeView_1(View_jcast(this%f_topViewArray((j_index) + 1)%v))
                j_index = j_index + 1
            end do
            j_index = 0
            do while ((j_index < size(this%f_mainViewArray, 1)))
                associate (jstaticref1 => View_jcast(this%f_mainViewArray((j_index) + 1)%v))
                if ((j_id /= jstaticref1%jm_getId_0())) then
                    call j_viewGroup%jm_removeView_1(View_jcast(this%f_mainViewArray((j_index) + 1)%v))
                end if
                end associate
                j_index = j_index + 1
            end do
            j_index = 0
            do while ((j_index < size(this%f_mainViewArray, 1)))
                associate (jstaticref2 => View_jcast(this%f_mainViewArray((j_index) + 1)%v))
                if ((j_id == jstaticref2%jm_getId_0())) then
                    call j_viewGroup%jm_addView_1(View_jcast(this%f_mainViewArray((j_index) + 1)%v))
                    this%f_currentMainViewId = j_id
                end if
                end associate
                j_index = j_index + 1
            end do
            j_index = 0
            do while ((j_index < size(this%f_topViewArray, 1)))
                call j_viewGroup%jm_addView_1(View_jcast(this%f_topViewArray((j_index) + 1)%v))
                j_index = j_index + 1
            end do
        end if
  end subroutine
end module ViewSwapper_m

