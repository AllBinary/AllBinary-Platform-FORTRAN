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
! package org.allbinary.data.tree.dom.document
module DocumentToNode_m
  use JR_m
  use StringUtil_m
  use Replace_m
  implicit none

  type, extends(JObject) :: DocumentToNode
  end type

  character(len=:), allocatable, save :: DocumentToNode_jcell_XMLROOT
  logical, save :: DocumentToNode_jset_XMLROOT = .false.
  character(len=:), allocatable, save :: DocumentToNode_jcell_XMLROOTSTART
  logical, save :: DocumentToNode_jset_XMLROOTSTART = .false.
  character(len=:), allocatable, save :: DocumentToNode_jcell_XMLROOTEND
  logical, save :: DocumentToNode_jset_XMLROOTEND = .false.
  character(len=:), allocatable, save :: DocumentToNode_jcell_XMLJSPROOTSTART
  logical, save :: DocumentToNode_jset_XMLJSPROOTSTART = .false.
  character(len=:), allocatable, save :: DocumentToNode_jcell_XMLEND
  logical, save :: DocumentToNode_jset_XMLEND = .false.
  character(len=:), allocatable, save :: DocumentToNode_jcell_XMLJSPROOTENDSTART
  logical, save :: DocumentToNode_jset_XMLJSPROOTENDSTART = .false.

contains

  function DocumentToNode_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DocumentToNode), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DocumentToNode)
      jresult => object
    end select
  end function

  function DocumentToNode_jstatic_XMLROOT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DocumentToNode_jset_XMLROOT) then
      DocumentToNode_jset_XMLROOT = .true.
      DocumentToNode_jcell_XMLROOT = JR_unescape('<?xml version=\"1.0\" encoding=\"UTF-8\"?>')
    end if
    jresult = DocumentToNode_jcell_XMLROOT
  end function

  subroutine DocumentToNode_jsetstatic_XMLROOT(jvalue)
    character(len=*), intent(in) :: jvalue
    DocumentToNode_jset_XMLROOT = .true.
    DocumentToNode_jcell_XMLROOT = jvalue
  end subroutine

  function DocumentToNode_jstatic_XMLROOTSTART() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DocumentToNode_jset_XMLROOTSTART) then
      DocumentToNode_jset_XMLROOTSTART = .true.
      DocumentToNode_jcell_XMLROOTSTART = '<?xml'
    end if
    jresult = DocumentToNode_jcell_XMLROOTSTART
  end function

  subroutine DocumentToNode_jsetstatic_XMLROOTSTART(jvalue)
    character(len=*), intent(in) :: jvalue
    DocumentToNode_jset_XMLROOTSTART = .true.
    DocumentToNode_jcell_XMLROOTSTART = jvalue
  end subroutine

  function DocumentToNode_jstatic_XMLROOTEND() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DocumentToNode_jset_XMLROOTEND) then
      DocumentToNode_jset_XMLROOTEND = .true.
      DocumentToNode_jcell_XMLROOTEND = '?>'
    end if
    jresult = DocumentToNode_jcell_XMLROOTEND
  end function

  subroutine DocumentToNode_jsetstatic_XMLROOTEND(jvalue)
    character(len=*), intent(in) :: jvalue
    DocumentToNode_jset_XMLROOTEND = .true.
    DocumentToNode_jcell_XMLROOTEND = jvalue
  end subroutine

  function DocumentToNode_jstatic_XMLJSPROOTSTART() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DocumentToNode_jset_XMLJSPROOTSTART) then
      DocumentToNode_jset_XMLJSPROOTSTART = .true.
      DocumentToNode_jcell_XMLJSPROOTSTART = '<jsp:root'
    end if
    jresult = DocumentToNode_jcell_XMLJSPROOTSTART
  end function

  subroutine DocumentToNode_jsetstatic_XMLJSPROOTSTART(jvalue)
    character(len=*), intent(in) :: jvalue
    DocumentToNode_jset_XMLJSPROOTSTART = .true.
    DocumentToNode_jcell_XMLJSPROOTSTART = jvalue
  end subroutine

  function DocumentToNode_jstatic_XMLEND() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DocumentToNode_jset_XMLEND) then
      DocumentToNode_jset_XMLEND = .true.
      DocumentToNode_jcell_XMLEND = '>'
    end if
    jresult = DocumentToNode_jcell_XMLEND
  end function

  subroutine DocumentToNode_jsetstatic_XMLEND(jvalue)
    character(len=*), intent(in) :: jvalue
    DocumentToNode_jset_XMLEND = .true.
    DocumentToNode_jcell_XMLEND = jvalue
  end subroutine

  function DocumentToNode_jstatic_XMLJSPROOTENDSTART() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DocumentToNode_jset_XMLJSPROOTENDSTART) then
      DocumentToNode_jset_XMLJSPROOTENDSTART = .true.
      DocumentToNode_jcell_XMLJSPROOTENDSTART = '</jsp:root'
    end if
    jresult = DocumentToNode_jcell_XMLJSPROOTENDSTART
  end function

  subroutine DocumentToNode_jsetstatic_XMLJSPROOTENDSTART(jvalue)
    character(len=*), intent(in) :: jvalue
    DocumentToNode_jset_XMLJSPROOTENDSTART = .true.
    DocumentToNode_jcell_XMLJSPROOTENDSTART = jvalue
  end subroutine

  recursive function DocumentToNode_jnew_0() result(this)
    class(DocumentToNode), pointer :: this
    allocate(this)
    this%jclass = 'DocumentToNode'
        continue
  end function

  recursive function DocumentToNode_jm_convertDocumentToNodeString_1(j_documentString_jin) result(jresult)
    character(len=*), intent(in) :: j_documentString_jin
    character(len=:), allocatable :: j_documentString
    character(len=:), allocatable :: jresult
    class(Replace), pointer :: j_replaceXmlRoot
    class(StringUtil), pointer :: jtemp1
        j_documentString = j_documentString_jin
        j_documentString = DocumentToNode_jm_remove_3(j_documentString, DocumentToNode_jstatic_XMLJSPROOTSTART(), DocumentToNode_jstatic_XMLEND())
        j_documentString = DocumentToNode_jm_remove_3(j_documentString, DocumentToNode_jstatic_XMLJSPROOTENDSTART(), DocumentToNode_jstatic_XMLEND())
        jtemp1 => StringUtil_jm_getInstance_0()
        j_replaceXmlRoot => Replace_jnew_2(DocumentToNode_jstatic_XMLROOT(), jtemp1%f_EMPTY_STRING)
        jresult = j_replaceXmlRoot%jm_all_1(j_documentString)
        return
  end function

  recursive function DocumentToNode_jm_removeXmlDefinitionFromDocumentString_1(j_documentString) result(jresult)
    character(len=*), intent(in) :: j_documentString
    character(len=:), allocatable :: jresult
        jresult = DocumentToNode_jm_remove_3(j_documentString, DocumentToNode_jstatic_XMLROOTSTART(), DocumentToNode_jstatic_XMLROOTEND())
        return
  end function

  recursive function DocumentToNode_jm_remove_3(j_documentString, j_start, j_end) result(jresult)
    character(len=*), intent(in) :: j_documentString
    character(len=*), intent(in) :: j_start
    character(len=*), intent(in) :: j_end
    character(len=:), allocatable :: jresult
    integer(4) :: j_startIndex
    integer(4) :: j_endIndex
    character(len=:), allocatable :: j_startString
    character(len=:), allocatable :: j_resultString
        continue
        do while (((j_startIndex = JR_indexOf(j_documentString, j_start)) /= (-1)))
            if ((j_startIndex >= 0)) then
                j_endIndex = JR_indexOf(j_documentString, j_end, j_startIndex)
                if ((j_endIndex >= 0)) then
                    j_startString = JR_substring(j_documentString, 0, j_startIndex)
                    j_resultString = JR_substring(j_documentString, (j_endIndex + 1))
                    jresult = (j_startString // j_resultString)
                    return
                end if
            end if
        end do
        jresult = j_documentString
        return
  end function
end module DocumentToNode_m

