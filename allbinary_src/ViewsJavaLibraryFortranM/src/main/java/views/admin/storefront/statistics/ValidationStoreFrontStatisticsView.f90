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
! package views.admin.storefront.statistics
module ValidationStoreFrontStatisticsView_m
  use JR_m
  use StoreFrontInterface_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use StoreFrontStatisticsComponent_m
  implicit none

  type, extends(StoreFrontStatisticsComponent) :: ValidationStoreFrontStatisticsView
  contains
    procedure :: jm_isValid_0 => ValidationStoreFrontStatisticsView_jm_isValid_0
    procedure :: jm_validationInfo_0 => ValidationStoreFrontStatisticsView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => ValidationStoreFrontStatisticsView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => ValidationStoreFrontStatisticsView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => ValidationStoreFrontStatisticsView_jm_getTransformInfo_9bb6ab80
  end type

  ! ValidationStoreFrontStatisticsView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: ValidationStoreFrontStatisticsView_jas_ValidationCompo_f1989dee
    class(ValidationStoreFrontStatisticsView), pointer :: jtarget => null()
  end type


contains

  function ValidationStoreFrontStatisticsView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ValidationStoreFrontStatisticsView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ValidationStoreFrontStatisticsView)
      jresult => object
    class is (ValidationStoreFrontStatisticsView_jas_ValidationCompo_f1989dee)
      jresult => object%jtarget
    end select
  end function

  function ValidationStoreFrontStatisticsView_jas_ValidationCompo_d1cf78a7(object) result(jresult)
    class(ValidationStoreFrontStatisticsView), target :: object
    class(ValidationStoreFrontStatisticsView_jas_ValidationCompo_f1989dee), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'ValidationStoreFrontStatisticsView'
    jresult%jtarget => object
  end function

  recursive function ValidationStoreFrontStatisticsView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(ValidationStoreFrontStatisticsView), pointer :: this
    allocate(this)
    this%jclass = 'ValidationStoreFrontStatisticsView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
  end function

  recursive function ValidationStoreFrontStatisticsView_jm_isValid_0(this) result(jresult)
    class(ValidationStoreFrontStatisticsView), target :: this
    logical :: jresult
    logical :: j_valid
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_valid = .true.
            jresult = j_valid
            return
  end function

  recursive function ValidationStoreFrontStatisticsView_jm_validationInfo_0(this) result(jresult)
    class(ValidationStoreFrontStatisticsView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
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
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Never')
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function ValidationStoreFrontStatisticsView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(ValidationStoreFrontStatisticsView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function ValidationStoreFrontStatisticsView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(ValidationStoreFrontStatisticsView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function ValidationStoreFrontStatisticsView_jm_getTransformInfo_9bb6ab80(this) result(jresult)
    class(ValidationStoreFrontStatisticsView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%StoreFrontStatisticsComponent%jm_getTransformInfoInterface_0()
        return
  end function
end module ValidationStoreFrontStatisticsView_m

