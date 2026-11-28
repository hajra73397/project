start:

mainMenu:
    lea dx, mainTitle
    call printString
    lea dx, mainOptions
    call printString
    call readDigit

    cmp al,1
    jne mm2
    jmp studentMenu
mm2:
    cmp al,2
    jne mm3
    jmp subjectMenu
mm3:
    cmp al,3
    jne mm4
    jmp marksMenu
mm4:
    cmp al,4
    jne mm5
    jmp resultMenu
mm5:
    cmp al,5
    jne mm6
    jmp performanceMenu
mm6:
    cmp al,6
    jne mm7
    jmp meritMenu
mm7:
    cmp al,7
    jne mmBad
    jmp exitProgram
mmBad:
    lea dx, invalidMsg
    call printString
    jmp mainMenu

studentMenu:
    lea dx, studentOptions
    call printString
    call readDigit

    cmp al,1
    jne sm2
    jmp addStudent
sm2:
    cmp al,2
    jne sm3
    jmp displayStudents
sm3:
    cmp al,3
    jne sm4
    jmp searchStudent
sm4:
    cmp al,4
    jne sm5
    jmp updateStudent
sm5:
    cmp al,5
    jne sm6
    jmp deleteStudent
sm6:
    cmp al,6
    jne sm7
    jmp mainMenu
sm7:
    jmp studentMenu

addStudent:
    mov si,0

findFree:
    cmp si,5
    jb ff1
    jmp studentFull
ff1:
    call getActive
    cmp al,0
    je freeFound
    inc si
    jmp findFree

freeFound:
    lea dx, enterRoll
    call printString
    call readTwo
    call setRoll

    lea dx, enterName
    call printString
    mov ah,01h
    int 21h
    call setName

    call calcDI
    mov cx,3
    mov al,0
clearMarks:
    call setMark
    inc di
    dec cx
    jne clearMarks

    mov al,1
    call setActive
    call incCount

    lea dx, addedMsg
    call printString
    jmp studentMenu

studentFull:
    lea dx, fullMsg
    call printString
    jmp studentMenu

displayStudents:
    call getCount
    cmp al,0
    jne dsp1
    jmp noStudents
dsp1:
    mov si,0
    mov cx,5
displayLoop:
    call getActive
    cmp al,1
    jne skipDisplay
    call displayRecord
skipDisplay:
    inc si
    dec cx
    jne displayLoop
    jmp studentMenu

searchStudent:
    lea dx, searchMsg
    call printString
    call readTwo
    mov bl,al
    call findStudent
    cmp dh,1
    je srch1
    jmp studentNotFound
srch1:
    lea dx, foundMsg
    call printString
    call displayRecord
    jmp studentMenu

updateStudent:
    lea dx, updateMsg
    call printString
    call readTwo
    mov bl,al
    call findStudent
    cmp dh,1
    je upd1
    jmp studentNotFound
upd1:
    lea dx, newRollMsg
    call printString
    call readTwo
    call setRoll

    lea dx, newNameMsg
    call printString
    mov ah,01h
    int 21h
    call setName

    lea dx, updatedMsg
    call printString
    jmp studentMenu

deleteStudent:
    lea dx, deleteMsg
    call printString
    call readTwo
    mov bl,al
    call findStudent
    cmp dh,1
    je del1
    jmp studentNotFound
del1:
    mov al,0
    call setActive
    call setRoll
    mov al,32
    call setName

    call calcDI
    mov cx,3
    mov al,0
deleteMarkLoop:
    call setMark
    inc di
    dec cx
    jne deleteMarkLoop

    call decCount

    lea dx, deletedMsg
    call printString
    jmp studentMenu

studentNotFound:
    lea dx, notFoundMsg
    call printString
    jmp studentMenu

noStudents:
    lea dx, emptyMsg
    call printString
    jmp studentMenu

subjectMenu:
    lea dx, subjectOptions
    call printString
    call readDigit

    cmp al,1
    jne sb2
    jmp displaySubjects
sb2:
    cmp al,2
    jne sb3
    jmp updateSubject
sb3:
    cmp al,3
    jne sb4
    jmp mainMenu
sb4:
    jmp subjectMenu

displaySubjects:
    lea dx, subjectList
    call printString

    mov si,0
    mov cx,3
subDisplayLoop:
    mov ax,si
    inc ax
    call printTwo

    lea dx, codeMsg
    call printString

    call getSubj
    call printTwo

    lea dx, newLine
    call printString

    inc si
    dec cx
    jne subDisplayLoop
    jmp subjectMenu

updateSubject:
    lea dx, subjectNumberMsg
    call printString
    call readDigit

    cmp al,1
    jb invalidSubject
    cmp al,3
    ja invalidSubject

    dec al
    mov ah,0
    mov si,ax

    lea dx, newCodeMsg
    call printString
    call readTwo
    call setSubj

    lea dx, subjectUpdated
    call printString
    jmp subjectMenu

invalidSubject:
    lea dx, invalidMsg
    call printString
    jmp subjectMenu

marksMenu:
    lea dx, marksOptions
    call printString
    call readDigit

    cmp al,1
    jne mk2
    jmp enterMarks
mk2:
    cmp al,2
    jne mk3
    jmp mainMenu
mk3:
    jmp marksMenu

enterMarks:
    lea dx, rollPrompt
    call printString
    call readTwo
    mov bl,al
    call findStudent
    cmp dh,1
    je em1
    jmp marksNotFound
em1:
    call calcDI

    mov si,0
    mov cx,3
marksInputLoop:
    lea dx, subjectCodeMsg
    call printString

    call getSubj
    call printTwo

    lea dx, markPrompt
    call printString

    call readTwo
    call setMark

    inc di
    inc si
    dec cx
    jne marksInputLoop

    lea dx, marksSaved
    call printString
    jmp marksMenu

marksNotFound:
    lea dx, notFoundMsg
    call printString
    jmp marksMenu

resultMenu:
    lea dx, resultOptions
    call printString
    call readDigit

    cmp al,1
    jne rm2
    jmp calculateResult
rm2:
    cmp al,2
    jne rm3
    jmp mainMenu
rm3:
    jmp resultMenu

calculateResult:
    lea dx, rollPrompt
    call printString
    call readTwo
    mov bl,al
    call findStudent
    cmp dh,1
    je cr1
    jmp resultNotFound
cr1:
    call calculateTotal

    lea dx, totalMsg
    call printString

    push ax
    call printNumber
    pop ax

    mov bx,3
    call udiv
    call setPercent

    lea dx, percentMsg
    call printString
    call getPercent
    call printTwo

    lea dx, gradeMsg
    call printString

    call getPercent
    cmp al,80
    jae gradeA
    cmp al,70
    jae gradeB
    cmp al,60
    jae gradeC
    cmp al,50
    jae gradeD
    jmp gradeF

gradeA:
    lea dx, gradeAMsg
    call printString
    jmp checkResult
gradeB:
    lea dx, gradeBMsg
    call printString
    jmp checkResult
gradeC:
    lea dx, gradeCMsg
    call printString
    jmp checkResult
gradeD:
    lea dx, gradeDMsg
    call printString
    jmp checkResult
gradeF:
    lea dx, gradeFMsg
    call printString

checkResult:
    call getPercent
    cmp al,50
    jae resultPass

    lea dx, failMsg
    call printString
    jmp flagDemo

resultPass:
    lea dx, passMsg
    call printString

flagDemo:
    mov al,250
    add al,10
    jb carryDetected
    jmp zeroDemo

carryDetected:
    lea dx, carryMsg
    call printString

zeroDemo:
    mov al,0
    cmp al,0
    je zeroDetected
    jmp mainMenu

zeroDetected:
    lea dx, zeroMsg
    call printString
    jmp mainMenu

resultNotFound:
    lea dx, notFoundMsg
    call printString
    jmp resultMenu

performanceMenu:
    lea dx, performanceOptions
    call printString
    call readDigit

    cmp al,1
    jne pm2
    jmp analyzePerformance
pm2:
    cmp al,2
    jne pm3
    jmp mainMenu
pm3:
    jmp performanceMenu

analyzePerformance:
    mov al,0
    call setPass
    call setFail

    mov si,0
    mov cx,5

performanceLoop:
    call getActive
    cmp al,1
    je perfActive
    jmp nextPerformance

perfActive:
    call calculateTotal

    mov bx,3
    call udiv
    call setPercent

    lea dx, rollLabel
    call printString
    call getRoll
    call printTwo

    call getPercent
    cmp al,50
    jae performancePass

    call incFail
    lea dx, failMsg
    call printString
    jmp nextPerformance

performancePass:
    call incPass
    lea dx, passMsg
    call printString

nextPerformance:
    inc si
    dec cx
    je perfDone
    jmp performanceLoop

perfDone:
    lea dx, performanceSummary
    call printString

    lea dx, passLabel
    call printString
    call getPass
    call printTwo

    lea dx, failLabel
    call printString
    call getFail
    call printTwo

    lea dx, newLine
    call printString
    jmp mainMenu

meritMenu:
    lea dx, meritOptions
    call printString
    call readDigit

    cmp al,1
    jne mr2
    jmp generateMerit
mr2:
    cmp al,2
    jne mr3
    jmp mainMenu
mr3:
    jmp meritMenu

generateMerit:
    mov si,0
    mov di,0

buildRanks:
    cmp si,5
    jb br1
    jmp buildDone
br1:
    call getActive
    cmp al,1
    jne skipRank

    call calculateTotal

    mov ax,si
    call setRankD
    inc di

skipRank:
    inc si
    jmp buildRanks

buildDone:
    mov ax,di
    call setRankCount

    mov si,0

sortOuter:
    call getRankCount
    mov ah,0
    cmp si,ax
    jb so1
    jmp sortDone
so1:
    mov di,si
    inc di

sortInner:
    call getRankCount
    mov ah,0
    cmp di,ax
    jb inner1
    jmp sortNext
inner1:
    call getRankS
    call getTotalByAL
    mov dx,ax

    call getRankD
    call getTotalByAL

    cmp dx,ax
    jae noSwap

    call getRankS
    mov bl,al
    call getRankD
    mov bh,al

    mov al,bh
    call setRankS
    mov al,bl
    call setRankD

noSwap:
    inc di
    jmp sortInner

sortNext:
    inc si
    jmp sortOuter

sortDone:
    lea dx, meritTitle
    call printString

    mov si,0

meritDisplay:
    call getRankCount
    mov ah,0
    cmp si,ax
    jb md1
    jmp meritFinished
md1:
    lea dx, rankLabel
    call printString

    mov ax,si
    inc ax
    call printTwo

    call getRankS
    mov ah,0

    push si
    mov si,ax
    call displayRecord
    pop si

    inc si
    jmp meritDisplay

meritFinished:
    jmp mainMenu

findStudent:
    mov si,0
    mov cx,5
findLoop:
    call getActive
    cmp al,1
    jne findNext
    call getRoll
    cmp al,bl
    je findSuccess
findNext:
    inc si
    dec cx
    jne findLoop
    mov dh,0
    ret
findSuccess:
    mov dh,1
    ret

calcDI:
    mov di,si
    add di,si
    add di,si
    ret

udiv:
    push cx
    mov cx,0
udivLoop:
    cmp ax,bx
    jb udivDone
    sub ax,bx
    inc cx
    jmp udivLoop
udivDone:
    mov dx,ax
    mov ax,cx
    pop cx
    ret

displayRecord:
    push cx

    lea dx, rollLabel
    call printString
    call getRoll
    call printTwo

    lea dx, nameLabel
    call printString
    call getName
    mov dl,al
    mov ah,02h
    int 21h

    lea dx, marksLabel
    call printString

    call calcDI

    mov cx,3
recordMarks:
    lea dx, markLine
    call printString
    mov al,4
    sub al,cl
    add al,30h
    mov dl,al
    mov ah,02h
    int 21h
    lea dx, colonMsg
    call printString
    call getMark
    call printTwo
    inc di
    dec cx
    jne recordMarks

    lea dx, newLine
    call printString

    pop cx
    ret

calculateTotal:
    push bx
    push cx
    push dx
    push di

    call calcDI

    mov bx,0
    mov cx,3
totalLoop:
    call getMark
    mov ah,0
    add bx,ax
    inc di
    dec cx
    jne totalLoop

    mov ax,bx
    call setTotalSI

    pop di
    pop dx
    pop cx
    pop bx
    ret

readTwo:
    push bx
    push dx

    call readDigit
    mov bl,al
    call readDigit
    mov bh,al

    mov al,bl
    add al,al
    mov dl,al
    add al,al
    add al,al
    add al,dl
    add al,bh

    pop dx
    pop bx
    ret

readDigit:
    mov ah,01h
    int 21h
    sub al,30h
    ret

printTwo:
    push ax
    push bx
    push cx
    push dx

    mov ah,0
    mov bx,10
    call udiv
    mov cx,dx

    mov dl,al
    add dl,30h
    mov ah,02h
    int 21h

    mov dl,cl
    add dl,30h
    mov ah,02h
    int 21h

    pop dx
    pop cx
    pop bx
    pop ax
    ret

printNumber:
    push ax
    push bx
    push cx
    push dx

    mov cx,0
numberLoop:
    mov bx,10
    call udiv
    push dx
    inc cx
    cmp ax,0
    jne numberLoop

numberOutput:
    pop dx
    add dl,30h
    mov ah,02h
    int 21h
    dec cx
    jne numberOutput

    pop dx
    pop cx
    pop bx
    pop ax
    ret

printString:
    mov ah,09h
    int 21h
    ret

getActive:
    push bx
    lea bx, activeArr
    add bx,si
    mov al,[bx]
    pop bx
    ret

setActive:
    push bx
    lea bx, activeArr
    add bx,si
    mov [bx],al
    pop bx
    ret

getRoll:
    push bx
    lea bx, rollArr
    add bx,si
    mov al,[bx]
    pop bx
    ret

setRoll:
    push bx
    lea bx, rollArr
    add bx,si
    mov [bx],al
    pop bx
    ret

getName:
    push bx
    lea bx, nameArr
    add bx,si
    mov al,[bx]
    pop bx
    ret

setName:
    push bx
    lea bx, nameArr
    add bx,si
    mov [bx],al
    pop bx
    ret

getMark:
    push bx
    lea bx, markArr
    add bx,di
    mov al,[bx]
    pop bx
    ret

setMark:
    push bx
    lea bx, markArr
    add bx,di
    mov [bx],al
    pop bx
    ret

getSubj:
    push bx
    lea bx, subjArr
    add bx,si
    mov al,[bx]
    pop bx
    ret

setSubj:
    push bx
    lea bx, subjArr
    add bx,si
    mov [bx],al
    pop bx
    ret

getRankS:
    push bx
    lea bx, rankArr
    add bx,si
    mov al,[bx]
    pop bx
    ret

setRankS:
    push bx
    lea bx, rankArr
    add bx,si
    mov [bx],al
    pop bx
    ret

getRankD:
    push bx
    lea bx, rankArr
    add bx,di
    mov al,[bx]
    pop bx
    ret

setRankD:
    push bx
    lea bx, rankArr
    add bx,di
    mov [bx],al
    pop bx
    ret

getTotalByAL:
    push bx
    mov ah,0
    add ax,ax
    lea bx, totalArr
    add bx,ax
    mov ax,[bx]
    pop bx
    ret

setTotalSI:
    push bx
    push dx
    mov dx,si
    add dx,dx
    lea bx, totalArr
    add bx,dx
    mov [bx],ax
    pop dx
    pop bx
    ret

getCount:
    push bx
    lea bx, studentCount
    mov al,[bx]
    pop bx
    ret

incCount:
    push bx
    push ax
    lea bx, studentCount
    mov al,[bx]
    inc al
    mov [bx],al
    pop ax
    pop bx
    ret

decCount:
    push bx
    push ax
    lea bx, studentCount
    mov al,[bx]
    dec al
    mov [bx],al
    pop ax
    pop bx
    ret

setPercent:
    push bx
    lea bx, percentValue
    mov [bx],al
    pop bx
    ret

getPercent:
    push bx
    lea bx, percentValue
    mov al,[bx]
    pop bx
    ret

setRankCount:
    push bx
    lea bx, rankCount
    mov [bx],al
    pop bx
    ret

getRankCount:
    push bx
    lea bx, rankCount
    mov al,[bx]
    pop bx
    ret

setPass:
    push bx
    lea bx, passCount
    mov [bx],al
    pop bx
    ret

getPass:
    push bx
    lea bx, passCount
    mov al,[bx]
    pop bx
    ret

incPass:
    push bx
    push ax
    lea bx, passCount
    mov al,[bx]
    inc al
    mov [bx],al
    pop ax
    pop bx
    ret

setFail:
    push bx
    lea bx, failCount
    mov [bx],al
    pop bx
    ret

getFail:
    push bx
    lea bx, failCount
    mov al,[bx]
    pop bx
    ret

incFail:
    push bx
    push ax
    lea bx, failCount
    mov al,[bx]
    inc al
    mov [bx],al
    pop ax
    pop bx
    ret

exitProgram:
    lea dx, exitMsg
    call printString
    mov ah,4Ch
    int 21h

studentCount db 2
passCount db 0
failCount db 0
rankCount db 0
percentValue db 0
activeArr db 1,1,0,0,0
rollArr db 11,22,0,0,0
nameArr db 65,66,32,32,32
markArr db 80,75,90,60,55,70,0,0,0,0,0,0,0,0,0
subjArr db 11,22,33
totalArr dw 0,0,0,0,0
rankArr db 0,0,0,0,0

mainTitle db 13,10,'====================================',13,10,' SMART STUDENT RECORD MANAGEMENT',13,10,'====================================',13,10,'$'
mainOptions db 13,10,'1. Student Management',13,10,'2. Subject Management',13,10,'3. Marks Management',13,10,'4. Result Calculation',13,10,'5. Performance Analysis',13,10,'6. Merit List Generation',13,10,'7. Exit',13,10,'Enter Choice: $'
studentOptions db 13,10,'--- STUDENT MANAGEMENT ---',13,10,'1. Add Student',13,10,'2. Display Students',13,10,'3. Search Student',13,10,'4. Update Student',13,10,'5. Delete Student',13,10,'6. Back to Main Menu',13,10,'Enter Choice: $'
subjectOptions db 13,10,'--- SUBJECT MANAGEMENT ---',13,10,'1. Display Subjects',13,10,'2. Update Subject Code',13,10,'3. Back to Main Menu',13,10,'Enter Choice: $'
marksOptions db 13,10,'--- MARKS MANAGEMENT ---',13,10,'1. Enter / Update Marks',13,10,'2. Back to Main Menu',13,10,'Enter Choice: $'
resultOptions db 13,10,'--- RESULT CALCULATION ---',13,10,'1. Calculate Student Result',13,10,'2. Back to Main Menu',13,10,'Enter Choice: $'
performanceOptions db 13,10,'--- PERFORMANCE ANALYSIS ---',13,10,'1. Analyze Student Performance',13,10,'2. Back to Main Menu',13,10,'Enter Choice: $'
meritOptions db 13,10,'--- MERIT LIST GENERATION ---',13,10,'1. Generate Merit List',13,10,'2. Back to Main Menu',13,10,'Enter Choice: $'

enterRoll db 13,10,'Enter 2-digit Roll Number: $'
enterName db 13,10,'Enter Student Initial: $'
addedMsg db 13,10,'Student Added Successfully!',13,10,'$'
fullMsg db 13,10,'Maximum Student Limit Reached!',13,10,'$'
searchMsg db 13,10,'Enter Roll Number to Search: $'
foundMsg db 13,10,'Student Found!',13,10,'$'
notFoundMsg db 13,10,'Student Not Found!',13,10,'$'
updateMsg db 13,10,'Enter Roll Number to Update: $'
newRollMsg db 13,10,'Enter New Roll Number: $'
newNameMsg db 13,10,'Enter New Initial: $'
updatedMsg db 13,10,'Record Updated Successfully!',13,10,'$'
deleteMsg db 13,10,'Enter Roll Number to Delete: $'
deletedMsg db 13,10,'Record Deleted Successfully!',13,10,'$'
emptyMsg db 13,10,'No Student Records Available!',13,10,'$'
rollLabel db 13,10,'------------------------',13,10,'Roll Number : $'
nameLabel db 13,10,'Name        : $'
marksLabel db 13,10,'Marks       :$'
markLine db 13,10,'   Mark $'
colonMsg db ' : $'
spaceMsg db ' $'
newLine db 13,10,'$'

subjectList db 13,10,'--- SUBJECT CODES ---',13,10,'$'
codeMsg db ' | Code: $'
subjectNumberMsg db 13,10,'Enter Subject Number (1-3): $'
newCodeMsg db 13,10,'Enter New Subject Code: $'
subjectUpdated db 13,10,'Subject Code Updated!',13,10,'$'

rollPrompt db 13,10,'Enter Student Roll Number: $'
subjectCodeMsg db 13,10,'Subject Code: $'
markPrompt db 13,10,'Enter Marks (00-99): $'
marksSaved db 13,10,'Marks Saved Successfully!',13,10,'$'

totalMsg db 13,10,'Total Marks: $'
percentMsg db 13,10,'Percentage: $'
gradeMsg db 13,10,'Grade: $'
gradeAMsg db 'A$'
gradeBMsg db 'B$'
gradeCMsg db 'C$'
gradeDMsg db 'D$'
gradeFMsg db 'F$'
passMsg db 13,10,'Result: PASS',13,10,'$'
failMsg db 13,10,'Result: FAIL',13,10,'$'

carryMsg db 13,10,'Carry Flag Detected!',13,10,'$'
zeroMsg db 'Zero Flag Detected!',13,10,'$'

performanceSummary db 13,10,'--- PERFORMANCE SUMMARY ---',13,10,'$'
passLabel db 13,10,'Passed Students: $'
failLabel db 13,10,'Failed Students: $'

meritTitle db 13,10,'--- STUDENT MERIT LIST ---',13,10,'$'
rankLabel db 13,10,13,10,'Merit Rank: $'

exitMsg db 13,10,'Thank You For Using The System!',13,10,'$'
invalidMsg db 13,10,'Invalid Choice!',13,10,'$'
