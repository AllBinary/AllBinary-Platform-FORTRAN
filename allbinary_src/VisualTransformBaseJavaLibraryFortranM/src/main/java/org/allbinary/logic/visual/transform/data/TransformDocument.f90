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
! package org.allbinary.logic.visual.transform.data
module TransformDocument_m
  use JR_m
  use DomDocumentHelper_m
  use XmlDocumentHelper_m
  use LogUtil_m
  use StringMaker_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformDocumentInterface_m
  implicit none

  type, extends(TransformDocumentInterface) :: TransformDocument
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(Node), pointer :: f_baseNode => null()
    class(Document), pointer :: f_document => null()
  contains
    procedure :: jm_getBaseNode_0 => TransformDocument_jm_getBaseNode_0
    procedure :: jm_getDoc_0 => TransformDocument_jm_getDoc_0
    procedure :: jm_log_0 => TransformDocument_jm_log_0
  end type


contains

  function TransformDocument_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformDocument), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformDocument)
      jresult => object
    end select
  end function

  recursive function TransformDocument_jnew_0() result(this)
    class(TransformDocument), pointer :: this
    class(Node), pointer :: j_allbinaryNode
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TransformDocument'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
        continue ! try
            this%f_document => DomDocumentHelper_jm_create_0()
            j_allbinaryNode => this%f_document%jm_createElement_1('allbinary')
            this%f_baseNode => j_allbinaryNode
            call this%f_document%jm_appendChild_1(this%f_baseNode)
            associate (jstatic_N69436 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69436%jm_contains_1(jtemp1%f_SQLTAGSERROR)) then
                call this%f_logUtil%jm_putF_3(this%jm_log_0(), this, this%f_commonStrings%f_CONSTRUCTOR)
            end if
            end associate
  end function

  recursive function TransformDocument_jm_getBaseNode_0(this) result(jresult)
    class(TransformDocument), target :: this
    class(Node), pointer :: jresult
        jresult => this%f_baseNode
        return
  end function

  recursive function TransformDocument_jm_getDoc_0(this) result(jresult)
    class(TransformDocument), target :: this
    class(Document), pointer :: jresult
        jresult => this%f_document
        return
  end function

  recursive function TransformDocument_jm_log_0(this) result(jresult)
    class(TransformDocument), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        if (associated(this%f_baseNode)) then
            jdiscardRef => j_stringBuffer%jm_append_1('BaseNode: ')
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_baseNode%jm_getNodeName_0())
        else
            jdiscardRef => j_stringBuffer%jm_append_1('Log-Error: BaseNode is Null')
        end if
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nDocument: '))
        jdiscardRef => j_stringBuffer%jm_append_1(XmlDocumentHelper_jm_toString_1(this%f_document))
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module TransformDocument_m

