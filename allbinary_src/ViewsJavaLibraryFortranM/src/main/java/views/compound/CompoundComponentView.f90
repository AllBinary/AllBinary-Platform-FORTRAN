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
! package views.compound
module CompoundComponentView_m
  use JR_m
  use XmlDocumentHelper_m
  use LogUtil_m
  use TransformInfoInterface_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use CompoundTransform_m
  implicit none

  type, extends(HttpStoreComponentView) :: CompoundComponentView
  contains
    procedure :: jm_view_0 => CompoundComponentView_jm_view_0
  end type


contains

  function CompoundComponentView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CompoundComponentView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CompoundComponentView)
      jresult => object
    end select
  end function

  recursive function CompoundComponentView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(CompoundComponentView), pointer :: this
    allocate(this)
    this%jclass = 'CompoundComponentView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function CompoundComponentView_jm_view_0(this) result(jresult)
    class(CompoundComponentView), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_result
    class(CompoundTransform), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_success = XmlDocumentHelper_jm_toString_1(this%jm_getDoc_0())
            jtemp1 => CompoundTransform_jnew_1(this%jm_getTransformInfoInterface_0())
            j_result = jtemp1%jm_translate_1(j_success)
            jresult = j_result
            return
  end function
end module CompoundComponentView_m

