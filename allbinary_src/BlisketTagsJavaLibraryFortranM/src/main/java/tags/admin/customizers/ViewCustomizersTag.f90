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
! package tags.admin.customizers
module ViewCustomizersTag_m
  use JR_m
  use AbResponseHandler_m
  use StoreValidationTransformTag_m
  implicit none

  type, extends(StoreValidationTransformTag) :: ViewCustomizersTag
  contains
    procedure :: jm_doStartTag_0 => ViewCustomizersTag_jm_doStartTag_0
  end type


contains

  function ViewCustomizersTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ViewCustomizersTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ViewCustomizersTag)
      jresult => object
    end select
  end function

  recursive function ViewCustomizersTag_jnew_0() result(this)
    class(ViewCustomizersTag), pointer :: this
    allocate(this)
    this%jclass = 'ViewCustomizersTag'
        continue
  end function

  recursive function ViewCustomizersTag_jm_doStartTag_0(this) result(jresult)
    class(ViewCustomizersTag), target :: this
    integer(4) :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%jm_setName_1('Add Validation Customizers View')
            call this%jm_setObjectFile_1('views.admin.customizers.CustomizersValidationView')
            jresult = this%StoreValidationTransformTag%jm_doStartTag_0()
            return
  end function
end module ViewCustomizersTag_m

function ViewCustomizersTag_jnew_0_jext() result(this)
  use ViewCustomizersTag_m, only: JObject, ViewCustomizersTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ViewCustomizersTag_jnew_0()
end function

