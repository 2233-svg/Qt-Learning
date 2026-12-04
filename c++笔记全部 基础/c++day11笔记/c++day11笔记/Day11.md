



# 一、模板 



简述：
    c++ 语言的核心优势之一就是便于软件代码的重用。两个方面体现：
    1.面向对象思想（继承、多态）
    2.泛型程序设计（模板、STL标准模板库、QT库）
     

```c++
泛型编程：编写与类型无关的通用代码，是代码复用的一种手段。  
//独立于任何特定类型的方式编写代码。编写的代码不依赖于具体的类型    
```



```c++
   		C++提供两种模板机制：函数模板、类模板 
        实例化化的函数模板称为模板函数；实例化的类模板称为模板类 
        //注意：模板的声明和实现必须在同一个文件中，所以模板只有.h文件，模板不可能事先编译成库。
```

## 1.函数模板

为什么用？

函数重载的缺点

```c++
使用函数重载虽然可以实现，但是有一下几个不好的地方：
1.重载的函数仅仅是类型不同，代码复用率比较低，只要有新类型出现时，就需要用户自己增加对应的函数
2.代码的可维护性比较低，一个出错可能所有的重载均出错
```

解决：

```c++
给编译器一个模板，然后将类型当做参数，传递给模板，得到对应的函数
```

![image-20250310095810222](assets/image-20250310095810222.png) 

### 1.1 函数模板定义  

 函数模板定义形式 

```c++
3.函数模板是 C++ 的一种泛型编程（Generic Programming）机制，它允许我们定义一个通用的函数，可以适用于 不同的数据类型，而无需为每种类型单独编写重复的代码
说明：
    1）函数模板是对对函数重载的再简化
    2）只适用于函数体相同 参数个数相同 类型不同的情况
    3)编译器在编译时根据调用类型实例化具体的函数
    
    template<类型形式参数表> 

    //例如：
    template <typename T>
    
 解释：

（1） template 告诉编译器 开始声明模版   typename 定义虚拟类型
（2）<>里面是模板的参数列表 函数模板的参数是类型参数 其类型可以为typename或class（二者没有区别）
（3）模板形参在模板中作为参数类型使用，可以作为函数的形参、返回值、和函数局部变量。当模板被实例化时（编译时），实际的内置或用户定义类型将替换模板的类型参数。//声明T为虚拟类型 T是类型名 在调用时会被实际类型替换。     
（4）类型的替换过程 称为为模板实例化，实例化的函数模板称为模板函数
（5）作用域限于模板范围内 
```

### 1.2 基本使用

```c++
函数模板可以像普通函数一样被调用
再调用者看来，函数模板的类型参数像是一种通用数据类型
```



#### 1.2.1  自动推导

```c++
#include <iostream>
using namespace std;

template<typename T> //函数模板

void showData(T x)//模板函数
{
    cout<<x<<endl;
}
int main()
{
    int a;
    double ch;
    showData(a);//a 是 int 类型，编译器自动推导 T = int，生成 showData<int>(int x)
    showData(ch);
    return 0;
}
```

![image-20250923102304447](assets/image-20250923102304447.png)  



##### 练习

声明虚拟类型  实现交换数据

交换两个int类型数据 

也可以交换两个double类型数据



![image-20250702154846703](assets/image-20250702154846703.png) 









#### 1.2.3  有效范围

可以在函数体内、返回类型和参数列表中使用

```c++
//定义模板 template 定义模板关键字 typename/class 声明虚拟类型
template<typename T> //<>里面是模板参数列表

//函数模板
void showData(T x)//T是虚拟类型
{
    cout<<x<<endl;
}

void fun(T x)
{}
int main()
{
    int a;
    double ch;
    showData(a);//T的实际类型为int
    }
```

![image-20250923103618629](assets/image-20250923103618629.png)     

![image-20250923103717292](assets/image-20250923103717292.png) 

注意：模板必须要确定出T的数据类型，才可以使用 

示例1

```c++
例如：
void show(T x,T y)
show(a,ch)//T

例如：
void show()
{}
show();
```

![image-20250923104012924](assets/image-20250923104012924.png)   



###### 示例2

![image-20250923104151081](assets/image-20250923104151081.png)     





#### 1.2.4 模板做返回值类型

```c++
例如：
T show(T data)//模板还可以作为函数的返回值类型
{
	return data+90;
}
```





#### 1.2.5  显示指定模板实参

##### 示例1

模板实参被显式指定在逗号分隔的列表中

```c++
例如：
int a=65;
show<char>(a)//在函数名后面<>中给模板的形参传实参，此时函数中的T是int类型
```

![image-20250923104616826](assets/image-20250923104616826.png)    

 

注意：
自动类型推导 不会发生隐式类型转换
显示指定类型  会发生隐式类型转换



##### 练习

封装函数，做两个数的除法，函数返回值返回结果。能够实现整数相除和小数相除

提示：

```c++
cout<<div1<int>(10, 3)<<endl;
cout<<div1<float>(10, 3)<<endl;
```

```C++
#include <iostream>
using namespace std;

template<typename T>//声明函数模版
T div1(T a, T b)
{
    return a/b;
}

int main()
{
    cout<<div1<int>(10, 3)<<endl;
    cout<<div1<float>(10, 3)<<endl;
    return 0;
}
```





#### 1.2.6 多个虚拟类型

多类型参数

这个例子只是演示用法，没有实际的逻辑。

```C++
#include <iostream>
#include <string>
using namespace std;
//定义多个模板形参
template<typename T,typename U>//template<typename T,class U>也可以 typename class可以混着用
T show(T a, T b, U c)
{
    cout<<c<<endl;
    return a/b;
}

int main()
{
    //传多个模板实参
	cout<<show<double, string>(10, 3, "hello farsight")<<endl;
    return 0;
}
```

 

#### 1.2.7   类类型--了解

```c++
#include <iostream>
#include<string>
using namespace std;

#include <iostream>
using namespace std;

class Person
{
   public:
       Person(int age):age(age){}
       void show(){cout<<age<<endl;}
private:
       int age;
};

//函数模板:函数名相同，参数类型不同，个数相同
template<class T,typename U>
void div1(T a,T b,U num)//  T 是Person类型  U int类型
{
  a.show();//
  b.show();//

  T c(122);//
  c.show();//
}
int main()
{
    Person p(1);

    //模板类型：自定义类型
    div1<Person,int>(Person(12),p,10);

    return 0;
}
```



注意

```c
建议在可能的时候省略显式指定模板实参,显式模板实参应该只被用在完全需要它们来解决二义性 或在模板实参不能被推演出来的上下文中使用模板示例时
//让编译器来决定模板实参的类型和值是比较容易的
```



## 2.类模板：

### 2.1定义

```c++
格式：template <class 虚拟类型参数1, class 虚拟类型参数2, class 虚拟类型参数3>
 1）每个模板类型参数的前面都必须有关键宇 class 或 typename
 2）在模板的形参列表中，typename和class是没有区别的
```



```c++
   •和函数模板一样，类模板就是建立一个通用类，其数据成员的类型、成员函数的返回类型和参数类型都不具体指定，用一个虚拟类型来代表。
   •函数模板后只是一个对函数功能框架的描述 当使用类模板建立对象时，系统会根据实参的类型来取代类模板中的虚拟类型从而实现不同类的功能
    实例化的类模板称为模板类 
```

#### 示例:

```c
模板类，numType在类中的任何位置都可以作为类型使用
```

```c++
#include <iostream>
using namespace std;

template<class numType>//声明模版
    
class Compare //类模版
{

public:
    Compare(numType a,numType b):x(a),y(b) {}
    numType _max()
    {
        return x>y?x:y;
    }
private:
    numType x;
    numType y;
};

int main()
{
    //显示指定numType为int类型
   Compare<int>   cmp1(12,78);
  
    cout<<cmp1._max()<<endl;

   Compare<double> cmp2(12.23,7.8);
   cout<<cmp2._max()<<endl;
    
     //在堆空间创建对象，指针的类型需要加模板实参，new后面的类型也需要加模板实参
    Compare<int>* p = new  Compare<int>(10,20);
    p->_max();
    delete p;
}
```

 



### 2.2 类的声明与实现分开-了解

```c++
函数类型 类模板名<虚拟类型参数>::成员函数名(函数形参表列) {…}
```

```c++
//注意：类模板没有cpp文件，所有的函数实现都写在头文件中
template<class numType>//numType是虚拟类型
class Compare//不是一个具体类 是类模板名
{
        private:
            numType x;
            numType y;
        public:
            Compare(numType a,numType b);
            numType _max();
};


template<class numType> ////作用域限于函数模板范围内 （下边用到的函数里 再下边有函数就不可以使用了）
Compare<numType>::Compare(numType a,numType b):x(a),y(b){}

template<class numType>//出了作用域 要重新声明
numType Compare<numType>::_max()
{
   return x>y?x:y;
}

```



### 2.3 应用举例--课后看

类模板绝大部分的使用场景都是封装数据结构。

所有的声明和实现全写在头文件中。

增删改查

1.定义模板链表类List

2.私有内部结构体Node{T data, Node\* pNext, Node\* pFront}  双向链表

3.私有成员指针pHead pTail 和int类型 size  

4.公有函数add(T data)向尾部添加元素

5.公有函数getSize()返回链表的长度

6.公有函数重载operator\[\] 返回 指定位置的数据,    并可以通过\[\]修改对应位置的数据

7.析构函数释放链表

0是第一个有效数据



```c++
#ifndef LIST
#define LIST

template<typename T>
class List
{
private:
    struct Node
    {
        T data;
        Node* pNext;
        Node* pFront;
        Node(){}
        Node(T data):data(data), pNext(0), pFront(0)
        {}
    };
    Node* pHead;
    Node* pTail;
    int size;
    
public:
    List():pHead(new Node), pTail(pHead), size(0)
    {

    }
    
    void add(T data)
    {
        Node* node = new Node(data);
        pTail->pNext = node;
        node->pFront = pTail;
        pTail = node;
        size++;
    }
    
    T& operator[](int index)
    {
        if(index >= size)
        {
            T t;
            return t;
        }
        
        Node* node = pHead->pNext;
        for(int i = 0;i < index;i++)
        {
            node = node->pNext;
        }
        return node->data;
    }
    
    ~List()
    {
        Node* p = pHead;
        while(p != 0)
        {
            Node* t = p;
            p = p->pNext;
            delete t;
        }
    }
};

#endif // LIST

int main()
{
    List<int> l;
    l.add(12);
    l.add(23);
    l.add(34);
    l.add(45);
    cout<<l[2]<<endl;
    l[2] = 100;
    cout<<l[2]<<endl;
}
```







# 二、==C++ 标准模板库(STL)== 



## 1.标准模板库理解

### 1.1 概念

```c++
STL Standard Template Library，即标准模板库，是一个具有工业强度的，高效的C++ 程序库。
该库包含了诸多在计算机科学领域里所常用的基本数据结构和基本算法。
为广大C++程序员们提供了一个可扩展的应用框架，高度体现了软件的可复用性。
```





[STL](http://c.biancheng.net/stl/) 是由**容器、算法、迭代器**、函数对象、**适配器**、内存分配器这 6 部分构成，其中后面 4 部分是为前 2 部分服务的。

| STL的组成  | 含义                                                         |
| ---------- | ------------------------------------------------------------ |
| 容器       | 一些封装[数据结构](http://c.biancheng.net/data_structure/)的模板类，例如 vector 向量容器、list 列表容器等。 |
| 算法       | STL 提供了非常多（大约 100 个）的数据结构算法，它们都被设计成一个个的模板函数，这些算法在 std 命名空间中定义，其中大部分算法都包含在头文件 <algorithm> 中，少部分位于头文件 <numeric> 中。 |
| 迭代器     | 在 [C++](http://c.biancheng.net/cplus/) STL 中，对容器中数据的读和写，是通过迭代器完成的，扮演着容器和算法之间的胶合剂。 |
| 函数对象   | 如果一个类将 () 运算符重载为成员函数，这个类就称为函数对象类，这个类的对象就是函数对象（又称仿函数）。 |
| 适配器     | 可以使一个类的接口（模板的参数）适配成用户指定的形式，从而让原本不能在一起工作的两个类工作在一起。值得一提的是，容器、迭代器和函数都有适配器。 |
| 内存分配器 | 为容器类模板提供自定义的内存申请和释放功能，由于往往只有高级用户才有改变内存分配策略的需求，因此内存分配器对于一般用户来说，并不常用。 |

  

### 1.2. STL分为3部分 

算法 + 容器 + 迭代器 = STL

![image-20240326084037288](Day11.assets/image-20240326084037288.png) 

算法、容器和迭代器这三个核心部分，它们相互配合，相互作用，使得 STL 成为了
一个有机的整体

```c++
    1）容器（Container）容器是可以存储若干个值，STL容器是同质的，即存储的值的类型相同    
    2）迭代器（Iterator）迭代器能够用来遍历容器的对象，是广义指针
    3）算法（Algorithm）是用来操作容器中的数据的模板函数 算法是完成特定任务的处方	
```

## 2.标准模板库之容器 

它就是一些模板类的集合，但和普通模板类不同的是，容器中封装的是组织数据的方法（也就是数据结构）。

### 2.1 容器的分类

```c++
顺序容器：也叫序列容器，继续顺序结构的容器，数组、链表。
关联容器：key-value对  键值对      map（红黑树）set     
容器适配器（stack, queue，priority queue）
```

### 2.2 容器特点

```c++
所有的容器都是自增长
所有的容器函数的封装，都是围绕增删改查展开的。
时间复杂度 ：算法消耗的时间和N的关系
```



# 三、 STL——顺序容器(序列式容器) 

```c++
拥有由单一类型元素组成的一个有序集合 两个主要的顺序容器是 list 和 vector   
vector : 将元素置于一个动态数组中加以管理，可以随机存取元素（用索引直接存取）,
		 数组尾部添加或移除元素非常快速O(1)。但是在中部或头部安插元素比较费时; O(n)
	
List : 双向链表，不提供随机存取（按顺序走到需存取的元素，O(n)）,
	在任何位置上执行插入或删除动作都非常迅速，内部只需调整一下指针;
	 
Deque : 是double-ended queue的缩写，双端队列 可以随机存取元素（用索引直接存取）,
	对于首元素的有效插入和删除提供了特殊的支持 
   数组头部和尾部添加或移除元素都非常快速。但是在中部或头部安插元素比较费时；

vector: 支持快速随机访问 数组原理 访问元素的时间复杂度 O（1） 推荐 向量
list :支持快速插入、删除 链表原理 访问元素的时间复杂度 O（N）
deque : 两端的快速插入，快速的随机访问 O（1）
```



## 1. vector容器 (向量容器)

```c++
 vector: 支持快速随机访问(索引直接存取指定位置的元素)    动态数组原理 推荐 
由于vector底层是一个数组 所以其内存是连续的 可以采取下标访问方式 
头部及中间插入删除：O(n)   尾插和尾删的时间复杂度为O(1)；
在容器头部或者中部插入或删除元素，则花费时间要长一些（移动元素需要耗费时间），时间复杂度为线性阶O(n)。
 
//适用场景：适用于既要频繁随机储存，又要关心两端数据的插入与删除操作，并且不需要频繁对中间元素进行插入删除的场景
```

###   1.1 vector使用要求：      

```c++
        #include<iostream>
        using namespace std;//使用 vector 所在的名字空间
        #include<vector>//引入 vector 所在的头文件
```

​        

###  1.2 定义容器 及初始化    

```c++
定义：
    vector<int> vec_int;//示例化空容器  vector<存放类型> 容器对象名没有为其分配内存空间
    vector<int> vec_int1(5);//预留空间5个 vector<存放类型> 容器对象名(element) 容器vec_int1可以存储element个int类型数据 分配element个int空间（默认初始化为0）
    
初始化：
	vector< int > ivec( 10, -1 );//定义了 ivec 它包含10个 int 型的元素 每个元素都被初始化为-1
```

​         

### 1.3 常用成员函数

```c++
 		push_back() 在Vector最后添加一个元素 
        empty() 判断Vector是否为空（返回true时为空） 
        size() 返回Vector元素数量的大小 返回值 unsigned int
		pop_back();//尾删
        clear()元素个数清零
        at() 返回指定位置的元素 检查越界    
        查找元素 重载了[]运算符，支持通过[]访问对应位置的元素,并修改值
```



####  示例

##### 创建容器并访问容器数据

```
empty push_back() size   at(index)
```

![image-20250923115205589](assets/image-20250923115205589.png)   

  

 **![image-20250923115448154](assets/image-20250923115448154.png) **

##### 创建容器的方法

  



clear

  ![image-20250923141458829](assets/image-20250923141458829.png) 







#####     练习：

 向容器中插入100内的随机数   并显示

```
#include<ctime>  #include<cstdlib>
srand()
rand()
```







![image-20240527154246238](Day11.assets/image-20240527154246238.png) 





###   1.4 vector内存 扩容机制-了解

```c++
vector扩容机制取决于编译器 g++编译器---2倍扩容
首先开辟一定大小的数组 随着元素的增加，如果空间不够之后 自动采取扩容机制 ->自增长
扩容规则：以原空间大小的2倍重新开辟一块空间 将就空间的元素挪到新空间上 再继续添加元素，一直遵循每次扩容大小是原空间大小的2倍
   
    va.capacity()//返回空间的个数
    
//MinGW（Minimalist GNU for Windows）是一个用于Windows平台的开发环境，允许你在Windows上使用GNU工具链编译和运行C、C++等程序。mingw_32 指的是MinGW的32位版本。
//GNU工具链：包含GCC编译器、GDB调试器等GNU工具，支持C、C++等语言
//MinGW 环境中的编译器可以是 g++，也可以是 gcc。它们都是 GNU 编译器集合（GNU Compiler Collection，GCC）的一部分
//编辑器 QTcreator 4.11
```

```c++
#include<iostream>
#include<vector>
using namespace std;

class A
{
    public:
        A(){cout<<this<<"构造.."<<endl;}
        A(const A &x){cout<<this<<"拷贝构造from"<<&x<<endl;}
};
int main()
{
    vector<A> va;//示例化容器对象va va是空容器
    A a,b,c,d,e;//构造5个A类对象


    cout<<"--将a 存入容器----"<<endl;
    va.push_back(a);//将对象a存入容器

    cout<<"--将b 存入容器----"<<endl;
    va.push_back(b);//将对象b存入容器

    cout<<"--将c 存入容器----"<<endl;
    va.push_back(c);//将对象c存入容器

    cout<<"--将d 存入容器----"<<endl;
    va.push_back(d);//将对象d存入容器

    cout<<"--将e 存入容器----"<<endl;
    va.push_back(e);//将对象e存入容器

    cout<<"空间个数："<<va.capacity()<<endl;//8
    cout<<"存入元素个数:size:"<<va.size()<<endl;//5

    va.shrink_to_fit();//将空间调整为size个数量
    cout<<"调整后空间个数："<<va.capacity()<<endl;//5
}
```

vector<A> va;//生成容器对象va

![image-20230927085348338](Day11.assets/image-20230927085348338.png)  

A a,b,c,d,e;

va.push_back(a)

![image-20230927085155440](Day11.assets/image-20230927085155440.png)  

 

va.push_back(b)

![image-20230927084834244](Day11.assets/image-20230927084834244.png) 






va.push_back(c);//将对象c存入容器

![image-20230927084946802](Day11.assets/image-20230927084946802.png) 



va.push_back(d);//将对象d存入容器

![image-20230927085005464](Day11.assets/image-20230927085005464.png) 

va.push_back(e)

![image-20230927110532861](Day11.assets/image-20230927110532861.png) 

  

#### 释放空间问题-了解

```c++
vector 容器的容量（capacity()）表示在不重新分配内存的情况下它可以容纳的元素数量，而大小（size()）表示当前实际存储的元素数量。
当不断向 vector 中添加元素时，容器可能会预先分配比实际需要更多的内存空间，以避免频繁的内存重新分配操作。而 shrink_to_fit() 函数的作用就是请求容器将其容量（capacity）调整为与当前大小（size）相同，从而释放多余的内存空间。
```



```c++

使用场景：
内存优化：当你在程序中动态地向 std::vector 中添加元素，之后又删除了大量元素，导致容器中存在大量未使用的内存空间时，可以使用 shrink_to_fit() 来释放这些多余的内存，以节省系统资源。
数据处理完成：在完成一系列数据添加和处理操作后，如果你确定不再需要额外的容量，可以调用该函数来减少内存占用。
    
 注意事项：
只是请求：shrink_to_fit() 只是一个请求，标准库实现并不保证一定会将容量精确地调整为大小。在某些实现中，可能由于内存管理策略等原因，不会完全释放多余的内存。
可能导致性能开销：该操作可能会涉及内存的重新分配和数据的复制，因此会带来一定的性能开销。如果频繁调用 shrink_to_fit()，可能会影响程序的性能。所以，应该在真正需要释放内存时才使用该函数。
```



### 1.5  容器作为函数的参数及返回值-了解

#### 容器作为参数

```c++
#include <iostream>

#include<vector>
using namespace std;

void fun( vector<int> & f_vector)//接收容器的引用  vector<int> &f_vector = v 
{
    f_vector[1] = 100;
}

int main()
{
    //1.定义一个容器
    vector<int> v;

    //2.插入元素  向最后插入元素
    for(int i = 0 ; i < 100; i++)
    {
        v.push_back(i);
    }

    fun(v);

    for(int i = 0 ; i < v.size();i++)
        cout<<v[i]<<" ";
    cout<<endl;
}

```

#### 容器作为返回值

```c++
#include <iostream>
#include <vector>//
using namespace std;
//参数：容器类型
vector<int> &  fun(vector<int>& v1)//拷贝  同一个
{
    //将容器第一个元素值改成 100
    v1[0] = 100;
    return v1;
}
//迭代器iterator(工具)遍历：对指针的封装
int main ()
{
    vector<int> v;
    for(int i=0;i<10;i++)
    {
        v.push_back(i);//0~9
    }
    fun(v);
   
    for(vector<int>::iterator  iter=v.begin(); iter != v.end();iter++)
    {

        cout<<*iter<<endl;
    }

    return 0;
}
```

```c++
缺点：不适合中间插入删除操作，占用内存多
适用场景：适用于既要频繁随机储存，又要关心两端数据的插入与删除操作，并且不需要频繁对中间元素进行插入删除的场景
```





## 2. list容器

#### 概念

```c++
• list是一个双向链表容器，可高效地进行插入删除元素。
• list不可以随机存取元素，所以不支持at(pos)函数与[]操作符。
  与vector比 允许快速插入和删除 但访问速度慢
    根据位置查询：O（n）
```

### 2.1 使用要求：

```c++
#include<iostream>
#include<list>//自己头文件
using namespace std;
```

### 2.2 定义 

```c++
list<int> list_int;
```

### 2.3 常用到方法

```c++
    push_back() 在list的末尾添加一个元素 
	push_front() 在list的头部添加一个元素 
	pop_back() 删除最后一个元素 
	pop_front() 删除第一个元素 
	empty() 如果list是空的则返回true 
	size() 返回list中的元素个数 
	sort() 给list排序 
```

#### 示例

基本使用

  ![image-20250923164247407](assets/image-20250923164247407.png)





#### 练习

先将100以内的整数存入list，再使用迭代器将其中能整除2的数都更改为0，使用迭代器输出最后的结果





```C++
#include <iostream>
#include <list>

using namespace std;

int main()
{
    list<int> li;//定义空容器
    for(int i = 0;i < 100;i++)
    {
        li.push_back(i);//尾插
    }

    //遍历容器 清零
    for(list<int>::iterator iter = li.begin();iter != li.end();iter++)
    {
        if(*iter%2 == 0)
        {
            *iter = 0;
        }
    }

    //遍历容器 显示元素值
    for(list<int>::iterator iter = li.begin();iter != li.end();iter++)
    {
        cout<<*iter<<" ";
    }
    cout<<endl;
    return 0;
}
```



#### 练习：

将100以内能整除2的值保存入容器(list)中，并将其中能整除3的值删除，输出最后的结果，用迭代器遍历































```C++
#include <iostream>
#include <list>

using namespace std;

int main()
{
    list<int> li;
    for(int i = 0;i < 100;i++)
    {
        if(i%2 == 0)          
            li.push_back(i);
    }
    
    for(list<int>::iterator iter = li.begin();iter != li.end();)
    {
        if(*iter%3 == 0)
        {
            iter = li.erase(iter);
        }
        else
        {
            iter++;
        }
    }
    
    for(list<int>::iterator iter = li.begin();iter != li.end();iter++)
    {
        cout<<*iter<<endl;
    }
    
    return 0;
}
```

 

```c++
优点：内存不连续，动态操作，在任意位置插入和删除的效率都高
缺点：不支持随机访问
适用场景：适用于经常进行插入和删除并且不经常随机访问的场景
```

## 3.deque—了解—–明天讲

```c++
deque 是 C++ 标准库（STL）中的一个序列式容器，全称为 双端队列（Double-Ended Queue），它允许在队列的前端和后端高效地进行插入和删除操作
deque 结合了 vector 和 list 的优点，既支持随机访问，又支持高效的双端操作。
 适用于需要在两端进行频繁操作的场景    
成员函数：   
q.empty()、q.size()、q.top()、
q.front() //返回队头元素
q.back()  //返回队尾元素
q.top()   //只适用于优先级队列
```



```c++
#include <iostream>
using namespace std;
#include <deque>
int main()
{
    //声明队列
    deque<int> d;

    d.push_front(1);
    d.push_front(2);
    d.push_front(3);

    d.push_back(4);
    d.push_back(5);
    d.push_back(6);

    //遍历输出
    deque<int>::iterator it;
    for(it=d.begin(); it != d.end(); it++)
    {
        cout<<*it<<" ";//3 2 1 4 5 6
    }
    cout<<endl;
    
    //insert插入
    d.insert(d.begin(),100);//100 3 2 1 4 5 6
    d.insert(d.begin()+2,3,66);//100 3 66 66 66 2 1 4 5 6
    d.insert(d.begin()+3,d.begin(),d.end());//100 3 66  (100 3 66 66 66 2 1 4 5 6)  66 66 2 1 4 5 6

    //遍历输出
    for(it=d.begin(); it != d.end(); it++)
    {
        cout<<*it<<" ";//100 3 66  (100 3 66 66 66 2 1 4 5 6)  66 66 2 1 4 5 6
    }
    cout<<endl;

    return 0;
}

//出队操作
 while(!d.empty())
    {
        //尾出队
        d.pop_back();
        //d.pop_front();//头 出队

        //遍历输出
        for(it=d.begin(); it != d.end(); it++)
        {
            cout<<*it<<" ";//100 3 66  (100 3 66 66 66 2 1 4 5 6)  66 66 2 1 4 5 6
        }
        cout<<endl;
    }
```



# 四、STL迭代器 

迭代器的作用就是用来遍历的。

C++所有的容器都提供迭代器遍历的方式，但是只有vector不需要使用迭代器遍历

```c++
1）迭代器 iterator 提供了一种一般化的方法 对顺序或关联容器类型中的每个元素进行连续访问
2）迭代器是c++中的迭代器是对指针的封装，迭代器提供特定的函数让调用者对指针进行特定的安全的操作
   C++更趋向于使用迭代器而不是下标操作，因为标准库为每一种标准容器（如vector）定义了一种迭代器类型， 而只用少数容器（如vector）支持下标操作访问容器元素。
3）迭代器--不是指针 是类模板 表现像指针
4）迭代器在STL中用来将算法和容器联系起来，起着一种黏和剂的作用 迭代器的作用就是用来遍历的。

```

### 1. vector 容器与迭代器配合使用 

```c++
vector<int> va;
1)如何调用   vector<int>::iterator iter;
//每种容器都定义了一对名为begin和end的函数，用于返回迭代器

2)返回第一个元素的迭代器 va.begin()
3)返回最后一个元素的下一个位置迭代器 va.end();
4)*iter  通过* 访问迭代器指向的元素
如果vector为空，则begin返回的迭代器和end返回的迭代器相同
```

#### 图解

![image-20250923151328625](assets/image-20250923151328625.png)    

 



### 2.常用操作

```c++
*iter       //返回迭代器iter指向的元素的引用
iter->men //获取指定元素中名为men的成员。等效于(*iter).men
++iter     //给iter加1，使其指向容器的下一个元素
iter++
--iter     //给iter减1，使其指向容器的前一个元素
iter--
iter1==iter2  //比较两个迭代器是否相等，当它们指向同一个容器的同一个元素 它们相等 
iter1!=iter2    
```

##### 示例

迭代器遍历vector容器

 ![image-20250923151316629](assets/image-20250923151316629.png)  

 

 

##### 练习：

将100以内能整除2的值保存入容器中，并将其中能整除3的值更改为0，迭代器输出容器内的数据





  ![image-20240326113443884](Day11.assets/image-20240326113443884.png) 



### 4 .迭代器遍历删除--==重要方法 erase==

```c++
迭代器 erase(迭代器)
功能：删除指定位置的元素
返回值：指向待删除元素的下一个元素(相当于iter++)
//注意：迭代器所指向的对象被删除后，迭代器就无效了，
//erase函数会返回一个新的迭代器，指向删除元素的下一个元素
   
```

##### 示例： 

```c++
#include <iostream>
#include<vector>
using namespace std;

int main()
{
    //示例化容器对象 并尾插输入
    vector<int> vint;
    vint.push_back(10);
    vint.push_back(20);//10 20
    
    vector<int>::iterator iter;
    iter = vint.begin();//迭代器指向容器的第一个元素  10
    iter = vint.erase(iter);//20 元素的迭代器
    
    cout<<*iter<<endl;//20
}
```



##### 笔试题： --重要

```c++
#include <iostream>
#include<vector>
using namespace std;

int main()
{
    vector<int> vint;
    vint.push_back(100);
    vint.push_back(300);
    vint.push_back(300);
    vint.push_back(300);
    vint.push_back(300);
    vint.push_back(500);

    vector<int>::iterator iter;
    for(iter=vint.begin();iter!=vint.end();iter++)
    {
        if(*iter==300)
        {
            //iter 指向刚刚删除的下一个元素
            iter = vint.erase(iter);
        }
    }

    for(iter=vint.begin();iter!=vint.end();iter++)
    {

        cout<<*iter<<" ";
    }
}//100 300 300 500
```



### 5.查找

1）加入头文件 #include \<algorithm>     

2）查找方法为：vector\<int>::iterator iter = find(v.begin(), v.end(), 3);//适用于各种 STL 容器

3）注意：find方法只能找到第一个元素

```c
   vector<int>::iterator iter = find(v.begin(), v.end(), 100);这样写也是可以的
    /*
    find函数的参数1和参数2是查找的范围，需要两个迭代器对象，前闭后开区间。
    参数3：要查找的对象
    返回值：找到 返回对象的迭代器，查找失败返回参数2，注意不一定是end()
    */
```



#### 示例

```C++
#include <iostream>
#include<vector>
#include <algorithm>
using namespace std;

int main()
{
    vector<int> vint;
    vint.push_back(100);
    vint.push_back(300);
    vint.push_back(500);//100 300 500


    vector<int>::iterator it =  find(vint.begin(),vint.end(),300);

    if(it!=vint.end())//找到了
    {
        cout<<*it<<endl;
    }
    else //
    {
        cout<<"没找到"<<endl;
    }
}
```





#### 查找迭代器自定义类型需要运算符重载==了解

```C++
#include <iostream>
#include <vector>
#include <string>
#include <algorithm>

using namespace std;

class Person
{
private:
    string name;
    int age;
public:
    Person()
    {}
    
    Person(string name, int age):name(name), age(age)
    {}
    
    bool operator==(const Person& other)//需要运算符重载==
    {
        return name==other.name&&age==other.age;
    }
    
    void show()
    {
        cout<<name<<" "<<age<<endl;
    }
};

int main()
{
    vector<Person> v;
    v.push_back(Person("小明", 18));
    v.push_back(Person("小红", 19));
    v.push_back(Person("小兰", 20));
    v.push_back(Person("小绿", 16));
    v.push_back(Person("小紫", 17));// Person("小明", 18)==Person("小红", 19)

    vector<Person>::iterator iter = find<vector<Person>::iterator>(v.begin(), v.end(), Person("小明", 18));

    if(iter != v.end())
    {
    	v.erase(iter);
    }
    else
    {
        cout<<"查无此项"<<endl; 
    }
    
    for(vector<Person>::iterator iter = v.begin();iter != v.end();iter++)
    {
    	iter->show();
    }
    return 0;
}
```





### 练习

有下列程序，当输入4时，程序的输出结果是（  ）

```c++
#include <iostream>
#include <iostream>
#include <algorithm>
#include <vector>
using namespace std;
typedef vector <int>  A;
void dispVector(A  v)
{
    A::iterator  t;
    for (t=v.begin();t!=v.end();++t)
    {
        cout<<(*t)<<" ";
    }
    cout<<endl;
}
int main ()
{
    A  iVector;
    int i;
    int value;
    for (i=1; i<=10; i++)
        iVector.push_back(i);//1 2 3 4 5 6 7 8 9 10

    A::iterator pos;
    cin>>value;//4

    pos=find(iVector.begin(),iVector.end(),value);//4

    if (pos != iVector.end())
        cout<<pos - iVector.begin()<< endl;//3
    else
        cout << value << endl ;
    dispVector(iVector);

    return 0;
}

正确答案: B

A) 4   B)  3    C)  7    D)  0 
```

 



## 6.**反向遍历、反向迭代器**—了解

#### **方式1：**

```c++
for(vector<int>::reverse_iterator it=vec.rbegin();it!=vec.rend();it++)
{
   cout<<*it<<" ";
}
	cout<<endl;
}//迭代器一定要使用reverse_iterator
```



#### **方式2：**

```c++
//第一个元素是从end-1开始的，end指向的不是最后一个元素
for(std::vector<int>::iterator it=myvec.end()-1;it>=myvec.begin();it--)
{
    cout<<*it<<endl;
	 if(it==myvec.begin())
    	break;//走到这里就不能再减了
}
```

 

### 6. 迭代器是怎样实现的？--课后看

####  迭代器原理

1)是容器的内部类

2)是对指针的封装

```C++
#include <iostream>

template<typename T>

//自定义容器：MyArray 类封装了一个动态数组。
class MyArray
{
    T* data;//指向动态数组空间的指针
    size_t size;

public:
    MyArray(size_t s) : size(s)
    {
        data = new T[s];
    }

    ~MyArray()
    {
        delete[] data;
    }

    T& operator[](size_t index)//重载[]
    {
        return data[index];//返回指定下标的元素
    }
    size_t getSize() const
    {
        return size;
    }

    // 嵌套了迭代器类
    class Iterator
    {
        T* ptr;//指向数组元素的指针

    public:
        
        Iterator(T* p) : ptr(p) {}//构造函数  p指向data 数组空间的首地址(第一个元素地址)

        T& operator*()
        {
            return *ptr;
        } // 解引用

        Iterator& operator++()//移动到下一个元素
        { // 前缀递增
            ++ptr;
            return *this;
        }

        bool operator!=(const Iterator& other) const  //比较两个迭代器是否相等
        { // 不等于
            return ptr != other.ptr;
        }
    };

    Iterator begin()
    {
        //第一个元素地址
        return Iterator(data);//调用构造函数 构造Iterator对象并返回
    }
    Iterator end()
    {
        return Iterator(data + size);
    }
};

int main()
{
    MyArray<int> arr(5);
    for (int i = 0; i < 5; ++i)
    {
        arr[i] = i + 1;
    }

    for (auto it = arr.begin(); it != arr.end(); ++it)
    {
        std::cout << *it << " "; // 输出元素
    }

    return 0;
}
```







### 7.其他操作--了解—明天讲

#### 迭代器操作：(适用于所有的标准库容器) 

\*iter 返回迭代器所指向的引用

begin()和end()成员（支持所有容器）

c.begin() 、c.end() 返回一个迭代器，指向第一个和最后一个的下一个成员

#### 在容器中添加元素 

c.push_back(t) 支持所有容器

c.push_front(t) 只支持list和deque容器

c.insert(p,t)、c.insert(p,n,t)、c.insert(p,b,e) 支持所有容器

```c++
//pos 是迭代器位置
d.insert(d2.begin()+3, 88);
d.insert(d2.begin()+5, 5, 6666);
d.insert(d2.begin()+5, d1.begin(), d1.end());
```





#### 容器大小的操作（支持所有容器） 

c.size() 返回c中的元素个数。返回类型为c::size_type

c.max_size() 返回c中所能容纳的最大个数，类型为：c::size_type

c.empty()

```c++
#include <iostream>
#include <list>
#include <unistd.h>
#include <deque>
#include <algorithm>
#include <vector>

using namespace std;

int main()
{
    vector<int> v;
    list<int> l;
    deque<int> d;
    cout<<v.max_size()<<" "<<l.max_size()<<" "<<d.max_size()<<endl;

    return 0;
}
```



#### 访问元素 

c.back() 返回容器c中的最后一个元素的引用

c.front() 返回容器c中的第一个元素的引用

c\[n\] 下标操作 只适用于vector和deque 只能操作已存在的元素

c.at\[n\] 下标操作 只适用于vector和deque 只能操作已存在的元素

```c++
#include <iostream>
#include <list>
#include <unistd.h>
#include <deque>
#include <algorithm>
#include <vector>

using namespace std;


int main()
{
    vector<int> v;//10 20 30
    v.push_back(10);
    v.push_back(20);
    v.push_back(30);
    cout<<v.front()<<" "<<v.back()<<endl;
    for(int i = 0; i < v.size(); i++)
        cout<<v[i]<<" "<<v.at(i)<<" ";
    cout<<endl;
    cout<<"-------------------"<<endl;
    list<int> l;//20 10 30
    l.push_back(10);
    l.push_front(20);
    l.push_back(30);
    cout<<l.front()<<" "<<l.back()<<endl;
    cout<<"-------------------"<<endl;
    deque<int> d;//30 10 20
    d.push_front(10);
    d.push_back(20);
    d.push_front(30);
    cout<<d.front()<<" "<<d.back()<<endl;
    for(int i = 0; i < d.size(); i++)
        cout<<d[i]<<" "<<d.at(i)<<" ";
    cout<<endl;
    return 0;
}
```



#### 删除操作 

c.erase(p) 删除迭代器p指向的元素

c.erase(b,e)

c.clear() 删除容器c中的所有元素

c.back();获取最后一个元素

c.pop_back(); 删除容器c中的最后一个元素

c.pop_front(); 删除容器c中的第一个元素，只适用于list和deque

```c++
#include <iostream>
#include <list>
#include <unistd.h>
#include <deque>
#include <algorithm>
#include <vector>

using namespace std;


int main()
{
    vector<int> v;//10 20 30
    v.push_back(10);
    v.push_back(20);
    v.push_back(30);
    v.erase(v.begin()+1);

    for(int i = 0; i < v.size(); i++)
        cout<<v[i]<<" ";//10 30
    cout<<endl;
    cout<<"-------------------"<<endl;

    deque<int> d;//30 10 20
    d.push_front(10);
    d.push_back(20);
    d.push_front(30);
    d.erase(d.begin(), d.end()-1);
    for(int i = 0; i < d.size(); i++)
        cout<<d[i]<<" ";//20
    cout<<endl;
    return 0;
}
```





