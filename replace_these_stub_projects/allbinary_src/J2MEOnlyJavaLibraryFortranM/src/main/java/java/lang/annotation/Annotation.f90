! Generated Code Do Not Modify
! package java.lang.annotation
module Annotation_m
  use JR_m
  implicit none

  type, extends(JObject) :: Annotation
  contains
    procedure :: jm_annotationType_0 => Annotation_jm_annotationType_0
  end type


contains

  function Annotation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Annotation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Annotation)
      jresult => object
    end select
  end function

  function Annotation_jnew_0() result(this)
    class(Annotation), pointer :: this
    allocate(this)
    this%jclass = 'Annotation'
  end function

  recursive function Annotation_jm_annotationType_0(this) result(jresult)
    class(Annotation), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: Annotation.annotationType'
  end function
end module Annotation_m

