# wat

## Title

```
$ source ~/Documents/wat-talk/slides.sh
$ wat
```

## C

> Let's talk about C

```
$ crepl
clang-repl> int a[] = {1, 2, 3};
clang-repl> a[0]
(int) 1
clang-repl> *(a + 1)
(int) 2
clang-repl> 1[a]
(int) 2
clang-repl> 1<:a:>
(int) 2
clang-repl> 1["hello"]
(const char) 'e'
```

> For the people in the crowd with arthritis, this obviously works with digraphs
> In C, strings are arrays, arrays are pointers, and pointers are ints. Everything is an int if you're brave enough.

> Let's talk about C

```
$ crepl
clang-repl> printf("%d %d\n", 12, 13);
12 13
clang-repl> printf("%d %s\n", 12, "hello");
12 hello
clang-repl> printf("%d %s\n", "hello", 12);
Stack dump without symbol names (ensure you have llvm-symbolizer in your PATH or set the environment var `LLVM_SYMBOLIZER_PATH` to point to it):
0  libLLVM.so.22.1      0x00007faf4bc3cd19 llvm::sys::PrintStackTrace(llvm::raw_ostream&, int) + 57
1  libLLVM.so.22.1      0x00007faf4bc3d68c
2  libc.so.6            0x00007faf46020fb0
3  libc.so.6            0x00007faf4615401d
4  libc.so.6            0x00007faf46048d7f
5  libc.so.6            0x00007faf46049c44
6  libc.so.6            0x00007faf4603da43 _IO_printf + 179
7  (error)              0x00007faf4f16b01b
8  (error)              0x00007faf4f16b03d
9  (error)              0x00007faf4f16b02a
10 libLLVM.so.22.1      0x00007faf4cea9e6f
11 libclang-cpp.so.22.1 0x00007faf52a1a0a4 clang::Interpreter::Execute(clang::PartialTranslationUnit&) + 52
12 libclang-cpp.so.22.1 0x00007faf52a1a55b clang::Interpreter::ParseAndExecute(llvm::StringRef, clang::Value*) + 171
13 clang-repl           0x00005579c7c9eba0 main + 7056
14 libc.so.6            0x00007faf4600a681
15 libc.so.6            0x00007faf4600a798 __libc_start_main + 136
16 clang-repl           0x00005579c7c9c005 _start + 37
[1]    92463 segmentation fault (core dumped)  clang-repl -Xcc -w -Xcc -include -Xcc stdio.h
```

> C doesn't have error messages. It has the process dying.

```
$ crepl
clang-repl> printf("%f %d\n", 42, 3.14);
3.140000 42
```

> If you want to understand how this works, read a couple of books about x86.
>
> To the 0 people following along: if you're on an M-series Mac, this won't work.
>
> And to the hopefully 0 people on Windows on ARM, my condolences.

## JavaScript

> Let's talk about JavaScript

```
$ jsc
> null > 0
false
> null >= 0
true
> null <= 0
true
> null == 0
false
> null == -0
false
> -null == -0
true
```

> Let's talk about JavaScript

```
$ jsc
> [] + []
''
> [1, 2, 3] + []
'1,2,3'
> [1, 2, 3] + [4, 5, 6]
'1,2,34,5,6'
```

> This doubles as a terrible way to convert an array to a string.

> Let's talk about JavaScript

```
$ jsc
> a = [1, 2, 3]
[ 1, 2, 3 ]
> a.length
3
> a.length = 1
1
> a
[ 1 ]
> a.length = 2
2
> a
[ 1, <1 empty item> ]
> a[-1] = 5
5
> a
[ 1, <1 empty item>, '-1': 5 ]
```

> Node shows the hole as `<1 empty item>`, which is also how I'd describe my weekend.

> Alright, that's enough about talking about languages which suck. Anyways let's talk about JavaScript

```
$ jsc
> ["a", "c", "b"].sort()
[ 'a', 'b', 'c' ]
> [3, 2, 1].sort()
[ 1, 2, 3 ]
> [0, -1, -10].sort()
[ -1, -10, 0 ]
```

> At this point you might be wondering why anyone with a brain would make a language like this.
>
> Well, Brendan Eich only had 10 days to make JS.
>
> Although according to him, it took God about half that time to make the heavens and the earth, so that's hardly an excuse.

```
$ jsc
> parseInt("42")
42
> parseInt("42px")
42
> parseInt(0.5)
0
> parseInt(0.0000005)
5
> parseInt("ff", 16)
255
> parseInt("ff", 36)
555
> parseInt(NaN, 36)
30191
> typeof NaN
'number'
```

> On `parseInt(0.0000005)`: as an engineer, I'd actually argue this is fine. It's only like 7 orders of magnitude off.

## Closing

```
$ thx
```
