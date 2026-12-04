

# 一、继承方式

![image-20250630160226189](assets/image-20250630160226189.png) 



#### 总结

```c++
1)父类中的私有private成员：无论何种方式继承 子类中都是私有级别
    继承允许子类复用父类的实现，但这种复用应该是“黑盒”式的。
    子类不需要知道父类的心脏（私有成员）是如何跳动的，它只需要知道父类提供的接口（公共和保护方法）如何用让心脏正常工作
    “代码复用”和“封装保护”之间取得的完美平衡
2)
public方式继承:父类中的成员在子类中保持原有的访问级别
protected方式继承：父类中的成员在子类中变为保护级别
private方式继承:父类中的成员在子类中都变为私有级别

//子类能否访问父类成员:看父类中成员的访问级别  私有成员被继承，但是不能被访问
//子类的子类能否访问子类成员：看继承方式
```

 





#### public 公有继承--了解

![image-20250919094959056](assets/image-20250919094959056.png)  



##### private 私有继承

![image-20250919095013955](assets/image-20250919095013955.png)  

  



#### ==默认的继承方式---重点==

```c++
//注意：如果定义派生类 没有指定继承方式  则默认的继承方式： private
class A
{

};
class B:A
{

}
```

![image-20250919095503173](assets/image-20250919095503173.png) 

#### 判断

![image-20250630163159157](assets/image-20250630163159157.png) 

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
   // protected:
    //void show(){}
};

int main()
{
    B b(10);
    b.show();//show 访问级别是protected  类外不能调用?
}


2、下面代码的输出 
class A
{
protected:
    int a;
public:
    A(int a):a(a){}
    void show(){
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
    b.dis();//访问级别是public  可以调用
}
```

# 二、多继承及单继承

c++支持从多个基类派生出一个新类

```c++
1、多继承：一个子类可以派生自多个父类 成为多继承
2、格式：
class 子类：继承方式 父类1,继承方式 父类2,继承方式 父类3 .....
{
子类自己的成员
};
```

## 1.与单继承类似 先构造基类 后构造派生类

##### 示例

 ![image-20250919101956743](assets/image-20250919101956743.png) 

![image-20250919102152403](assets/image-20250919102152403.png) 



## 2.多个直接基类构造函数调用顺序取决于派生时指定的多个基类的顺序

### 示例

###### 多继承 无参构造 

Stu:course

Baobao:name,age

Worker:salary

![image-20250919102407119](assets/image-20250919102407119.png)    

 





## 3.参数传递

### 示例：

有参构造 

   

![image-20250919103237584](assets/image-20250919103237584.png) 



 

### 练习：

设计一个圆类Circle 

​	数据成员：int r

   成员函数:计算圆面积

设计一个桌子类Table 

​	数据成员 高度  int h

再设计一个类圆桌类RoundTable( 从前两个类派生)    

​	数据成员color

​    成员函数:输出圆桌的面积 高度 颜色





![image-20240920113522855](Day9.assets/image-20240920113522855.png)  







# 三、==多重继承可能出现的问题及解决==--重点

C++的多继承是一个巨大的坑，因为稍微设计的不好就不出现菱形继承

## 1.菱形继承（钻石继承）

### 1.1 出现问题

如果一个派生类从多个基类派生 而这些基类又有一个共同的基类 则在该基类中声明的名字进行访问时 会有歧义(二义性)--重点

#### 解决

```c++
继承间接基类时 只保留一份
声明派生类时 指定继承方式前加 virtual  这种继承叫虚继承 继承时 virtual声明的基类叫虚基类
以 virtual 声明的基类 使得在继承间接共同基类时 只对共同的基类初始化一次
    格式：class 派生类名:virtual 继承方式 基类名
     class Stduent:virtual public Person
//注意：如果出现了菱形继承，尽量不要使用虚继承来解决问题，因为一定是类设计的不合理。
```



二义性:

![image-20250919105923328](assets/image-20250919105923328.png) 

 

 

  

#### 示例：

菱形继承出现问题（无构造函数演示） 

   ![image-20250919110343844](assets/image-20250919110343844.png)  

 

解决：

![image-20250919112355368](assets/image-20250919112355368.png)    



  



### 1.2 菱形继承的参数传递

 需要在最底层的派生类的初始化列表里对 虚基类进行初始化

##### 示例

直接基类 子类添加成员 有参构造函数 

 ![image-20250919113310734](assets/image-20250919113310734.png) 



#####  应用练习

```
设计一个虚基类Base 

含有数据：
	姓名 年龄 及相关成员函数（有参构造）

由它派生出一个领导类Leader 
	包含：职务 部门 相关成员函数（有参构造）

再由Base派生出一个工程师类Engineer
 包含：职称 专业 相关成员函数（有参构造）

然后由Leader及Engineer派生出Boss类

成员函数:（有参构造及show显示级别信息）

​         Base
	Leader    Engineer
​         Boss
```





```c++
#include <iostream>
#include<string>
using namespace std;

class Base
{
public:
    Base(string name,int age):name(name),age(age){}
protected:
    string name;
    int age;
};

class Leader:virtual public Base
{
public:
    Leader(string duty,string department,string name,int age):Base(name,age),duty(duty),department(department){}
protected:
    string duty;//职务
    string department;//部门
};

class Engineer:virtual public Base
{
public:
    Engineer(string title,string major,string name,int age):Base(name,age),title(title),major(major){}
protected:
    string title;//职称
    string major;//职业
};

class Boss:public Leader,public Engineer
{
public:
    Boss(string title,string major,string name,int age,string duty,string department): Base(name,age),\
        Leader(duty,department,name,age),Engineer(title,major,name,age){}

    void show()
    {
        cout<<"姓名:"<<name<<"  年龄:"<<age<<endl;
        cout<<" 职务:"<<duty<<" 部门:"<<department<<"  职称:"<<title<<"  专业:"<<major<<endl;
    }

};

int main()
{
    Boss b("初级工程师","计算机","小灰灰",20,"研发工程师","研发部");
    b.show();
    return 0;
}
```

 



## 2.菱形继承各个类大小

##### 示例

![image-20250919141327399](assets/image-20250919141327399.png) 

 

 

 

 

## 3. 虚基类总结

```C++
1. 虚基类就是为了解决C++的菱形继承问题
2. 解决菱形继承问题：虚继承，以virtual声明的基类，称为虚基类，使得在继承间接共同基类时 只对共同的基类初始化一次
3. 虚基类需要在最底层的派生类的初始化列表里对虚基类进行初始化
4. 如果出现了菱形继承，尽量不要使用虚继承来解决问题，因为一定是类设计的不合理。
```



**了解知识：**

```c++
1）每个虚继承的子类都有一个虚基类指针（占用一个指针的存储空间，4字节）和虚基类表（不占用类对象的存储空间）；
2）当虚继承的子类被当做父类继承时，虚基类指针也会被继承。

实际上，vbptr指的是虚基类表指针（virtual base table pointer），该指针指向了一个虚基类表（virtual table），虚表中记录了虚基类与本类的偏移地址；通过偏移地址，这样就找到了虚基类成员。

3）虚基类表存储的是虚基类相对直接继承类的偏移
```



## **练习题**

1.下列虚基类的声明中，正确的是（ D  ）

```c++
A. class virtual B: public A

B. virtual class B :public A

C. class B: public A virtual

D. class B: virtual public A
```



 



2、下面代码的输出为：

```c++
#include <iostream>
#include<string>
using namespace std;

class A
{
protected:
    int money;//
public:
    A(int money):money(money)
    {
        cout<<"a create"<<endl;
    }
};
class B : public A
{
private:
    int num;
public:
    
    B(int money,int n):A(money),num(n)
    {
        cout<<"b create"<<endl;
        cout<<"b "<<num<<endl;
        cout<<"b: "<<this->money<<endl;
    }
};

class C : public A
{
public:
   
    C(int money):A(money)
    {
        cout<<"c create"<<endl;
        cout<<"c: "<<this->money<<endl;
    }
};
class D : public B,public C
{
public:
  
    D(int m):B(m-1,10),C(m+1)
    {
        cout<<"D create"<<endl;
        cout<<B::money<<endl;
    }
};
int main()
{
    D d(2);//
    return 0;
}

```

  

![image-20250919144229293](assets/image-20250919144229293.png) 



## 笔试题

下列代码输出

```C++
#include <iostream>
#include<string>
using namespace std;

class Base
{
protected:
   int m_a;
public:
  Base(int a):m_a(a)
  {
      cout<<"Base 构造"<<endl;
      cout<<"m_a"<<m_a<<endl;//1
  }
};
class Derived:public Base
{
   int m_b;
   int m_c;
public:

 //1）调用父类Base构造函数a的值1  2)列表初始化顺序取决于声明的顺序 m_b(m_a+m_c) m_c是随机值 m_b是随机值  3）初始化m_c(10)

    Derived(int a,int c):m_c(c),Base(a),m_b(m_a+m_c)
    {
        cout<<m_b<<" "<<m_c<<" "<<m_a <<endl;//m_b 随机值  m_c 10  m_a 1
    }
};
int main()
{
    Derived a1(1,10);
}
```

 









# 四、==多态==重点



```c++
复习：
继承是面向对象程序设计实现软件重用的重要方法。程序员可以在已有基类的基础上定义新的派生类。
• 派生类对基类成员的访问由继承方式和成员性质决定。
• 创建派生类对象时，先调用基类构造函数初始化派生类中的基类成员。调用析构函数的次序和调用构造函数的次序相反。
• C++提供虚继承机制，防止类继承关系中成员访问的二义性。
• 多继承提供了软件重用的强大功能，也增加了程序的复杂性。
```



```c
子类拥有父类大部分成员变量和成员函数 子类可以有父类没有属性和行为
1）子类就是一种特殊的父类
2）子类对象可以当作父类对象使用
```



## 1.父类指针或引用可以指向子类对象 调用父类原型相同的函数



#### 示例

```
Person：
public:
	void introduce(){}
```

![image-20250919145746505](assets/image-20250919145746505.png) 

​    ![image-20250919150034894](assets/image-20250919150034894.png) 

![image-20250919151128253](assets/image-20250919151128253.png) 



#### 思考：

如何调用子类中原型相同的函数？

 virtual

父类引用或指针指向子类对象 调用子类函数 

 ![image-20250919150339709](assets/image-20250919150339709.png)   



  



## 2.虚函数

### 2.1 定义

```c++
c++中声明成员函数时前边加关键字virtual，这个函数就是虚函数：
在基类用 virtual声明成员函数为虚函数 在类外定义虚函数时，不必再加virtual  
    
说明：
 //不能将类外的普通函数声明为虚函数
```

### 2.2 作用：

```c++
C++的虚函数主要作用是实现多态
            • 父类中提供虚函数的实现。
            • 子类可以重写父类的虚函数实现子类的特殊化。
            //注意：子类继承过来的 父类的虚函数 在子类中也是虚函数
```



## 3.重写 

```c
重写（Overriding） 是指在派生类中重新实现基类中的虚函数，以改变该函数的行为。这是实现多态的一个重要特性
```



#### 重写的条件

```c++
1)子类中定义与父类中原型相同的函数(函数同名，同返回值类型，同参数列表的函数) //也叫签名一致
2)父类中的函数必须被声明为虚函数（使用virtual关键字) 子类中的virtual可以省略
3)重写只发生在父子类之间
```

##### 示例

![image-20250919150941482](assets/image-20250919150941482.png)  

  



#### 父类中的被重写的函数在子类中还能找到吗？


```c++
1）父类中被重写的函数依然会继承给子类
2)默认情况下 子类中重写的函数将隐藏父类中的函数 
3)通过作用域限定符::重写的函数 可以访问到父类中被隐藏的函数  父类名::相同函数
```

![image-20250919150535466](assets/image-20250919150535466.png)         

 



## 4.多态

父类指针或引用指向子类对象 调用子类中重写的函数

```c++
多态: 多态就是多种形态  
1. 在C++面向对象编程中，它指的是同一个操作（比如调用一个成员函数）作用于不同的对象，可以产生不同的行为（即执行不同的代码）。
简单来说，就是用同一个接口，实现不同的功能。
    
	比如买票这个行为，当普通人买票时，是全价买票；学生买票时，是半价买票；军人买票时是优先买票。
    
    对象: 学生、普通人、军人
    行为:买票       
2. 支付宝扫红包，新用户扫码红包大，老用用户扫码红包小
    对象：新用户(rand%99)、老用户(rand()%5)
    行为：扫码
```



### 应用示例

Person类再派生一个类:Worker，teacher:

int introduce(){}

plateForm(父类指针/引用)

  ![image-20250919154424319](assets/image-20250919154424319.png)   

![image-20250919154522492](assets/image-20250919154522492.png) 

 

  

### 多态总结：

```c++
多态是指在一般类(父类)中定义的属性或行为，被特殊类（子类）继承之后，可以具有不同的数据类型或表现出不同的行为。
        这使得同一个属性或行为在一般类及其各个特殊类中具有不同的语义。
    理解：
    //父类指针或引用指向父类对象时就使用父类的成员（包括成员函数和成员变量），指向子类对象时就使用子类的成员。
    //父类指针或引用可以按照父类的方式来做事，也可以按照子类的方式来做事，它有多种形态，或者说有多种表现方式，我们将这种现象称为多态。
```





### 笔试题：

1）

```c++
如果函数在基类中被声明为virtual，则函数在其派生类中（A）
A. 都是虚函数
B. 只有被重新声明时才是虚函数
C. 只有被重新声明为virtual时才是虚函数
D. 都不是虚函数   
```

2)
读程序回答问题  

```c++
class A
{
public:
    virtual void func1( )//
    { }

    void func2( ) //不是虚函数 
    { }
};

class B:public A
{
public:
    void func1( )//是虚函数
    {
        cout<<"class B func 1"<<end1;
    }

    virtual void func2( )  //是虚函数
    {
        cout<<"class B func 2"<<end1;
    }
};


下面正确的叙述是  C  
A.  A::func2( )和B::func1( )都是虚函数
B.  A::func2( )和B::func1( )都不是虚函数  
C.  B::func1( )是虚函数，而A::func2( )不是虚函数
D.  B::func1( )不是虚函数，而A::func2( )是虚函数
```

3)

```c++
在派生类中重新定义虚函数时，除了（D）方面都必须与基类中相应的虚函数保持一致。
A、参数个数  B、参数类型  C、函数名   D、函数体
 
```



### 练习

```c++
基类: Person类   //人类 （全票）
派生类:Student类 //学生类 （半票）
派生类：Trainman类 //列车员类 （八折）
动作：买票动作 buyTicket（被重写）
    
定义全局函数void  saleWindow(Person &)显示不能类型人买票的折扣   
main中 实例化Student Trainmain类对象，并调用函数（售票） saleWindow(Person &) 
```



```c++
#include <iostream>

using namespace std;


class Person
{
public:
    virtual void buyTicket()
    {
        cout<<"全票"<<endl;
    }
};
class Student : public Person
{
public:
    void buyTicket()
    {
        cout<<"半价"<<endl;
    }
};
class Trainman : public Person
{
public:
    void buyTicket()
    {
        cout<<"八价"<<endl;
    }
};

void saleWindow(Person &ref)
{
    ref.buyTicket();
}
int main()
{
    
    Student stu;
    
    Trainman tri;
    
    saleWindow(stu);
    saleWindow(tri);
    
    return 0;
}
```



### 练习

发声游戏

![image-20250919134136613](assets/image-20250919134136613.png) 



如：有一个游戏，玩家可以选择动物，然后让他们发出叫声。 
那么，在设计游戏框架时，可以设计发出声音的函数为say，但是，
该函数的具体实现无法确定（因为，设计者无法提前知道用户会选择哪种动物）

玩家类            动物类

player             Animal      virtual void say(){}--发出声音

​                       dog cat  chicken    重写say 发出不同声音

提示：



![image-20250919134233755](assets/image-20250919134233755.png) 



```c++
#include <iostream>
#include<ctime>
#include<cstdlib>
using namespace std;

class Animal
{
public:
    virtual void say(){}
};

class Cat:public Animal
{
public:
    void say()
    {
       
    }
};

class Dog:public Animal
{
public:
    void say()
    {
       
    }
};

class Player
{
public:

    Player()
    {
        srand(time(NULL));
    }

    void display(Animal *x)
    {
        //操作行为
        x->say();
    }

    void start()
    {
        Animal *p = NULL;
        int ret = rand()%2;
        switch(ret)
        {
        case 0:
            p = new Cat;
            break;
        case 1:
            p = new Dog;
            break;
        }
        display(p);
    }
};

int main()
{
    Player p;
    p.start();
}
```

 



## 5.多态存在2个条件 

```c++
1)重写
2)父类指针或引用指向子类对象 通过父类指针或引用调用子类重写的函数
//父类的指针或引用可以指向自己的所有派生类对象 
```



### 笔试题

```c++
class Base
{
public:
    Base() {cout << "Base constructor" << endl;}
    ~Base() {cout << "Base destructor" << endl;}
    virtual void f(void) {cout << "Base::f" << endl;}
    virtual void g(void) {cout << "Base::g" << endl;}
    virtual void h(void) {cout << "Base::h" << endl;}
};

class Derived : public Base
{
public:
    Derived(){ cout << "Derived constructor" << endl;}
    ~Derived() {cout << "Derived destructor" << endl;}
    virtual void f() {cout << "Derived::f" << endl;}
    virtual void g1() {cout << "Derived::g1" << endl;}
    virtual void h1() {cout << "Derived::h1" << endl;}
};
int main()
{
    Base *b;
    Derived *d;

    b = new Derived;

    //多态条件
    //1)重写
        //1)继承  2)父子类中有原型相同的函数 函数体不同 3）父类中原型相同的函数是虚函数  
    	
    //2)父类指针或引用指向子类对象 调用重写函数
    
    b->f();//重写 调用子类函数
    b->g();//子类中没有原型相同的函数 不构成重写 也就不够成多态 编译器根据b的类型调用函数 调用父类函数
    b->h();//不够成多态 编译器根据b的类型调用函数 调用父类函数
    b = NULL;
    return 0;
}
```

  

### 注意

```c++
如果父类中有了虚函数，子类并没有重写父类的虚函数，那么这样的代码是毫无意义的
如果子类不重写父类虚函数，那么没有用到多态带来的好处 ，而且内部结构还变得更为复杂
```
