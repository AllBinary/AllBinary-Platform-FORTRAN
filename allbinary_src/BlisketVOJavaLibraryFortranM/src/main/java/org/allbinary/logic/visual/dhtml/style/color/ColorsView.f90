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
! package org.allbinary.logic.visual.dhtml.style.color
module ColorsView_m
  use JR_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use StringMaker_m
  use CommonPhoneStrings_m
  use Document_m
  use Node_m
  use Integer_m
  use ColorData_m
  use ColorsData_m
  implicit none

  type, extends(DomNodeInterface) :: ColorsView
    class(CommonPhoneStrings), pointer :: f_commonPhoneStrings => null()
    integer(4) :: f_HEXRADIX = 0
    integer(4) :: f_MAX = 0
    integer(4) :: f_delta = 0
  contains
    procedure :: jm_getColorNode_4 => ColorsView_jm_getColorNode_4
    procedure :: jm_toXmlNode_1 => ColorsView_jm_toXmlNode_1
  end type


contains

  function ColorsView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ColorsView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ColorsView)
      jresult => object
    end select
  end function

  recursive function ColorsView_jnew_0() result(this)
    class(ColorsView), pointer :: this
    allocate(this)
    this%jclass = 'ColorsView'
    this%f_commonPhoneStrings => CommonPhoneStrings_jm_getInstance_0()
    this%f_HEXRADIX = 16
    this%f_MAX = 255
    this%f_delta = 20
        continue
  end function

  recursive function ColorsView_jm_getColorNode_4(this, j_document, j_redIndex, j_greenIndex, j_blueIndex) result(jresult)
    class(ColorsView), target :: this
    class(Document), target, optional :: j_document
    integer(4), value :: j_redIndex
    integer(4), value :: j_greenIndex
    integer(4), value :: j_blueIndex
    class(Node), pointer :: jresult
    class(StringMaker), pointer :: j_hexColorStringBuffer
    class(Node), pointer :: j_colorNode
    class(ColorData), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_hexColorStringBuffer => StringMaker_jnew_0()
        if ((j_redIndex < this%f_HEXRADIX)) then
            jdiscardRef => j_hexColorStringBuffer%jm_append_1(this%f_commonPhoneStrings%f_ZERO)
        end if
        jdiscardRef => j_hexColorStringBuffer%jm_append_1(Integer_jm_toString_2(j_redIndex, this%f_HEXRADIX))
        if ((j_greenIndex < this%f_HEXRADIX)) then
            jdiscardRef => j_hexColorStringBuffer%jm_append_1(this%f_commonPhoneStrings%f_ZERO)
        end if
        jdiscardRef => j_hexColorStringBuffer%jm_append_1(Integer_jm_toString_2(j_greenIndex, this%f_HEXRADIX))
        if ((j_blueIndex < this%f_HEXRADIX)) then
            jdiscardRef => j_hexColorStringBuffer%jm_append_1(this%f_commonPhoneStrings%f_ZERO)
        end if
        jdiscardRef => j_hexColorStringBuffer%jm_append_1(Integer_jm_toString_2(j_blueIndex, this%f_HEXRADIX))
        jtemp1 => ColorData_jm_getInstance_0()
        j_colorNode => ModDomHelper_jm_createNameValueNodes_3(j_document, jtemp1%f_NAME, j_hexColorStringBuffer%jm_toString_0())
        jresult => j_colorNode
        return
  end function

  recursive function ColorsView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(ColorsView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(Node), pointer :: j_blackNode
    class(StringMaker), pointer :: j_hexColorStringBuffer
    class(Node), pointer :: j_colorNode
    integer(4) :: j_index
    class(Node), pointer :: j_whiteNode
    integer(4) :: j_redIndex
    integer(4) :: j_greenIndex
    integer(4) :: j_blueIndex
    class(ColorsData), pointer :: jtemp2
    class(ColorData), pointer :: jtemp3
    class(ColorData), pointer :: jtemp4
    class(ColorData), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp2 => ColorsData_jm_getInstance_0()
        j_node => ModDomHelper_jm_createNameValueNodes_3(j_document, jtemp2%f_NAME, 'RGB Colors In Hex')
        jtemp3 => ColorData_jm_getInstance_0()
        j_blackNode => ModDomHelper_jm_createNameValueNodes_3(j_document, jtemp3%f_NAME, '000000')
        call j_node%jm_appendChild_1(j_blackNode)
        j_index = 0
        do while ((j_index < this%f_MAX))
            j_hexColorStringBuffer => StringMaker_jnew_0()
            if ((j_index < this%f_HEXRADIX)) then
                jdiscardRef => j_hexColorStringBuffer%jm_append_1(this%f_commonPhoneStrings%f_ZERO)
            end if
            jdiscardRef => j_hexColorStringBuffer%jm_append_1(Integer_jm_toString_2(j_index, this%f_HEXRADIX))
            if ((j_index < this%f_HEXRADIX)) then
                jdiscardRef => j_hexColorStringBuffer%jm_append_1(this%f_commonPhoneStrings%f_ZERO)
            end if
            jdiscardRef => j_hexColorStringBuffer%jm_append_1(Integer_jm_toString_2(j_index, this%f_HEXRADIX))
            if ((j_index < this%f_HEXRADIX)) then
                jdiscardRef => j_hexColorStringBuffer%jm_append_1(this%f_commonPhoneStrings%f_ZERO)
            end if
            jdiscardRef => j_hexColorStringBuffer%jm_append_1(Integer_jm_toString_2(j_index, this%f_HEXRADIX))
            jtemp4 => ColorData_jm_getInstance_0()
            j_colorNode => ModDomHelper_jm_createNameValueNodes_3(j_document, jtemp4%f_NAME, j_hexColorStringBuffer%jm_toString_0())
            call j_node%jm_appendChild_1(j_colorNode)
            j_index = (j_index + this%f_delta)
        end do
        jtemp5 => ColorData_jm_getInstance_0()
        j_whiteNode => ModDomHelper_jm_createNameValueNodes_3(j_document, jtemp5%f_NAME, 'FFFFFF')
        call j_node%jm_appendChild_1(j_whiteNode)
        j_blueIndex = (this%f_MAX / 2)
        do while ((j_blueIndex < this%f_MAX))
            j_greenIndex = 0
            do while ((j_greenIndex < (this%f_MAX / 2)))
                j_redIndex = 0
                do while ((j_redIndex < (this%f_MAX / 2)))
                    call j_node%jm_appendChild_1(this%jm_getColorNode_4(j_document, j_redIndex, j_greenIndex, j_blueIndex))
                    j_redIndex = (j_redIndex + this%f_delta)
                end do
                j_greenIndex = (j_greenIndex + this%f_delta)
            end do
            j_blueIndex = (j_blueIndex + this%f_delta)
        end do
        j_redIndex = (this%f_MAX / 2)
        do while ((j_redIndex < this%f_MAX))
            j_greenIndex = 0
            do while ((j_greenIndex < (this%f_MAX / 2)))
                j_blueIndex = 0
                do while ((j_blueIndex < (this%f_MAX / 2)))
                    call j_node%jm_appendChild_1(this%jm_getColorNode_4(j_document, j_redIndex, j_greenIndex, j_blueIndex))
                    j_blueIndex = (j_blueIndex + this%f_delta)
                end do
                j_greenIndex = (j_greenIndex + this%f_delta)
            end do
            j_redIndex = (j_redIndex + this%f_delta)
        end do
        j_greenIndex = (this%f_MAX / 2)
        do while ((j_greenIndex < this%f_MAX))
            j_redIndex = 0
            do while ((j_redIndex < (this%f_MAX / 2)))
                j_blueIndex = 0
                do while ((j_blueIndex < (this%f_MAX / 2)))
                    call j_node%jm_appendChild_1(this%jm_getColorNode_4(j_document, j_redIndex, j_greenIndex, j_blueIndex))
                    j_blueIndex = (j_blueIndex + this%f_delta)
                end do
                j_redIndex = (j_redIndex + this%f_delta)
            end do
            j_greenIndex = (j_greenIndex + this%f_delta)
        end do
        j_greenIndex = 0
        do while ((j_greenIndex < this%f_MAX))
            j_redIndex = 0
            do while ((j_redIndex < this%f_MAX))
                j_blueIndex = 0
                do while ((j_blueIndex < this%f_MAX))
                    call j_node%jm_appendChild_1(this%jm_getColorNode_4(j_document, j_redIndex, j_greenIndex, j_blueIndex))
                    j_blueIndex = (j_blueIndex + (2 * this%f_delta))
                end do
                j_redIndex = (j_redIndex + (2 * this%f_delta))
            end do
            j_greenIndex = (j_greenIndex + (2 * this%f_delta))
        end do
        jresult => j_node
        return
  end function
end module ColorsView_m

