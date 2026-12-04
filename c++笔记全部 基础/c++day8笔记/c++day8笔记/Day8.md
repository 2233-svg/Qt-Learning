# 一、设计模式

## 1.什么是设计模式?

![image-20240104143159000](Day8.assets/image-20240104143159000.png) 

​                                                                        模式之父

```c++
先来认识一个人——Christopher Alexander（克里斯托弗.亚历山大），哈佛大学建筑学博士、美国加州大学伯克利分校建筑学教授、加州大学伯克利分校环境结构研究所所长、美国艺术和科学院院士……头衔真多
在Christopher Alexander的另一部经典著作《建筑的永恒之道》中，他给出了关于模式的定义：
简单用一句话表示：模式是在特定环境下人们解决某类重复出现问题的一套成功或有效的解决方案
```



![image-20240104144037529](Day8.assets/image-20240104144037529.png) 

```c++
GoF（Gang of Four）是指设计模式的四位作者，他们在《设计模式：可复用面向对象软件的基础》一书中介绍了23种常见的设计模式

软件模式是将模式的一般概念应用于软件开发领域，是软件开发的总体指导思路和参照样板。软件模式并非仅局限于设计模式，还包括：架构模式、分析模式和过程模式等。
软件模式与具体应用领域无关.
```

总结：

```c++
设计模式(Design Pattern)是一套被反复使用、多数人知晓的、经过分类编目的、代码设计经验的总结，使用设计模式是为了可重用代码、让代码更容易被他人理解并且保证代码可靠性。
```



## 2.==设计模式之单例模式== --重点

##### 课后自己看看 (工厂模式)

单例模式是一种常用的软件设计模式。单例模式：就是只有一个示例 从而方便对实例个数的控制并节约系统资源

```c++
单例模式（Singleton Pattern）是一个比较简单的模式，确保某一个类只有一个实例，而且自行实例化并向整个系统提供这个实例。 
```



### 2.1 单例模式的作用与目的

```c++
 作用：保证了一个类仅有一个实例，并提供了一个访问它的全局访问点
 目的：为了保证类的实例对象只有一个（类外不能实例化对象）
 关键： 构造函数 拷贝构造函数私有化
```



### 2.2 实现方法

```c++
1.私有构造函数拷贝构造函数  //不让类的外部创建对象
2.静态类指针    //用来示例化对象(new)
3.静态成员函数返回类指针  //返回类对象地址
```



#### 单文件实现

多个函数返回静态对象 地址相同

world 

```c++
class oneWorld
{

public:
    static oneWorld * getA();
private:
    oneWorld();
    oneWorld(const oneWorld&other);
    static oneWorld *pa;
};

class oneWorld
{

public:
    static oneWorld * getA();
    int getB();
private:
    oneWorld();
    oneWorld(const oneWorld&other);
    static oneWorld *pa;
    int b;
};
```



##### 1）私有构造函数拷贝构造函数  //不让类的外部创建对象

![image-20250918100307179](assets/image-20250918100307179.png) 

##### 2）静态类指针    //用来示例化对象(new)

![image-20250918100317216](assets/image-20250918100317216.png) 

##### 3）静态成员函数返回类指针  //返回类对象地址

![image-20250918100330070](assets/image-20250918100330070.png) 

![image-20250918103933338](assets/image-20250918103933338.png) 

 

##### 份文件实现 

![image-20250918104901125](assets/image-20250918104901125.png) 



###### 应用

全局对象

![image-20250918105900053](assets/image-20250918105900053.png)     



#### 单例模式的实现需要三个必要的条件

```c++
	1. 单例类的构造函数必须是私有的
	2. 单例类通过一个私有的静态变量来存储其唯一示例。
	3. 单例类通过提供一个公开的静态成员函数，使得外部使用者可以访问类的唯一实例。
	//注意： 因为单例类的构造函数是私有的，所以单例类不能被继承。
```





### 2.2 单例的创建方式有两种：

```c++
懒汉式：第一次用到类实例才会去实例化  用户调用方法的时候创建对象 
    优点：只有在需要时才创建示例。使用双重检查锁定，减少锁的开销。
    缺点：实现稍复杂，需要处理多线程同步
饿汉式实现：单例类定义的时候就初始化 当程序启动后一定会用到此类对象
    	优点实现简单，线程安全。缺点如果单例示例未被使用，会造成资源浪费。
我们选择饿汉模式
```

#### 2.2.1 饿汉式（适合多线程）

![image-20250918110858112](assets/image-20250918110858112.png)    



  

 

#### 2.2.2 懒汉式

![image-20250918110906576](assets/image-20250918110906576.png)     

  





### 2.3  适用场景 --了解

```c++
单例模式只允许创建一个对象，因此节省内存，加快对象访问速度，因此对象需要被公用的场合适合使用，如多个模块使用同一个数据源连接对象等等。如： 
1.需要频繁示例化然后销毁的对象。 
2.创建对象时耗时过多或者耗资源过多，但又经常用到的对象。 
3.频繁访问数据库或文件的对象。
    
    应用场景:
- 1. 直接替换任意的全局对象(变量)
- 2. 配置文件
- 3. 设备管理器，系统中可能有多个设备，但是只有一个设备管理器，用于管理设备驱动; 
- 5. 数据池，用来缓存数据的数据结构，需要在一处写，多处读取或者多处写，多处读取;
```



### 2.4  线程安全问题（单例模式）

```
饿汉模式不需要用锁，就可以实现线程安全。原因在于，在程序运行时就定义了对象，并对其初始化。之后，不管哪个线程调用成员函数，都只不过是返回一个对象的指针而已
```

##### ”懒汉式“ 

```c++
懒汉模式加载快执行慢，有线程安全问题
当多个线程同时调用该方法时（静态成员函数），会出现对象不唯一的问题。 
判断是否为空以及创建一个新的对象并非原子操作。若用多线程来操作可能会同时创建多个新的对象，需要加锁
```

##### 线程安全问题解决

方法

```c++
双重锁
static oneWorld * getPone()
{
    if(NULL == pOne)
    {
        //第一重判断，如果已经创建示例则不再执行后续加锁解锁的过程
        mutex.lock();//在检测示例是否为空之前首先加锁，保证同时只有一个线程可以执行
        //当创建完成后解锁，其他线程此时获得锁，再判断的时候已经创建示例，
        //则不会再创建，保证了多线程中的安全性
        if(NULL== pOne)//第二重判断，没有创建示例则执行创建示例的过程，否则不执行
        {
       		 p = new oneWorld;
        }
        mutex.unlock();
    }
	return pOne;
}
```

##### 示例

#####   ![image-20250918113923966](assets/image-20250918113923966.png) 





### 2.6 单例模式内存释放问题

直接加析构 会死循环  因为静态指针是自身类型

```c++
#include <iostream>

using namespace std;

class oneWorld
{
public:
    static oneWorld * getPone()
    {
        if(NULL==pOne)
        {
            pOne = new oneWorld;

        }
        return pOne;
    }
    ~oneWorld()
    {
        cout<<"shifang"<<endl;
        delete pOne;
    }
private:
    static oneWorld *pOne;//静态成员变量 类外初始化
    oneWorld(){}
    oneWorld(const oneWorld &other){}
};

oneWorld * oneWorld::pOne=NULL;//初始化
int main()
{
   oneWorld *tmp1 = oneWorld::getPone();
   oneWorld *tmp2 = oneWorld::getPone();

   delete tmp2;
    return 0;
}
```



```c++
//1）一般一个单例对象占用的内存很少，就算不释放内存也没关系
//2）重新定义一个嵌套类AutoRelease，借助该类的析构函数来完成

#include <iostream>
using namespace std;

class oneWorld
{
public:
    static oneWorld * getPone()
    {
        if(NULL==pOne)
        {
            pOne = new  oneWorld;
        }
        return pOne;
    }

    class AutoRelease//功能  析构单例对象
    {
    public:
        ~AutoRelease()
        {

            if(pOne!=NULL)//这个判断 避免了重复释放
            {
                cout<<"释放了呀"<<endl;
                delete pOne;
                pOne = NULL;
            }
        }
    };

private:

    static oneWorld *pOne;//静态成员变量 类外初始化
    static AutoRelease ar; //main 函数结束，AutoRelease 对象 ar 被销毁，其析构函数 ~AutoRelease()执行并释放了单例示例 p 的内存  static：文件结束 自动释放
   oneWorld(){}
   oneWorld(const oneWorld &other){}
};

oneWorld * oneWorld::pOne=NULL;//初始化
oneWorld::AutoRelease    oneWorld::ar;//////注意！！！！

int main()
{
   oneWorld *tmp1 = oneWorld::getPone();
   delete tmp1;
   return 0;
}
```





### 面向对象编程（OOP）三大特性

##### 封装（数据抽象）、继承和多态（动态绑定）



# 二、类继承 Inherit

### 什么是继承？

```c++
当创建一个类时，不需要重新编写新的数据成员和成员函数，只需指定新建的类继承了一个已有的类的成员即可。
已有的类称为基类或父类，新建的类称为派生类或子类。
一个子类可以有多个父类，它继承了多个父类的特性。
继承可以实现面向对象代码重用，继承也是实现多态的必要语法
```

![image-20250918135247895](assets/image-20250918135247895.png) 



## 1.类之间关系

```c++
has-A 包含关系 一个类包含另一个类的对象作为其成员变量，也就是 “拥有” 的关系
uses-A 是一个类部分使用另一个类，通过类之间成员函数的相互联系，比如定义友元或者进行对象参数传递来实现。一个类在其成员函数里使用另一个类的对象，但并不拥有该对象
is-A 机制为"继承"  //重点
```

## 2.==继承的概念==

```c++
1)继承(inheritance)机制是面向对象程序设计  使代码可以复用的最重要的手段，它允许程序员在保持原有类特性的基础上进行扩展，增加功能，这样产生新的类，称派生类(子类)。原有的类是基类（父类）
2)继承呈现了面向对象程序设计的层次结构，体现了由简单到复杂的认知过程。继承是类设计层次的复用
```



## 3.继承定义 

```c++
class 子类名:继承方式(public/private/protected) 父类名
{
子类添加成员
};
```



### 示例：

```
Person
    name age
Worker 
    salary

Worker w;
```

子类实例化   父类大小？ 子类大小？ 

子类成员内存空间分析 

   ![image-20250918144451837](assets/image-20250918144451837.png) 

 



## 4.构造函数调用

### 示例：无参构造

```c
先创建父类 后创建子类
当父类没有定义构造函数 则调用父类默认构造函数
```

上边例子 添加无参构造

  ![image-20250918144749307](assets/image-20250918144749307.png)   





### 示例：有参构造

```c
继承中 如果父类构造函数有参 子类中构造函数初始化列表必须显示调用父类有参构造函数
注意：初始化顺序：先初始化父类 后初始化自己成员   （用逗号分隔）
//父类中的成员变量，无论子类有没有访问权限，都只能通过父类构造函数对其初始化
```

添加有参构造 子类添加show函数显示

注意：父类中成员访问级别 protected

 ![image-20250918150252234](assets/image-20250918150252234.png) 

​    



   

### 练习：

父类：Person类
定义构造函数 通过参数列表形式初始化成员
数据：
	string name;
	int age;

子类： Student类
定义构造函数 通过参数列表形式初始化父类及子类成员
成员函数

​	show()  显示数据-：姓名 年龄 工作
数据：
​	string work；

```c++
#include <iostream>
#include<string>
using namespace std;

class Person
{
public:
    Person(string name,int age):name(name),age(age)
    {
        cout<<"父类构造"<<endl;
    }
    //类内及子类可以访问
protected:
    string name;
    int age;
};

class Stu:public Person
{
public:
    Stu(string work,string name,int age):Person(name,age),work(work)
    {
        cout<<"子类构造"<<endl;
    }
    void show()
    {
        cout<<"姓名:"<<name<<"  年龄:"<<age<<" 工作:"<<work<<endl;
    }
private:
    string work;
};

int main()
{
    Stu s("学习","小灰灰",20);//
    s.show();
    return 0;
}
```





## 5.思考 父类中定义同名成员变量?

继承时的重定义（遮蔽问题）

```c++
如果派生类中的成员（包括成员变量和成员函数）和基类中的成员重名，那么就会遮蔽从基类继承过来的成员。
    所谓遮蔽，就是在派生类中使用该成员（包括在定义派生类时使用，也包括通过派生类对象访问该成员）时，实际上使用的是派生类新增的成员，而不是从基类继承来的
```

### 1)继承中的同名成员变量

```c++
1)当子类中成员与父类中成员同名时 子类依然从父类继承同名成员
2)同名成员存在在内存的不同位置
3)在子类中可以通过作用域限定符::同名成员 进行区分  类名::同名成员
```

子类添加同名salary成员 show中访问

#### 示例：

父类中同名成员被隐藏



#### 示例

子类可以访问父类中同名成员 

父类名::同名成员

![image-20250918152357623](assets/image-20250918152357623.png)  

 

  

 

 



### 2)继承中的同名函数

```c
不构成重载：重载条件1）参数列表不同  2）重载不能发生在继承关系中 必须在同一个作用域（同一个类）
子类中定义了一个与父类中同名的函数 不构造重载  而是隐藏了父类中的函数
 调用：类名::父类同名函数
```

 父类添加show

   ![image-20250918154235397](assets/image-20250918154235397.png) 

![image-20250918154412613](assets/image-20250918154412613.png)  

 

#### 例题

```c++
#include <iostream>
using namespace std;

class Base
{
public:
    void func();
    void func(int);
};
void Base::func(){ cout<<"Base::func()"<<endl; }
void Base::func(int a){ cout<<"Base::func(int)"<<endl; }


class Derived: public Base
{
public:
    void func(char *);
    void func(bool);
};
void Derived::func(char *str){ cout<<"Derived::func(char *)"<<endl; }
void Derived::func(bool is){ cout<<"Derived::func(bool)"<<endl; }


int main()
{
    Derived d;
    d.func("c.biancheng.net");//"Derived::func(char *)
    d.func(true);//Derived::func(bool)
    d.func();//错误 Base::func()
    d.func(10);//Derived::func(bool)
    d.Base::func();//Base::func()
    d.Base::func(100);//Base::func(int)
    return 0;
}


//1）Base 类的func()、func(int)和 Derived 类的func(char *)、func(bool)四个成员函数的名字相同，参数列表不同，Derive 类的 func 遮蔽了 Base 类的 func，
// d.func();  找子类的func  没有匹配的函数，所以调用失败。
//2）Base 类的两个 func 构成重载，而 Derive 类的两个 func 构成另外的重载。
```



## 6.关于继承：--了解

一个派生类继承基类的大部分 除了：

```c++
1）构造函数 （包括拷贝构造）
2)析构函数
3）赋值运算符重载函数
4)友元函数(friend关系针对类的 不能被继承)
//父类中的私有成员没有被继承（不能直接访问和修改） 但在子类对象中 是存在的
```



## 7.继承在软件开发中的意义

```c++
面向对象技术  强调软件的可重用性  C++语言提供了类的继承机制，解决了软件重用问题
继承优势：    
1. 代码重用：
    通过继承，子类可以继承父类的属性和方法，无需重新编写相同的代码，从而实现代码的重用。这可以提高开发效率，减少代码量，降低开发成本。
2. 扩展功能：
    子类可以在继承基础上进行扩展，添加新的属性和方法，从而使得类的功能更加丰富和灵活。这样，可以在不修改父类的情况下，为子类添加新的功能。
3. 可维护性：
    继承可以提高代码的可维护性。当需要修改某个功能时，只需在父类中进行修改，所有的子类都会自动继承这个修改，从而减少了修改代码的工作量。
4. 多态性：
    继承是实现多态性的基础。通过父类的指针或引用指向子类的对象，可以在运行时根据实际对象的类型调用相应的方法，从而实现多态性，增加了程序的灵活性和扩展性。
5. 抽象和封装：
    继承可以帮助设计抽象和封装的类层次结构。通过将共性的属性和方法放在父类中，子类只需专注于实现自己特有的功能，从而更好地实现了面向对象的设计原则。    
```



## 8.总结

```c++
子类拥有父类大部分成员变量和成员函数 子类可以有父类没有属性和行为
1）子类就是一种特殊的父类
2）子类对象可以当作父类对象使用
```









## 9.构造函数析构函数调用顺序

### 没有继承

```
 先实例化 先构造 后实例化 后构造  析构与构造顺序相反
```

![image-20250918160453816](assets/image-20250918160453816.png)     



### 有继承

```c
实例化子类对象时 先构造父类 后构造子类 析构与构造顺序相反
```

![image-20250918160816497](assets/image-20250918160816497.png)  

  



### 笔试题

```c++
设已经有A,B,C,D 4个类的定义，程序中A,B,C,D析构函数调用顺序为

C c;
int main()
{
    A *pa = new A();
    B b;
    static D d;
    delete pa;
}
//ABDC 3


   
#include<iostream>
using namespace std;

class A
{
public:
    A()
    {
        cout<<"A 构造"<<endl;
    }
    ~A()
    {
        cout<<"A 析构"<<endl;
    }
};

class B
{
public:
    B()
    {
        cout<<"B 构造"<<endl;
    }
    ~B()
    {
        cout<<"B 析构"<<endl;
    }
};

class C
{
public:
    C()
    {
        cout<<"C 构造"<<endl;
    }
    ~C()
    {
        cout<<"C 析构"<<endl;
    }
};


class D
{
public:
    D()
    {
        cout<<"D 构造"<<endl;
    }
    ~D()
    {
        cout<<"D 析构"<<endl;
    }
};


C c;
int main()
{
    A *pa = new A();
    B b;
    static D d;
    delete pa;
}



/*
创建 C A B D
删除（析构） A B D C

局部变量A 是通过 new 从系统的堆空间中分配的，程序运行结束之后，系统是不会自动回收分配给它的空间的，需要程序员手动调用 delete 来释放。
局部变量 B 对象的空间来自于系统的栈空间，在该函数执行结束就会由系统自动通过调用析构方法将其空间释放。
之所以是 先 A 后 B 是因为B 是在函数执行到 结尾 "}" 的时候才调用析构函数， 而语句 delete a  位于函数结尾 "}" 之前。

全局对象c的构造函数将在main函数之前运行 析构在main函数之后运行。
函数内部的static对象的构造函数将在第一次调用该函数（main函数）时 因为所有对象的析构顺序和构造顺序相反，
即全局对象在函数内部的static对象前构造，在其后面析构
*/
```



### 练习

先设计一个Point类 包含：

Point类:

​    x，y(坐标)  --基类

 1. 由Point类派生出一个Circle类 

    circle类：
    
    ​                           1）增加数据成员r(半径)    //r=sqrt(x\**x+y*\*y)

​								  2）Circle类定义函数计算面积

2. 由Circle类为直接基类派生出一个Cylinder（圆柱体）类  

   Cylinder（圆柱体）类  

​									1）再增加成员h(高)

​									2）Cylinder（圆柱体）类定义函数计算体积

 3.实例化圆柱体类对象   计算圆柱体体积:底面积*高

main:

Cylinder cy(x坐标,y坐标,高);

cy.calArea();

```c++
提示：
圆心坐标(a, b)和半径r  假设圆心坐标(0,0)
圆的标准方程(x−a)^2 +(y−b)^2 =r^2    x^2+y^2=r^2     -->r=sqrt(x*x+y*y);//#include<cmath>  sqrt 开方

```





### 实现

```c
#include <iostream>
#include<cmath>
using namespace std;

class Point
{
public:
    Point(int x,int y):x(x),y(y){}
  protected:
    int x,y;
};

class Circle:public Point
{
public:
    Circle(int x,int y):Point(x,y)
    {
        r = sqrt(x*x+y*y);
    }
   double calArea()
    {
        return 3.14*r*r;
    }
private:
    double r;
};

class Cylinder:public Circle
{
public:
    Cylinder(int x,int y,double height):Circle(x,y),height(height){}
    void calV()
    {
        double s=calArea();
        cout<<s*height<<endl;
    }
  private:
    double height;
};
int main()
{
    Cylinder cy(3,4,2);
    cy.calV();
    
    return 0;
}
```



```c++
1、下面示例代码有没有问题
#include <iostream>

using namespace std;

class A
{
protected:
    int a;
public:
    A(int a):a(a){}
    void show()
    {
        cout<<a<<endl;
    }
};

class B : protected A 
{
public:
  
    B(int a):A(a){}
};

int main()
{
    B b(10);
    b.show();//
}


2、下面代码的输出 
class A
{
protected:
    int a;
public:
    A(int a):a(a){}
    void show()
    {
        cout<<a<<endl;
    }};
class B : protected A
{
public:
    B(int a):A(a){}
    void dis(){
        show();
    }
};
int main()
{
    B b(10);
    b.dis();
}
```
