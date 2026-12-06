# 一、==多态原理== ---重点

​    这种技术 可以让父类的指针或引用有“多种形态”，这是一种泛型技术。
​    所谓泛型技术，就是试图使用不变的代码来实现可变的算法。

## 1.虚函数是如何做到的



### 示例

证明vptr指针的存在

无虚函数-一个虚函数-两个虚函数

```
void outPut()
int a;

virtual void outPutB()
virtual void outPutc();
```

![image-20250922094506705](assets/image-20250922094506705.png) 

![image-20250922094629086](assets/image-20250922094629086.png)    

​    



  

## 2.虚函数 虚函数表

```c++
 类中有虚函数存在，所以编译器就插入一段数据，并为他们分别创建一个表。
    • 那段数据叫做虚指针(vptr指针)，指向那个表。表是虚表（Virtual Table） 简称为V-Table  
    虚表：当类中定义虚函数后，编译器会生成与维护一个虚函数表（虚表，相当于一堆函数指针）， 保存自己类中虚函数的地址
    同一类的所有对象共享同一个虚函数表
	每个对象中都有一个指向虚函数表的指针(vptr指针)

     //父类指针指向子类对象时，通过虚表去锁定调用子类中重写的函数。
     
    // 虚表：当类中定义虚函数后，编译器会生成一个虚函数表（虚表，相当于一堆函数指针），
    //同一类的所有对象共享同一个虚函数表
	//每个对象中都有一个指向虚函数表的指针(vptr指针)
```





### 示例 Animal类没有继承 

```c
class Animal
{
	public:
	virtual void eat(){}
	void sleep();
	private:
	int a;
}
int main()
{
	Animal ani;
	Animal anx;//
}
```

  

![image-20250922095530261](assets/image-20250922095530261.png) 





  

### 示例 Animal类有继承  

单继承且无虚函数覆盖

```c
class Dog:public Animal
{
	public:
	virtual void play(){}
	void sleepx(){}
	private:
	int d;
}

Dog dog;//虚表中 有&Animal::eat  &Dog::play()
sizeof(Dog)  
```

 图解  

 

![image-20250922100153090](assets/image-20250922100153090.png) 

![image-20250701161908932](assets/image-20250701161908932.png) 

单继承且有虚函数覆盖

```c
添加virtual void eat(){}

Animal *p;
p = dog;
p->eat();//有重写 虚指针  没有重写 直接找父类eat
子类虚表：&Dog::eat()  父类的&animal::eat被覆盖  &Dog::play()
```

![image-20250922103549961](assets/image-20250922103549961.png)         



 





## 练习

查看程序输出

```c++
#include <iostream>
using namespace std;
class Base
{
public:
    virtual void func();
    virtual void func(int);

};
void Base::func()
{
    cout<<"void Base::func()"<<endl;
}

void Base::func(int n)
{
    cout<<"void Base::func(int)"<<endl;
}

class Derived: public Base
{
public:
    void func();
    void func(const char *);
};
void Derived::func()
{
    cout<<"void Derived::func()"<<endl;
}

void Derived::func(const char *str)
{
    cout<<"void Derived::func(char *)"<<endl;
}
int main(){
 Base *p = new Derived();
    p -> func();//void Derived::func()
    p -> func(10);//void Base::func(int)
   p -> func("http://baidu.com");//报错
return 0;
}




 //总结:父类指针 指向子类对象 通过父类指针调用函数
    //1)先看父类 有没有定义该函数  如果没定义 报错 
    //1)父类如果定义该函数 判断是否为虚函数 如果是虚函数 看子类是否有重写  没有重写 调用父类的函数 如果有重写 调用子类的函数
```



## 3.多态实现

```c++
编译器确定eat是否为虚函数 
```

```c++
1)eat是虚函数 根据所指向对象的vptr所指向的虚函数表 表中查找eat()函数 并调用 
```

```c++
2)eat不是虚函数 编译器可以直接确定被调用的成员函数(由父类Animal类型决定) 
```



## 4.多态分类（重点）

void print(int x){}

void print(double x){}

同样的调用语句在实际运行时有多种不同的表现形态

```c++
静态多态是编译器在编译期间完成的，编译器会根据实参类型来选择调用合适的函数 如函数重载  编译阶段  静态多态
动态多态是在程序运行时根据父类的引用（指针）指向的对象来确定自己具体该调用哪一个类的虚函数 //运行阶段  动态多态
 c++多态默认为动态多态
    
静态联编和动态联编 ---重点
    1）联编是指一个程序模块、代码之间互相关联的过程。
    2）静态联编（static binding），是程序的匹配、连接在编译阶段实现，也称为早期匹配(早绑定)。重载函数使用静态联编。        
    3）动态联编是指程序联编推迟到运行时进行，所以又称为晚期联编(迟绑定) （动态联编）
    
例如： 
1)eat不是虚函数 编译器可以直接确定被调用的成员函数(由父类Animal类型决定)//是静态联编 
2)在运行时，基类指针/引用会指向实际对象的虚表，从而实现了动态绑定  //是动态联编
    
//说明：在效率上 虚函数低(需要寻地址)  没有必要将所有成员函数声明为虚函数   
```



```c++
了解：常见的不能声明为虚函数的有：普通函数（非成员函数）、静态成员函数(静态成员函数没有this指针，无法访问虚函数表)、内联成员函数、构造函数、友元函数(友元函数不是类的成员函数)
```





## 5.==笔试面试问题==

### 5.1 什么是多态

```c++
多态是面向对象编程的一个重要特性，指的是同一个接口（函数）在不同的类中有不同的实现。
在C++中，多态分为两种：编译时多态和运行时多态。

编译时多态：通过函数重载和运算符重载实现，函数调用在编译时确定。
运行时多态：通过虚函数和继承实现，函数调用在运行时确定。

运行时多态的核心是虚函数。基类中用 virtual 关键字声明虚函数，派生类可以重写这些虚函数。通过基类指针或引用调用虚函数时，实际调用的是派生类的函数。
多态的优点
    代码复用：通过基类接口统一调用派生类的函数，减少重复代码。
    扩展性：新增派生类时，不需要修改基类代码。
    灵活性：程序在运行时可以根据实际对象类型调用相应的函数
```

### 5.2 多态的原理是什么

```c++
多态分为静态多态（编译时多态）和动态多态（运行时多态），默认是动态多态。
    
虚函数表 和 动态绑定。
虚函数表 (vtable)：
编译器会为每一个包含虚函数的类自动生成一个虚函数表。
这个表其实就是一个函数指针数组，里面按顺序存放了该类所有虚函数的地址。

虚函数表指针 (vptr)：
编译器还会在包含虚函数的类的对象内存布局中，自动添加一个隐藏的指针成员（通常在最前面），这就是虚函数表指针（vptr）。
当一个对象被创建时，它的虚指针会被初始化，指向其所属类的虚表。
    
动态绑定（运行时绑定）：
当程序通过一个基类指针或引用调用虚函数时，编译器不会直接调用父类的虚函数。
它会根据父类指针或引用指向的对象的虚指针找到对应的虚表，最后从虚表中取出该虚函数的实际地址并进行调用。
    
简单总结：
多态的原理就是让对象自己通过内部的虚函数表指针，告诉程序它想要执行哪个版本的函数。这样，即使是通过基类的指针来调用，最终执行的也是对象实际类型的函数，从而实现了“一个接口，多种行为”。
```



### 5.3 虚函数的底层实现原理是什么？

```c++
虚函数通过虚函数表（vtable）实现。每个包含虚函数的类都有一个虚函数表，表中存储了虚函数的地址。对象中有一个指向虚函数表的指针（vptr）指向虚函数表，在运行时通过 vptr 找到正确的函数地址
```



### 5.4 构造函数 可以是虚函数吗？

```c++
构造函数不能是虚函数
原因：
对象构造的顺序：
在C++中，对象的构造是从基类到派生类的顺序进行的。
当构造一个派生类对象时，首先调用基类的构造函数，然后调用派生类的构造函数。
虚函数机制依赖于虚表（vtable），而虚表是在对象构造过程中初始化的。在基类构造函数执行时，派生类部分的对象还没有构造完成，因此无法使用虚函数机制。

在构造函数中调用虚函数时，无法实现多态行为
```

 



### 5.6  ==重载 重写 重定义== --重点

```c++
重写 override: 也叫做覆盖(发生在运行阶段)
    1）在继承关系中实现 
    2）函数原型相同(其函数名必须相同，参数列表必须相同，返回值相同)
    3）重写的函数和被重写的函数必须为virtual函数
    父类: virtual int fun()    
    子类:int fun();
```



```c++
 重载 overload 发生在编译阶段
	1）发生在同一个作用域(一个类中或者不在类内)   
    2）函数名相同 
    3）形参列表不同
     
 重定义：也称为隐藏 （发生在编译阶段） 
       1）在继承关系中实现 
       2）函数名相同  
        与返回值参数列表无关 (如果函数名 参数列表 返回值都相同 基类的该函数为virtual是重写)
   
     父类: int fun()
     
     子类:void fun(int);   
```



## 6. c++11知识点

### 6.1 final

#### 1.禁止继承

```c++
C++中，final关键字用于修饰类时，有以下作用：
禁止继承：c++11特性中，将类标记为final，意味着无法继承。
该类是最终类，不能被其他类继承。这样做有助于确保该类的设计不会被子类修改或扩展
```



```C++
#include <iostream>
using namespace std;

class Person final  //禁止继承
{
public:
    void eat()
    {}
    
    void sleep()
    {}
};

//Student类编译报错
class Student : public Person
{};

int main()
{	
	return 0;
}
```

#### 2.禁止重写（覆盖）

```c++
当函数被标记为final时，在子类中无法重写该函数
```



```C++
#include <iostream>

using namespace std;

class Person
{
public:
    virtual void eat() final  //该函数禁止重写
    {}
    
    virtual void sleep()
    {}
};

class Student : public Person
{
public:
    void eat()//编译报错
    {}
    
    void sleep()
    {}
};

int main()
{	
	return 0;
}
```

### 6.2 override

子类声明重写函数，如果父类函数不是虚函数，编译报错，因为无法实现重写

**让编译器检查是否真的重写了父类的虚函数**，防止拼写错误、参数写错、或者重写一个非虚函数

```C++
#include <iostream>

using namespace std;

class Person
{
public:
    void eat()
    {}
    
    virtual void sleep()
    {}
};

class Student : public Person
{
public:
    virtual void eat() override //编译报错，eat不能被重写 因为父类中eat不是虚函数
    {}
    
    void sleep() override
    {}
};

int main()
{	
	return 0;
}
```





# 二、纯虚函数

## 1、声明

```c++
 virtual 返回值类型 函数名(形参列表)=0  声明此函数为纯虚函数  
     例如： virtual void printArea()=0;
```



## 2、特点：

```c++
    (1)需要在子类中实现
    (2)有纯虚函数的类相当于接口 这个类不能直接示例化 这个类叫抽象类
    (3)当子类继承抽象类 但不实现纯虚函数 子类仍然是抽象类（即使父类中的纯虚函数些了函数实现）--了解
```

 

## 3、抽象类（**Abstract Class**）

   **任何继承于抽象类的子类，都需要重 写父类(抽象类) 中的所有   纯虚函数/ 抽象函数/抽象方法** 

```c++
（1）含义：包含纯虚函数的类 是抽象类
（2）作用：抽象类用来被继承 纯虚函数用来被重写
     是为了可以通过抽象类的指针或引用去调用子类对象中重写的函数
```

![image-20230626082526296](Day10.assets/image-20230626082526296.png) 



#### 示例：

Animal 

eat

sleep

![image-20250922113440146](assets/image-20250922113440146.png)  

​     

  

## 4、注意

```c++
不允许创建抽象类对象  
 (1)抽象类不能做函数返回值类型 不能做形参
 (2)可以用抽象类指针或引用指向子类对象 
```

#### 练习

```c++
声明抽象类Base 由它派生出3个类
Base :
   virtual void printArea()=0;


 Circle //圆形
   private:
        double r;
public:
​    void printArea(){}


Rectangle //矩形
   private:
​      int longth;
​      int width; 
public:
​    void printArea(){}		


Triangle//三角形
   private:
      int bottom;//底面积
      int high;
   public:
​   void printArea(){}
用一个printArea 

分别输出三个图形的面积
 三个图形的数据在定义对象时给定    
```

 











![image-20250702183353774](Day10.assets/image-20250702183353774.png) 

## 5、抽象类在多继承中的应用

```c++
绝大多数面向对象语言都不支持多继承,
绝大多数面向对象语言都支持接口的概念
C++中没有接口的概念,C++中可以使用纯虚函数实现接口
接口类中只有函数原型定义，没有任何数据的定义
```



```c++
接口：
　　（1）类中没有定义任何的成员变量；
　　（2）所有的成员函数都是公有的纯虚函数；（判断条件 1 + 2）
　　（3）接口是一种特殊的抽象类；
　　　　　　一个类全是纯虚函数就是接口；　　　　　　
```



# 三、虚析构

​    虚继承  虚基类  虚函数  纯虚函数  虚析构 

## 1.虚析构定义及作用

```c++
虚析构定义：父类中 virtual+析构  析构函数就是虚析构
虚析构作用：（纯虚析构也可以）
使用父类指针指向子类对象 并通过父类指针删除子类对象时 无法调用子类析构函数 
虚析构保证对象消亡时 子类的析构也会执行
//虚析构函数可以重写，是特殊重写（析构函数的名称必须与类名一致，编译器会特殊处理虚析构函数，确保它们能够正确形成重写）     
```

#### 示例 

  只有析构函数 

 ![image-20250922141159996](assets/image-20250922141159996.png) 

![image-20250922141607922](assets/image-20250922141607922.png) 

解决： 

   ![image-20250922141805405](assets/image-20250922141805405.png) 

 





```c++
如果父类的析构函数是虚函数，则编译器会通过虚函数表（vtable）找到实际对象的析构函数（即子类的析构函数），并正确调用派生类和基类的析构函数
当父类的析构函数是非虚函数时：
编译器在编译delete 父类指针;时，只能看到父类的析构函数，因为它不知道指针实际指向的是子类对象。
因此，它只会调用父类的析构函数，而不会调用子类的析构函数。
这会导致子类中的资源（如动态分配的内存、文件句柄等）无法正确释放，从而引发内存泄漏或其他问题。
```





#### 笔试题：

1）

```c++
#include <iostream>
using namespace std;
class A
{	public:
    A(int nVar):m_nVar(nVar)
    {
        printout();
    }
    virtual ~A()
    {
        printout();
    }
    virtual void printout()
    {
        m_nVar++;
        cout<<"m_nVar:"<<m_nVar<<endl;	}
private:
    int m_nVar;
};
class B:public A
{
public:
    
    B(int nVar1,int nVar2):A(nVar1),m_nVar2(nVar2){}//
    virtual void printout()
    {
        m_nVar2++;
        cout<<"m_nVar2:"<<m_nVar2<<endl;
    }
private:
    int m_nVar2;
};
int main()
{
    A *p=new B(1,2);
    p->printout();
    delete p;
}//m_nVar:2  m_nVar2:3  m_nVar:3
```

2）阅读下面的程序，并写出运行结果

```c++
#include <iostream>
using namespace std;
class BASE
{
private:
    char c;
public:
   
    BASE(char n):c(n) {}
    virtual ~BASE()
    {
        cout<<c;
    }
};
class DERIVED:public BASE
{
private:
    char c;
public:
    
    DERIVED(char n):BASE(n+1),c(n) {}
    ~DERIVED()
    {
        cout<<c;
    }
};
int main()
{
    DERIVED d('X');
    return 0;
}//XY


```

（2）

```c++
#include <iostream>
using namespace std;
class Mammal
{
public:
    Mammal( )
    {
        cout<<"Mammal constructor called."<<endl;
    }
    virtual ~Mammal()
    {
        cout<<"Mammal destructor called."<<endl;
    }
    virtual void Speak()
    {
        cout<<"Mammal speak."<<endl;
    }
};
class Dog : public Mammal
{
public:
    Dog()
    {
        cout<<"Dog constructor called."<<endl;
    }
    ~Dog()
    {
        cout<<"Dog destructor called."<<endl;
    }
    void Speak()
    {
        cout<<"Woof!"<<endl;
    }
};
int main()
{
    Mammal *p=new Dog;//Mammal constructor called. Dog constructor called.
    p->Speak();//"Woof!
    delete p;//Dog destructor called. Mammal destructor called.
    return 0;
}
```

  





## 2.纯虚析构--了解

```c++
如果是纯虚析构，该类属于抽象类，无法示例化对象
析构语法：virtual ~类名();
纯虚析构语法：virtual ~类名()=0; //需要实现
类名::~类名(){  }
```

### 示例：纯虚析构


```c++
//虚析构和纯虚析构
#include <iostream>
using namespace std;
class Animal
{
public:
    Animal()
    {
        cout << "Animal的构造函数调用" << endl;
    }
   
	//有了纯虚析构之后，这个类也属于抽象类，无法示例化对象
     //纯虚析构 需要声明也需要实现
    //c++ 规定虚析构函数必须包含声明与实现（在对象销毁前，基类中的析构函数最后一个被调用，若此时没有对应的函数实现，显然是不行的）
	virtual ~Animal() = 0;//声明
};

//纯虚析构的实现
Animal::~Animal()
{
     cout << "Animal的纯虚析构函数调用" << endl;
}
```

 

### 注意：

```c++
1、虚析构或纯虚析构就是用来解决通过父类指针释放子类对象
2、如果子类中没有堆区数据，可以不写为虚析构或纯虚析构
3、拥有纯虚析构函数的类也属于抽象类，无法实例化对象
   纯虚析构函数可以防止基类被实例化
```



### 练习：

1）
下面程序的输出结果是：

```c++
请完整写出 class A。   限制条件：不得为 class A 编写构造函数。
#include <iostream>
using namespace std;
class A 
{
    public:
// 在此处补充你的代码
  virtual ~A(){}
  ————————————————————
  

};
class B:public A 
{
public:
	~B() { cout << "destructor B" << endl; }
};
int main()
{
    A * pa;
    pa = new B;
    delete pa;
	return 0;
}
```



2）
有c++代码如下：

```c++
#include <iostream>
using namespace std;

class A
{
public:
    A() {printf("A");}
};

class B
{
public:
    B() {printf("B"); }
};

class C
{
public:
    C( )  {printf("C");}
private:
    B   m_b;
};

class D:public C
{
public:
    D() {printf("D") ; }
private:
    A  m_a;
};

int  main()
{

    D  d;  //BCAD 
    //1)构造先父后子 先构造C类 再构造D类  2)类内有嵌套 先构造成员 后构造本类自己  先构造B 后构造c  构造顺序：BC   D类构造
    //2）构造D类 先构造成员 后构造自己  构造：先构造A类 再构造D类 构造AD
    return 0;
}
```





# 四、c++中异常机制--异常处理



## 1.异常是什么？ 

```c++
C++ 异常是指在程序运行时发生的特殊情况，比如尝试除以零的操作。
在一个小的程序中，可以用比较简单的方法处理异常。但是在一个大的系统中，如果在每一个函数中都设置处理异常的程序段，会使程序过于复杂和庞大
C++采取的办法是:如果在执行一个函数过程中出现异常，可以不在本函数中立即处理，而是发出一个信息，传给它的上一级(即调用它的函数) ，它的上级捕捉到这个信息后进行处理
```



## 2.检测异常的三个步骤



```c++
检查(try) 抛出(throw) 捕捉(catch)
    try：代码块 try 块中的代码标识将被激活的特定异常。它后面通常跟着一个或多个 catch 块
    throw：当问题出现时 会抛出异常 通过thow关键字实现 throw 参数  //这个参数可以是任何有效的数据类型
    catch:捕捉异常  在您想要处理问题的地方，通过异常处理程序捕获异常
```

![image-20250702132114458](Day10.assets/image-20250702132114458.png) 





3.try...catch语法

```c++
try
{
    被检查（可能出现异常）的语句;
}
catch(异常处理的类型 变量名)//在括号中的单个类型或单个对象声明 被称作异常声明
{
    进行异常处理的语句
}

说明：
//1)catch 语句块必须紧跟着 try 语句块后面，中间不能有其它的代码。catch 捕获的参数可以是任何有效的数据类型
//2)如果异常声明的类型与被抛出的异常类型匹配 则选择这段处理代码来处理异常
//3)try 块引入一个局部域 在 try块内声明的变量不能在 try 块外被引用 包括在 catch 子句中
//4)花括号不能省略
```

##### 示例1：

单异常

```
try
{
	myDiv()
}
catch(int e)
{

}
```

​      

![image-20250922154751075](assets/image-20250922154751075.png) 



 

抛出字符类型试试？

 ![image-20250922155215831](assets/image-20250922155215831.png) 

```c++
注意：
1）当某条语句抛出异常时 跟在该语句后面的语句将被跳过 程序执行权被转交给处理异常的 catch 子句 
    如果没有 catch 子句能够处理该异常 则程序执行权又将被转交给 C++标准库中定义的函数 terminate() 
 	//这个函数通常已被定义了，以便立即结束当前的进程(process)，并显示一个出错信息   
 2）按类型捕捉 不允许隐式转换
```

  

##### 示例2 

多异常

类型正确 就可以捕捉

![image-20250922155527754](assets/image-20250922155527754.png) 

######   示例3：

```
如果没有匹配到  统一处理
catch(...)
{

}
```

![image-20250922155403549](assets/image-20250922155403549.png)  

   

   

##### 练习

给出三角形三边 求三角形面积 有a+b>c b+c>a a+c>b 才能构成三角形 
    设置异常处理 检查三边是否符合三角形标准 对不符合三角形条件的 输出警告信息 不予计算

```c++
假设在平面内,有一个三角形,边长分别为a、b、c三角形的面积S可由以下公式求得：
　　S=√p*(p-a)*(p-b)*(p-c)  //sqrt()--#include<cmath>
    
　　而公式里的p为半周长：
　　p=(a+b+c)/2
    海伦公式  
```



![image-20240923161655709](Day10.assets/image-20240923161655709.png) 





# 五、常对象和常成员函数--重点



```c++
const int a=10;

const int *p;
int const * p;
int *const p;
int const * const p;

const int &ref = a;

const Person p;

```



## 1.常成员函数的声明和定义

```c++
函数+const      
例如： int fun() const
注意：函数的声明与实现都要加const
```

### 示例：

什么是常成员函数

```c++
void show()const  //声明 实现都加const
```

![image-20250922164849356](assets/image-20250922164849356.png)     

 

 

## 2.常成员函数特点

```c++
不能修改成员变量值
```

![image-20250922163344420](assets/image-20250922163344420.png)     





## 3.常成员函数与普通成员函数可以并存

```c++
 构成函数重载（特殊） 默认调普通成员函数 
     //如果非要调用常成员函数 需要用常引用  --没必要
     // const Person & ref = p1;
     // ref.show();
```

### 示例：

![image-20250922163725012](assets/image-20250922163725012.png)      



 

## 4.常成员函数的调用及常对象

```c++
1)普通（非const）对象 可以调用普通成员函数 也可以调用常成员函数；
2)二者并存 默认调用普通成员函数
3)常对象 只能调用常成员函数  
```

### 示例：

![image-20250922164102046](assets/image-20250922164102046.png)   







## 6.mutable 使用  

```c++
修饰的成员变量可以被修改
例如：mutable int id;
```

### 示例：

![image-20250922164552110](assets/image-20250922164552110.png)     

 

## 7.常对象的构造及析构函数

```c++
1）常对象调用构造及析构函数
2）常对象有数据 必须显示定义构造函数
```

   





 ![image-20250702150956760](Day10.assets/image-20250702150956760.png) 



