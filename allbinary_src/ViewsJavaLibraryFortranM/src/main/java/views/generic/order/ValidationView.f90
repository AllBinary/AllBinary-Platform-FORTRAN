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
! package views.generic.order
module ValidationView_m
  use JR_m
  use OrderHistoryFactory_m
  use OrderItemsEntity_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use OrderView_m
  implicit none

  type, extends(OrderView) :: ValidationView
  contains
    procedure :: jm_isValid_0 => ValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => ValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => ValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => ValidationView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => ValidationView_jm_getTransformInfoInterface_0
  end type

  ! ValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: ValidationView_jas_ValidationComponentInterface
    class(ValidationView), pointer :: jtarget => null()
  end type


contains

  function ValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ValidationView)
      jresult => object
    class is (ValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function ValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(ValidationView), target :: object
    class(ValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'ValidationView'
    jresult%jtarget => object
  end function

  recursive function ValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(ValidationView), pointer :: this
    allocate(this)
    this%jclass = 'ValidationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function ValidationView_jm_isValid_0(this) result(jresult)
    class(ValidationView), target :: this
    logical :: jresult
    logical :: j_valid
    class(OrderItemsEntity), pointer :: j_orderItems
    class(LogConfigTypeFactory), pointer :: jtemp1
    logical :: jsc_N74374
    logical :: jsc_N74566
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
            if (JR_same(this%f_order%jm_isIdValid_0(), .false.)) then
                jresult = .false.
                return
            else
                this%f_orderHistory => OrderHistoryFactory_jm_getInstance_1(this%f_order%jm_getId_0())
                jsc_N74374 = (.not. associated(this%f_orderHistory))
                if (.not. jsc_N74374) then
                    jsc_N74374 = JR_same(this%f_orderHistory%jm_isValid_0(), .false.)
                end if
                if (jsc_N74374) then
                    jresult = .false.
                    return
                end if
                j_orderItems => OrderItemsEntity_jnew_0()
                this%f_basketReview => j_orderItems%jm_getBasketReview_1(this%f_order%jm_getId_0())
                jsc_N74566 = (.not. associated(this%f_basketReview))
                if (.not. jsc_N74566) then
                    jsc_N74566 = JR_same(this%f_basketReview%jm_isValid_0(), .false.)
                end if
                if (jsc_N74566) then
                    jresult = .false.
                    return
                end if
            end if
            jresult = j_valid
            return
  end function

  recursive function ValidationView_jm_validationInfo_0(this) result(jresult)
    class(ValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(OrderItemsEntity), pointer :: j_orderItems
    class(LogConfigTypeFactory), pointer :: jtemp2
    logical :: jsc_N75062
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
            if (JR_same(this%f_order%jm_isIdValid_0(), .false.)) then
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_order%jm_getIdValidationInfo_0())
            else
                this%f_orderHistory => OrderHistoryFactory_jm_getInstance_1(this%f_order%jm_getId_0())
                jsc_N75062 = (.not. associated(this%f_orderHistory))
                if (.not. jsc_N75062) then
                    jsc_N75062 = JR_same(this%f_orderHistory%jm_isValid_0(), .false.)
                end if
                if (jsc_N75062) then
                    jdiscardRef => j_stringBuffer%jm_append_1('Order History data error for: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_order%jm_getId_0())
                    jdiscardRef => j_stringBuffer%jm_append_1('<br />')
                end if
                j_orderItems => OrderItemsEntity_jnew_0()
                this%f_basketReview => j_orderItems%jm_getBasketReview_1(this%f_order%jm_getId_0())
                if ((.not. associated(this%f_basketReview))) then
                    jdiscardRef => j_stringBuffer%jm_append_1('Order Items data error - does not exist for: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_order%jm_getId_0())
                    jdiscardRef => j_stringBuffer%jm_append_1('<br />')
                else if (JR_same(this%f_basketReview%jm_isValid_0(), .false.)) then
                    jdiscardRef => j_stringBuffer%jm_append_1('Order Items data error - not valid for: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_order%jm_getId_0())
                    jdiscardRef => j_stringBuffer%jm_append_1('<br />')
                end if
            end if
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function ValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(ValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function ValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(ValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function ValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(ValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%OrderView%jm_getTransformInfoInterface_0()
        return
  end function
end module ValidationView_m

