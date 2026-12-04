# 一、STL——==关联容器==

```c++
关联容器的特点
	1.基于键（key）来存储和访问元素
		vector容器  通过位置(角标[])找数据。
		关联容器  通过对象(Key)找数据。
	2.元素自动排序（默认按升序）
    	和插入顺序无关
	3.高效的查找操作（通常为 O(log n)）
    4.红黑树存储
    
两个基本的关联容器类型是 map 映射 和 set 集合 
```

## 1.==map(映射)== 

```c++
map中的每个数据节点都是一个pair对象。
map是一个键/值 key/value 对键 
1)关联式容器 以键值key-value形式存储  key 用于查询 而值 value 包含我们希望使用的数据 
2）红黑树存储 和插入顺序无关 按key自动排序 
3)）map中key值唯一 不能指定要插入的位置
```

![image-20230927135958259](assets/image-20230927135958259-17168032080541.png) 



### 红黑树原理

```c
普通的二叉树，数据没有规律用处很小。
查找二叉树（搜索二叉树），任意节点，左子树的所有节点都小于它，右子树的所有节点都大于它。（举例：二叉排序树）
平衡查找二叉树，在查找二叉树的基础上，任意一个节点的左右子树深度差不大于1。

红黑树：红黑树是以黑色节点为平衡，中间插入红节点。
```



```c++
红黑树的特性
（1）每个节点或者是黑色，或者是红色。
（2）根节点是黑色。
（3）如果一个节点是红色的，则它的子节点必须是黑色的。
（4）从一个节点到该节点的子孙节点的所有路径上包含相同数目的黑节点。[这里指到叶子节点的路径] 
查找及插入和删除的时间复杂度：O(logn) 
```

 



![image-20240326084730731](assets/image-20240326084730731.png) 







### pair类

```c++
pair 是一个模板类，必须指定模板参数 ,作用是将两个值组合成一个单一的对象
一个pair对象只能存放两个数据，两个数据的类型是可以不一样的。
pair<T1, T2>  pair也是一种模板类型。键(key)值(value)对 //pair<key,value>
它的数据成员是公有的，分别命名为first和second
```



#### 示例

```C++
#include <iostream>
#include <string>
#include <map>//pair

using namespace std;

int main()
{
    //pair中的两个数据可以是不同的类型
    //对象的第一个实参是第一个数据，第二个实参是第二个数据
    pair<int,string> p(10,"hehe");
    
    //p.first成员是第一个数据  p.second成员是第二个数据
    cout<<p.first<<" "<<p.second<<endl;
    return 0;
}
```

![image-20250924104223521](assets/image-20250924104223521.png)  

 



### map容器使用的要求

```c++
  #include<iostream>
  #include<map>
  using namesapce std;
```

#### 定义：

```c++
map<string,string> map_x;//声明一个空容器map_x  string类型key  string类型value
map<int,string> map_y;//声明一个空容器 max_y  int类型key  string类型value
```

#### 方法 

```c++
count(key) 返回指定元素出现的次数 0/1
insert() 插入元素
find(key) 查找元素
    
pair<T1, T2>  pair也是一种模板类型。键(key)值(value)对
它的数据成员是公有的，分别命名为first和second
```

#### 示例

 

### 2.1.插入和查询操作

#### 插入数据

```c
    //map是存放pair的红黑树结构，所以map应该有两个模板实参
    //我们称第一个类型是key的类型，第二个类型是value的类型。
    例如：map<int,string> m;
    //向map中插入数据，数据是pair对象,pair<int,string>(18,"xiaoming")是pair类型的匿名对象
   例如： m.insert(pair<int,string>(18,"xiaoming"));

   注意：插入数据 不允许键key重复，如果键重复无法插入 
```

#### 示例1

插入pair对象 并使用迭代器遍历

访问元素 iter->first

按key值自动排序

  ![image-20250924105332582](assets/image-20250924105332582.png) 



 

#### 示例2

插入key值相同的对象（key不能重复）

####     ![image-20250924105514435](assets/image-20250924105514435.png) 



#### 思考：

map的迭代器遍历是什么序遍历？

中序遍历



### 2.3 查找 

```c
红黑树以key作为查找的数据，返回的查找结果不是pair对象，而是value对象
[key]:
1) 找到key对应的value
2)如果key不存在 则插入键值堆 (key,0)    
3)[key]=值  修改key的value值    
```

![image-20250924105712941](assets/image-20250924105712941.png) 

#### 示例

```c++
通过[key]修改
key存在 则修改   不存在 则插入新键值对
例如：m[10086] = “小粉”;//插入键值对 10086 小粉
```

![image-20250924105952522](assets/image-20250924105952522.png)     





### 2.4 count成员函数

```c++
count(key)函数，count查找该key出现的次数，返回值可能是0或者1
0表示没有该key，1表示有而且数量就是1
例如：cout<<m.count(10086)
```



#### 示例

判断是否存在 

 ![image-20250924110205182](assets/image-20250924110205182.png)   



### 2.5 find成员函数

```c++
迭代器 find(key)    进行查找，find返回该key的迭代器对象
find函数的返回值是 如果找到了 返回的是pair对象的迭代器  如果没找到 返回end()的迭代器
    map<int,string>::iterator iter = m.find(10086);    
	//说明找到了
    if(iter != m.end())
    {
    	cout<<iter->first<<" "<<iter->second<<endl;
    }
```

#### 示例   

![image-20250924111655488](assets/image-20250924111655488.png) 



### 2.6 删除 

#### 2.6.1   m.erase(key)

```c++
按key删除
map删除元素，删除的是整个pair对象
```

##### 示例

![image-20250924111805168](assets/image-20250924111805168.png)    







#### 2.6.2  m.erase(迭代器)

 删除指定元素  从m中删除迭代器p指定的元素 

![image-20250924112025634](assets/image-20250924112025634.png) 

```c++
map<int,string>::iterator iter = m.find(10086);  
    if(iter != m.end())
    	m.erase(iter);
```

```c++
#include <iostream>
#include <map>
#include <string>
using namespace std;

int main() {
    // 1. 定义一个map容器，key为int类型，value为string类型
    ____________________________ studentMap;
    
    // 2. 向map中插入3个学生信息（学号，姓名）
    //    学号：101，姓名："张三"
    //    学号：102，姓名："李四" 
    //    学号：103，姓名："王五"
    ____________________________
    ____________________________
    ____________________________
    
    // 3. 使用迭代器遍历map，输出所有学生信息
    cout << "所有学生信息：" << endl;
    ____________________________
    ____________________________
    ____________________________
    
    // 4. 查询学号为102的学生姓名
    cout << "\n查询学号102的学生：" << endl;
    ____________________________
    ____________________________
    ____________________________
    
    // 5. 修改学号为101的学生姓名为"张三丰"
    ____________________________
    cout << "修改后学号101的学生姓名：" << ____________________________ << endl;
    
    // 6. 使用count判断学号104是否存在
    cout << "\n判断学号104是否存在：" << endl;
    if(____________________________) {
        cout << "学号104存在" << endl;
    } else {
        cout << "学号104不存在" << endl;
    }
    
    // 7. 删除学号为103的学生信息
    ____________________________
    
    // 8. 删除后再次遍历map，验证删除结果
    cout << "\n删除学号103后的学生信息：" << endl;
    ____________________________
    ____________________________
    ____________________________
    
    return 0;
}
```





```c++
#include <iostream>
#include <map>
#include <string>
using namespace std;

int main() {
    // 1. 定义一个map容器，key为int类型，value为string类型
    map<int, string> studentMap;
    
    // 2. 向map中插入3个学生信息（学号，姓名）
    //    学号：101，姓名："张三"
    //    学号：102，姓名："李四" 
    //    学号：103，姓名："王五"
    studentMap.insert(pair<int, string>(101, "张三"));
    studentMap.insert(pair<int, string>(102, "李四"));
    studentMap.insert(pair<int, string>(103, "王五"));
    
    // 3. 使用迭代器遍历map，输出所有学生信息
    cout << "所有学生信息：" << endl;
    for(map<int, string>::iterator it = studentMap.begin(); it != studentMap.end(); it++) {
        cout << it->first << ": " << it->second << endl;
    }
    
    // 4. 查询学号为102的学生姓名
    cout << "\n查询学号102的学生：" << endl;
    map<int, string>::iterator it = studentMap.find(102);
    if(it != studentMap.end()) {
        cout << "找到学生：" << it->first << " - " << it->second << endl;
    }
    
    // 5. 修改学号为101的学生姓名为"张三丰"
    studentMap[101] = "张三丰";
    cout << "修改后学号101的学生姓名：" << studentMap[101] << endl;
    
    // 6. 使用count判断学号104是否存在
    cout << "\n判断学号104是否存在：" << endl;
    if(studentMap.count(104) == 1) {
        cout << "学号104存在" << endl;
    } else {
        cout << "学号104不存在" << endl;
    }
    
    // 7. 删除学号为103的学生信息
    studentMap.erase(103);
    
    // 8. 删除后再次遍历map，验证删除结果
    cout << "\n删除学号103后的学生信息：" << endl;
    for(map<int, string>::iterator it = studentMap.begin(); it != studentMap.end(); it++) {
        cout << it->first << ": " << it->second << endl;
    }
    
    return 0;
}
```



### 2.7 自定义key类型 

#### 尝试：

自定义Person类型，有私有成员name，构造函数初始化name成员，

Person作为map的key类型。

#### 示例

```C++
#include <iostream>
#include <map>
#include <string>
using namespace std;

class Person
{
public:
    Person(const char* name):name(name)
    {
    }
	//自定义类型需要重载<才能作为map的key类型，而且需要是常函数，因为在源码中key作为常对象进行的比较（value不是常对象）
    bool operator<(const Person& other) const
    {
   		return name < other.name;
    }

    string getName() const
    {
    	return name;
    }
private:
    string name;
};

int main()
{
    map<Person, int> m;
    
    //map容器按key自动排序
    m.insert(pair<Person, int>(Person("jack"), 18));
    m.insert(pair<Person, int>(Person("rose"), 1));
    m.insert(pair<Person, int>(Person("tom"), 2));
    m.insert(pair<Person, int>(Person("jerry"), 3));
  
    for(map<Person, int>::iterator iter = m.begin();iter != m.end();iter++)
    {
    	cout<<iter->first.getName()<<" "<<iter->second<<endl;
    }
    return 0;
}
```

#### 总结

```c++
1.关联容器 键(key)值(value)对
    map底层实现是 红黑树
    
    map中不会出现重复的key  
	关联容器  通过对象(Key)找数据。
    
    红黑树
    (1)每个结点不是黑色就是红色
    (2)根结点必须是黑色的
    (3)红色结点的两个子结点必须都是黑色的，这保证了没有两个连续的红色节点相连
    (4)每个叶子结点都是黑色的(此处的叶子结点指的是空结点，也被称为NIL节点)
    (5)任意结点到其每个叶子结点的简单路径上，黑色节点的数量相同：确保了树的黑平衡性，即红黑树中每条路径上黑色结点的数量一致	
```



## 2.set集合

```c
set的数据结构原理也是红黑树
set 包含一个单一键 有效支持关于元素是否存在的查询•  //每个键只允许出现一次
• 所有得元素只有key没有value，value就是key
    
• 不允许出现键重复
• 所有的元素都会被自动排序
  不可以修改key
    
• 不能通过迭代器来改变set的值，因为set的值就是键
• map和set一样是关联式容器，它们的底层容器都是红黑树
当我们想存放不重复的数据，我们选择set。
增删改查近似：O(log N)
```



### 访问数据

```c++
1、遍历
2、判断一个数据存在不存在。
```

### 应用场景

```
优点：使用平衡二叉树实现，便于元素查找，而且保持了元素的唯一性，支持自动排序
缺点：每次插入元素，都需要调整红黑树，效率有一定的影响
适用场景：适用与经常查找一个元素是否在某集群中
```



#### 示例

```C++
#include<set>//set容器自己头文件
#include<iostream>
using namespace std;

int main()
{
    //创建set容器对象
    set<int> s;
    
    //插入数据
    s.insert(3);
    s.insert(1);
    s.insert(12);
    s.insert(6);
    s.insert(5);
    s.insert(10);
    s.insert(999);
    s.insert(10);//插入失败 不能插入重复的数据
    
    //定义set容器的迭代器
    set<int>::iterator it;
    for(it=s.begin ();it!=s.end ();it++)
    {
    	cout<<*it<<endl;
    }

    //find(key)返回key的迭代器
    set<int>::iterator iter = s.find(3);//查找3元素
    if(iter != s.end())
    	s.erase(iter);//删除找到的元素
    
    //size 返回容器内数据个数
    cout<<"s.size() "<<s.size()<<endl;//输出数据的数量
    
    //count(key) 返回key出现次数  返回结果 1 0  判断key是否存在
    cout<<s.count(10)<<endl;
    return 0;
}
```

  



### 其他常用函数

```c++
clear(); // 清除所有元素
count(key); // 返回某个值元素的个数
empty(); // 如果集合为空，返回true
erase(); //删除集合中的元素
```



# 二、函数对象/仿函数–了解

了解

## 1.概念

```c++
函数对象就是重载了函数调用操作符 () 的类对象。它可以像普通函数一样被调用
```



## 2.本质

仿函数本质上是一个重载了 `()` 运算符的类或结构体

自定义实现：

```c++
class Add 
{
public:
    int operator()(int a, int b)
    {
        return a + b;
    }
};

// 使用
Add add;
int result = add(3, 5);  // 看起来和函数调用一样！
```



### 1）相比普通函数调用的优势

可以作为参数传递

```c++
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

// 自定义仿函数，实现降序排序
struct Greater1 //名为 Greater1 的结构体，函数对象类 ---它是一个仿函数（函数对象）
{
   bool operator()(int a, int b) const 
    {
       return a >b;// a 大于 b，返回 true；否则返回 false。在排序算法里，若返回 true，意味着 a 应该排在 b 前面
   }
};

int main() {
    vector<int> numbers = {3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5};//c++11支持列表初始化

    // 使用自定义仿函数进行降序排序
    //c++ 算法函数  sort 接受三个参数：排序范围的起始迭代器、结束迭代器以及一个可选的比较函数
    //Greater1() 构建了一个 Greater1 类型的临时对象(调用它的默认构造函数)，并且把它当作比较函数传递给 sort 函数。
    //这就使得 sort 函数每次排序都按照 Greater1 仿函数所定义的规则来对元素进行排序，也就是降序排序。
    //sort 会多次调用这个函数对象，传入两个元素（a 和 b），并根据函数对象的返回值来决定排序的顺序。
    sort(numbers.begin(), numbers.end(), Greater1());

    //sort(numbers.begin(), numbers.end());//默认升序 底层机制：默认使用 std::less<int>

    // 输出排序后的结果
    for(unsigned int i=0;i<numbers.size();i++)
    {
        cout<<numbers[i]<<" ";
    }
    
   cout << endl;
    return 0;
}
```

### 2）标准库中一些预定义的函数对象

，如`less`、`greater`等。

```c++
less<int> 是 STL 提供的函数对象，表示 升序排列
greater<int> 是一个函数对象，表示 降序排列
```



```c++
#include <iostream>
#include <set>
using namespace std;

int main()
{
   
    // 创建set，使用less<int>升序排列（默认规则） 在 set内部排序时 被调用的
    set<int,less<int>> s = {1,2,8,4,5}; //less<int> 升序

    set<int>::iterator iter;
   for(iter=s.begin();iter!=s.end();iter++)
   {
       cout<<*iter<<" ";
   }
   
    return 0;
}
```

# 三、STL——适配器-了解 

容器适配器 = 现成容器 + 特定接口
普通的杯子（底层容器），给它加个盖子变成带吸管的杯子（适配器）

```c++
// 普通杯子（底层容器）
vector<int> v = {1,2,3,4,5};  // 什么功能都有

// 带吸管的杯子（适配器）
stack<int> s;  // 只能从顶部操作，像吸管喝水
```



```c++
概念：容器适配器（Container Adaptors）是一种特殊的容器类，它提供了特定的接口，通过封装现有的容器（如 vector、deque、list 等）来实现特定的数据结构。容器适配器本身并不拥有自己独立的数据存储结构，而是利用其他基础容器来管理元素
```

容器适配器主要有三个：`stack`（栈）、`queue`（队列）和 `priority_queue`（优先队列）。它们分别实现了后进先出（LIFO）、先进先出（FIFO）和优先级排序的功能。

## 1.stack

`stack` 是一种后进先出（LIFO）的数据结构。`stack` 默认使用 `deque` 作为底层容器。

函数

```c++
s.empty() //判断栈是否为空
s.size()  //返回栈中元素个数
s.pop()   //删除栈顶元素
s.top()   //返回栈顶元素，但是不删除
s.push(item) //在栈顶压入新的元素
```



```c++
第一个模板参数是栈存储的数据类型，第二个模板参数是基于存储结构的类型
stack<int> s;//默认使用deque作为存储结构
stack<int, vector<int> > s; //使用vector做为存储结构
stack<int, list<int> > s; //使用list做为存储结构
```



```C++
#include <iostream>
#include <stack>
using namespace std;

int main() {

    stack<int> s;//int是栈中存储的数据的类型 默认stack基于deque实现的

    //stack<int, vector<int> > s; //基于vector实现的stack（不是必须的） 注意 > >必须加空格，要不然认为是 >>运算符
    //stack<int, list<int> >s;

    //栈顶入栈
    s.push(1);
    s.push(2);
    s.push(3);//3

  //返回栈内元素个数
    std::cout << "Stack size: " << s.size() << std::endl;

  //返回栈顶元素
    std::cout << "Top element: " << s.top() << std::endl;

   //出栈 (出栈顶元素)
    s.pop();
    std::cout << "After pop, top element: " << s.top() << std::endl;

   //判断栈是否为空
    if (s.empty())
    {
        std::cout << "Stack is empty." << std::endl;
    } else
    {
        std::cout << "Stack is not empty." << std::endl;
    }

    return 0;
}

```



示例2：

```c++
#include <iostream>
#include <vector>
#include <stack>
using namespace std;

int main()
{
    //构建一个vector，不是必须的
    vector<int> v;
    for(int i = 0;i < 10;i++)
    {
        v.push_back(i);
    }
    //基于vevtor创建一个栈
    //第一个模板参数是栈存储的数据类型，第二个模板参数是基于存储结构的类型
    stack<int, vector<int> > s(v);//基于对象v中的数据创建一个栈对象，此时栈中有数据
    //又入栈10个数据，此时栈中有20个数据
    for(int i = 10;i < 20;i++)
    {
        s.push(i);
    }
    //只要栈不为空，就输出栈顶元素并出栈
    while(!s.empty())
    {
        cout<<s.top()<<endl;//19~0
        s.pop();
    }
    return 0;
}

```



## 2.queue

#### 排队

是一种先进先出（FIFO）的数据结构，就像排队一样，先进入队列的元素先出队。`queue` 默认使用 `deque` 作为底层容器。

`queue` 容器适配器 ,它依赖于底层容器来存储和管理元素，自身仅提供一组特定的接口（如 `push`、`pop`、`front`）来操作这些元素。因此，`std::queue` 必须有底层容器，但默认情况下不需要显式指定，除非你有特殊需求

```c++
#include <iostream>
#include <queue>
using namespace std;

int main() {

    //创建队列
   queue<int> q;

   //入队
    q.push(11);
    q.push(22);
    q.push(33);

   //返回队列中元素个数
    std::cout << "Queue size: " << q.size() << std::endl;//3

    //返回队头元素
    std::cout << "Front element: " << q.front() << std::endl;

    //队头出队
    q.pop();
    std::cout << "After pop, front element: " << q.front() << std::endl;

   //empty 判断队列是否为空
    if (q.empty())
    {
        std::cout << "Queue is empty." << std::endl;
    } else {
        std::cout << "Queue is not empty." << std::endl;
    }

    return 0;
}
```



下列程序的运行结果是9 7 5 3 1 5 ，请将横线处缺失程序补充完整（     ）

```c++
#include <iostream>
#include <deque>
#include <algorithm>
using namespace std;

typedef deque<int > D;

//函数模版
template< class T >
void f( T &s )//模版函数
{
   D::iterator it;
   for(int i=0;i<5;i++)
        s.push_front(2*i+1); //1  3  5  7  9

    //find 查找区间内是否有某个数据 返回迭代器
  s.push_back(*(find(s.begin(),s.end(), __5___ ));//尾插

  for(it=s.begin();it!=s.end();it++)//9 7 5 3 1 5
        cout<<*it<<" ";
}
int main()
{
  D S;
  f(S);
  return 0;
}
```





## 2.priority_queue

### 急诊

priority_queue是一种优先队列（使用堆（heap）数据结构来实现，默认是一个 最大堆（Max Heap），它会根据元素的优先级对元素进行排序，优先级最高的元素总是位于队列的顶部。**特点**：优先级高的先出，不是按插入顺序

`priority_queue` 默认使用 `vector` 作为底层容器

```
堆分为两种：
最大堆（Max Heap）：堆顶元素（根节点）是堆中的最大值。任意节点的值都大于或等于其子节点的值
        50
       /  \
     40    30
    /  \   /
  20   10 15
  
最小堆（Min Heap）：每个节点的值都小于或等于其子节点的值。
        10
       /  \
     20    30
    /  \   /
  40   50 35
```

### 理解

```c++
First in, Largest out（优先级最大先出） 元素按照一定的优先级被弹出，而不是按照它们被插入的顺序
即：先进队列的元素并不一定先出队列，而是优先级最大的元素最先出队列。
1)priority_queue 的默认行为，最大的元素具有最高优先级  最大的元素总是位于队列的顶部。  
2)当有新元素进入，它都会根据既定的排序规则找到优先级最高的元素，并将其移动到队列的队头；
  当 priority_queue 从队头移除出一个元素之后，它也会再找到当前优先级最高的元素，并将其移动到队头。
    
3)默认情况下,priority_queue 会以降序排列元素，即最大的元素会被放置在队列的前面  
```

```c++
#include <iostream>
#include <queue>
using namespace std;
int main() {
  
    //创建优先队列 大的优先（像急诊，病情重的先看）
    priority_queue<int> pq;

   //入队
    pq.push(3);//病最重
    pq.push(1);
    pq.push(2);

   //返回队列元素个数
    std::cout << "Priority queue size: " << pq.size() << std::endl;

   //获取队首(优先级最高)元素  特点：优先级高的先出，不是按插入顺序
    std::cout << "Top element: " << pq.top() << std::endl;//

   //对首出队
    pq.pop();//出队  3
    std::cout << "After pop, top element: " << pq.top() << std::endl;//

   //empty判断队列是否为空
    if (pq.empty())
    {
        std::cout << "Priority queue is empty." << std::endl;
    } else
    {
        std::cout << "Priority queue is not empty." << std::endl;
    }

    return 0;
}
```

### 自定义类型

重载< 运算符

```C++
#include <iostream>
#include <cstdio>
#include <queue>
#include <string>
using namespace std;

class Student
{
public:
    Student(string n, int a):name(n),age(a){}
    void show()const
    {
        cout<<name<<" "<<age<<endl;
    }
    bool operator <(const Student &other) const
    {
//      return name < other.name; //以name构建的大堆
        return age < other.age; //以age构建的大堆
    }
private:
    string name;
    int age;
};

int main()
{
    priority_queue <Student, vector<Student> > pq;
    pq.push(Student("asan",19));
    pq.push(Student("xixi",191));
    pq.push(Student("haha",119));
    pq.push(Student("hehe",120));
    pq.push(Student("heihei",1119));
    pq.push(Student("wuwu",911));
    while(!pq.empty())
    {
        pq.top().show();
        pq.pop();//出队，删除根节点
    }
    return 0;
}

```



## 总结

```C++
stack、queue、priority_queue
容器适配器都需要基于一个容器，不同容器适配器其基于的容器也不一样
1. stack：先进后出的数据结构，只需要在尾操作元素即可，其可关联三种容器；vector、list、deque（默认）
2. queue：先进先出的数据结构，需要在队头和队尾同时操作元素，所以其可以关联的容器有list和deque(默认)；
3. priority_queue: 优先队列 由于其在插入元素时根据优先级插入元素，插入位置不固定。一般只建立在vector(默认)和deque上
```



# 四、补充的容器-了解

## 1.multimap

`multimap` 和 `map` 是 C++ STL 中的两种关联容器，它们的核心区别在于是否允许 **重复的键**

```c++
允许键重复，一个键可以对应多个值。
基于红黑树实现，元素自动按键排序。
不支持 [] 运算符（因为键不唯一）
```

```c++
//课后看看

#include <iostream>
#include<map>
using namespace std;
int main()
{
	multimap<string, string> m;
	
	m.insert(pair<string, string>("peach", "桃子")); 
	m.insert(pair<string, string>("banan", "香蕉"));
	m.insert(pair<string, string>("banan", "吉吉"));
	cout << m.size() << endl;//3
	cout << m.count("banan") << endl;//2 key可以重复
 
	//遍历
 
	m.erase("banan");
 
	multimap<string, string>::iterator it = m.begin();
	while (it != m.end())
	{
		cout << (*it).first << "-->" << (*it).second << endl;
		++it;
	}
 
	it = m.find("peach");
	cout << (*it).first << "-->" << (*it).second << endl;
	return 0;
}
```



## 2.multiset

`multiset` 和 `set` 是 C++ STL 中的两种关联容器，它们的核心区别在于是否允许 **重复的元素**

```c++
允许存储重复的元素。基于红黑树实现，元素自动排序。插入重复元素时会被保留
```

###### 示例：课后看

```c++
#include <iostream>
using namespace std;
#include <set>

int main()
{
    multiset<int> s = {1,2,3,4,5,6,1,2,3};
    //1 1 2 2 3 3 4 5 6
    auto it = s.find(2);
    if(it != s.end())
        cout<<*it<<endl;//2
    it++;
    cout<<*it<<endl;//2
    it++;
    cout<<*it<<endl;//3
}
```



# 补充：for_each() 

`std::for_each` 是 C++ 标准库中的一个算法函数，用于对容器中的每个元素执行指定的操作,它是for循环的一种替代方案。

​                    

```c++
#include <algorithm>
template<typename InputIterator, typename Function>
Function for_each(InputIterator first, InputIterator last, Function fn);
 参数说明
    first：指向容器起始位置的迭代器。
    last：指向容器结束位置的迭代器（不包括该位置）。
    fn：一个可调用对象（如函数、函数对象或 Lambda 表达式），用于对每个元素执行操作。
     
 //std::for_each的优越性
// std::for_each更明确了整个循环语义，有利于编译器优化。它偏向于函数式编程，就是老老实实从first迭代到end，没有中途退出循环的break，没有直接跳下一步循环的continue。
//这个语义清清楚楚，编译器可以尽情优化。相反，如果使用传统的for循环 无法让编译器相信半途中是否会来个break/continue这样的操作。
```

####  实例

```c++
#include <iostream>
#include <vector>
#include <algorithm> // for_each 所在的头文件
using namespace std;

void print(int value) 
{
    cout << value << " ";
}

int main() {
    vector<int> vec = {1, 2, 3, 4, 5};

    // 使用普通函数
    for_each(vec.begin(), vec.end(), print);
    //for(遍历容器)
    //{
        
       // printf();
   // }

    return 0;
}
```



# 五、c++类型转换   

c++不提倡强转   

```c++
让类型转换更安全、明确
```



## 1.static_cast-静态类型转换

```c++
static_cast<转成的类型>(被转的) 静态类型转换 所谓的静态,即在编译期内即可决定其类型的转换,做类型检查 
    运行时不做类型检查所以有安全隐患
等同于C语言强制类型转换，通常用于将一个较大类型转换成一个较小的类型，告诉编译器我们知道且不在乎精度损失。
只适用于基本类型；
```

示例

```c++
#include <iostream>

using namespace std;
int main()
{
    double pi = 3.14159;

    //<转成的类型>(被转的)
    int a = static_cast<int>(pi);

    cout<<a<<endl;//
    cout<<pi<<endl;//
    
    return 0;
}
```



## 2. ==dynamic_cast--动态类型转换==（重点）

将父类类型的指针转换成子类类型的指针，要求父类中必须有虚函数。

转换失败返回NULL

```c++
 dynamic_cast<转成类型>(被转)

向上类型转换(上行转换)
	所谓向上类型转换，是指取一个对象的地址，将其作为基类的地址处理，因为继承树是以基类为顶点的
	子类转父类  向上类型转换  安全   
	此种转换无需显式类型转换，正是利用这一性质从而实现了多态性  
	例如： Father *p=new Child   //隐式
 
    
向下类型转换(下行转换)
	即按继承树向下转换，转换时会有多种选择，需显式类型转换dynamic_cast<type>  
	父类转子类  向下类型转换  不安全  向下转换后派生类自己的方法和属性丢失
  	例如：Child *p = new Father  
      
// 进行上行转换（把派生类的指针或引用转换成基类)
//进行下行转换（把基类指针或引用转换成派生类) 
```

![image-20250924143538198](assets/image-20250924143538198.png) 





```c++

#include <iostream>

using namespace std;

class Father
{
public:
    virtual  void eat(){cout<<"father eat..."<<endl;}
};

class child:public Father
{
public:
    void eat(){cout<<"child eat.."<<endl;}
    void play(){cout<<"child play ..."<<endl;}
};
//多态
void fun(Father *p)//Father *p=&x  //上行转换
{
    p->eat();//多态
    
    //p->play();//错误
    
    // 注意：dynamic_cast  下行转换 父类中必须有虚函数
    child *pc = dynamic_cast<child *>(p);//转换成功
    if(NULL==pc)
    {
        cout<<"fun 转换失败"<<endl;
    }
    else
    {
        cout<<"fun转换成功"<<endl;//输出
    }
    
    pc->play();//child play ...
}
int main()
{
    child x;
    fun(&x);
    return 0;
}
```

 

## 3.const_cast

const_cast<>() 去掉const

```c++
只能对 指针 或者引用之间 使用 （<只能引用/指针>）
```

示例

```c++

#include <iostream>

using namespace std;

void fun(const char* p)//const char*  p=str
{
    //*p = 'x';//错误  *p 只读
    cout<<p<<endl;

    //去掉const的字符串
    char *q = const_cast<char*>(p);
    *q = 'x';//可以
    cout<<q<<endl;
   
}
int main()
{
    char str[]="good good study";
    fun(str);
}
```





## 4.reinterpret_cast

```c++
reinterpret_cast<转成的类型>(被转的)  任意两种指针类型转换 以及指针与数值类型之间转换--强大 
//interpret  是解释的意思,reinterpret  即为重新解释   最不安全 不建议用
```

示例

```c++
#include<iostream>
using namespace std;

int main()
{
    char *q="hello";
    int *p = reinterpret_cast<int*>(q);
}

```

总结：

```c++
建议1：程序员要清楚的知道:  要转的变量，类型转换前是什么类型，类型转换后是什么类型。转换后有什么后果。
建议2：一般情况下，不建议进行类型转换
```



## 5.小插曲 explicit 

explicit用来防止由构造函数定义的隐式转换。

### 5.1隐式转换：

可以用单个实参来调用的 构造函数定义了从形参类型到该类类型的一个隐式转换。

示例：

```c++
#include <iostream>
#include<string>
using namespace std;


class Person
{
public:

    void show()
    {
        cout<<name<<endl;
        cout<<age<<endl;
    }

    Person(const char* name):name(name),age(0)
    {
       cout<<"有参构造  参数 string..."<<endl;
    }

    Person(int age):age(age)
    {
        cout<<"有参构造 参数int"<<endl;
    }
  private:
    string name;
    int age;
};
int main()
{
//隐式转换为匿名对象Person("xiaoming")
    Person p2="xiaoming";//有参构造  参数 string...

    //隐式转换为匿名对象Person(10)
   Person p3 = 10;//有参构造 参数int

    return 0;
}

```

 





示例：
看下面的代码，能不能促发隐式转换—不可以  不可以
		

```c++
	#include <iostream>
	#include <string>
	using namespace std;

	class Test
	{
	private:
		int a ;
		string s;
	public:
		Test(int a, string s ):a(a)
		{
			cout<<a<<endl;
		}

	};
	int main()
	{
       
		Test a = 10;//不能  
		return 0;
	}
```


​	

-----------------------------------------------

看下面的代码，能不能促发隐式转换   能
		

```c++
	#include <iostream>
	#include <string>
	using namespace std;

	class Test
	{
	private:
		int a ;
	public:
		Test(int a, string s = "farsight"):a(a)
		{
			cout<<a<<endl;
		}

	};
	int main()
	{
       
		Test a = 10;//可以  Test(10)
		return 0;
	}
```

通过一个参数就能调用构造函数的时候，就能促发隐式转换



隐式转换不是一无是处。

```C++
void fun2(string s)//
{}

int main()
{
    string s = "hello";
    fun2("hello");//const char*
    return 0;
}
```



### 5.2 去掉 禁止隐式转换 

关键字explicit

​	示例	

```c++
	#include <iostream>
	#include <string>
	using namespace std;
	class Person
	{
	private:
		int age;
		string name;
	public:
		Person()
		{
			cout<<"no arg"<<endl;
		}
	explicit Person(int age):age(age)
	{
		cout<<"int arg"<<endl;
	}
	
	explicit Person(const char* name):name(name)
	{
		cout<<"string arg"<<endl;
	}
};

int main()
{
	Person p = 10;
	Person p2 = "farsight";
	return 0;
}
```

总结：	

```c++
1.explicit的优点是可以避免不合时宜的类型变换，缺点无。
2.被声明为explicit的构造函数通常比其non-explicit兄弟更受欢迎。
   因为它们禁止编译器执行非预期（往往也不被期望）的类型转换。   
3.除非有一个好理由允许构造函数被用于隐式类型转换，否则要把它声明为explicit。
```


****************************************************



#### 笔试题：

```c++
#include<iostream>
using namespace std;
class A
{
public:
    A(){  cout<<"0"<<endl; }//
    A(int a){ cout<<"1"<<endl; }//
    A(const A& other){cout<<"4"<<endl;}//
    A& operator = (const A& a)//
    {
        cout<<"2";
        return *this;
    }
    A& operator = (int a)//
    {
        cout<<"3";
        return *this;
    }
};
int main()
{
    A a1;//
    A a2 = 10;/

    a1 = a2;//

    A a3 = a1; 

    a1 = 20;//
}
```



#  六、C++11新特性

之前学习的C++语法是C++ 1998年的版本，C++11是指2011年的C++版本。

新标准的主要目标是：

使语言更为统一，更易于学习。
使标准库更简单、安全、使用更高效。
使编写高效率的抽象和库变得更简单。



## 1.查看c++版本 --了解

```c++
 __cplusplus
     
```

## 2.各个版本-了解

```c
199711L：表示C++98或C++03标准。
201103L：表示C++11标准。
201402L：表示C++14标准。
201703L：表示C++17标准。
202002L：表示C++20标准。
```



## 3.项目文件设置：支持c++ 11标准

```c
项目的.pro文件中 添加 CONFIG += C++11
```



## 1.nullptr 空指针 --了解

```c++
C++11中新加入的字面值表示不指向任何对象的空指针，以前我们常常用一个预定义的宏NULL来表示空指针，
NULL的宏定义是0，但是0是一个整数，如果重载函数形参为int* n和int n，如果传入NULL不知道是调用哪个重载函数。
nullptr就是空指针的，这样就会调用int* n
新标准推荐使用nullptr而不是NULL
NULL直接默认传入的是整型变量  所以在C++中使用nullptr相对是比较保险的
```



```c++
首先NULL和nullptr都能代表空指针，但是在C++中代表的含义是不同的，NULL被定义为整型变量0或者直接就是由0转化成的void*。它的定义代码如下：

#ifndef NULL
#ifdef __cplusplus
#define NULL 0
#else
#define NULL ((void *)0)
#endif
#endif
在C++中优先将NULL定义为int型的0，而nullptr直接默认为void*。
    
//实例   
#include<iostream>
using namespace std;


void func(void*  t)
{
    cout << "func1" << endl;
}


void func(int  i)
{
    cout << "func" << endl;
}
int main()
{
    func(NULL);//func 
    func(nullptr);//fun1
    return 0;
}

```



## 2.列表初始化 

C++11中全面加入了列表初始化的功能，包括对vector，map，值类型，struct等等都可以使用列表初始化，
还可以在函数中返回一个花括号括起来的列表，而在这之前我们只能对数组进行列表初始化：
//数组列表初始化

```c++
int xx[5]={1,2,3,4,5};
int yy[]={6,7,8,9,0};
```

//列表初始化还可以用结构体

```c++
typedef struct Str
{
int x;
int y;
}Str;
Str s = {10,20};
```

//列表初始化类,必须是public成员,如果含有私有成员会失败

```c++
class Cls
{
public:
int x;
int y;
};
Cls c = {10,20};
```

//vector不仅可以使用列表初始化，还可以使用列表进行赋值，数组不能用列表赋值

```c
C++11中全面加入了列表初始化的功能
    a、vector不仅可以使用列表初始化，
   	 vector<int>v1={1,2,3,4,5,6,7,8,9}; // 初始化

	b、使用列表进行赋值，数组不能用列表赋值
        vector<int>v2;
        v2={3,4,5,6,7}; //赋值

    c、用函数返回初始化列表
        vector<int> getVector()
        {
        	return {1,2,3,4,5};
        }

        int main()
        {
            vector<int> v = getVector();
            cout<<v[0]<<v[1]<<v.size()<<endl;
            return 0 ;
        }
```

 

###### 示例：

```c++
vector<int>v1={1,2,3,4,5,6,7,8,9}; // 初始化
vector<int>v2;
v2={3,4,5,6,7}; //赋值

//map列表初始化   用函数返回初始化列表 同vector
map<string ,int> m = {
{"x",1},
{"y",2},
{"z",3}
};
```





## 3.auto自动类型推导（不能推导数组）--掌握

auto是一种类型推导关键字，用于让编译器自动推导变量的类型。它的主要作用是简化代码，避免显式声明复杂的类型。

编程时常常需要把表达式的值赋值给变量，这就需要声明变量的时候清楚的知道表达式的类型。然后做到这一点并非那么容易，有时根本做不到

```c++
格式：auto 变量名=初始值 //把类型这种细节外包给编译器”，你专心写逻辑

1.auto自动类型推导（不能推导数组）
auto x = 20; // x 是int
auto y = 3.14; // y 是double

2.auto用于遍历容器
vector<int > v;
//vector<int>::iterator iter;
auto iter; 迭代器遍历时，自动识别迭代器变量类型
for(iter=v.begin();iter!= v.end();iter++)
{
}
例如：
#include <iostream>
#include <vector>
#include <string>
using namespace std;

int main()
{
    vector<int> v;
    v.push_back(10);
    v.push_back(20);
    v.push_back(30);
    
    //auto根据begin()返回的类型 自动推导出iter类型
    for(auto iter = v.begin(); iter != v.end(); ++iter)
    {
        cout<<*iter<<endl;
    }
    cout<<"-----------------"<<endl;
    auto iter = v.begin();
    while(iter != v.end())
    {
        cout<<*iter<<endl;
        ++iter;
    }
    return 0;
}
    

2.范围for语句(增强for语句)  ---重点 选择题
    //提供了一种简洁的方式来遍历容器或数组中的每一个元素
    
//for循环新用法——基于范围的for循环  ---重点
for(元素类型 元素对象 : 容器对象)//元素对象是容器内的每个元素
{
//遍历
}

1）遍历数组
int arr[] = {1,2,3,4,5};

//auto i 表示每次从 arr 中取出一个元素，按值拷贝给变量 i  i 是 arr 中元素的副本，修改 i 不会影响原容器中的元素。
for(auto i : arr)////i也叫范围变量 
{
    i=6;
}

 for(auto i : arr)//
 {

     std::cout << i << std::endl;//如果i是引用（auto &i）可以修改变量的值  如果 i 是引用（auto &i）可以修改变量的值”
 }

2）遍历字符串
std::string str = "hello world";
for(auto ch : str)//ch是str内的每个元素
{
	std::cout << ch << std::endl;
}


2）遍历stl容器
vector<int> v = {1,2,3,4,5};
for(auto  i : v)
{
	std::cout << i << std::endl;
}

3）迭代器的类型推导

for(map<string, int>::iterator iter = m.begin();iter != m.end();iter++)
{
        //iter.是调用迭代器自己的成员
        //iter->调用iter指向的pair对象的成员
    	cout<<iter->first<<" "<<iter->second<<endl;
}
for(auto it = vcInt.begin(); it != vcInt.end(); ++it)
{
        cout<<*it<<endl;
}

std::map<int,int> m = { {1,1},{2,2},{3,3} };
for(auto i : m)
{
	std::cout << i.first << i.second << std::endl;
}  
```

## 4. decltype-了解

### 4.1.为什么要使用decltype

```ini
decltype = declare type（声明类型）
它的作用：获取表达式的类型，但不执行表达式//"告诉我这个表达式是什么类型，但不要执行它
例如：
int x = 10;
decltype(x) y = 20;  // y 的类型就是 x 的类型（int）
```

### 4.2.decltype的使用方法

```c++
1）获取变量类型
 #include <iostream>
using namespace std;

int main() 
{
    int a = 10;
    double b = 3.14;
    
    decltype(a) c = 20;      // c 是 int 类型
    decltype(b) d = 2.71;    // d 是 double 类型
    
    cout << "c的类型: " << typeid(c).name() << endl;  // 输出: i (int)
    cout << "d的类型: " << typeid(d).name() << endl;  // 输出: d (double)
    
    return 0;
}   

2）获取表达式的类型
    int main()
{
    int x = 5;
    double y = 3.0;
    
    decltype(x + y) z;      // z 的类型是 x+y 的类型（double）
    z = x + y;              // z = 8.0
    
    decltype(x * y) w = x * y;  // w 是 double 类型
    
    return 0;
}

3)括号的影响
    int main() {
    int x = 10;
    
    decltype(x) a = x;      // a 是 int
    decltype((x)) b = x;    // b 是 int&（引用类型）
    
    a = 20;  // 不影响 x
    b = 30;  // 会修改 x 的值
    
    cout << "x = " << x << endl;  // 输出: x = 30
    
    return 0;
}

4)与const结合
    int main() 
{
    const int x = 10;
    
    decltype(x) y = 20;     // y 是 const int
    // y = 30;              // 错误！y 是常量
    
    decltype(x) z = x;      // z 也是 const int
    
    return 0;
}

应用 获取函数返回值类型
    
    #include <iostream>
using namespace std;

int func()
{
    return 42;
}

int main() 
{
    // 获取函数的返回类型
    decltype(func()) x = 100;  // x 是 int 类型
    
    cout << x << endl;  // 输出: 100
    
    return 0;
}
```

### 应用：

##### **简化复杂类型声明**（最实用）

```c++
map<std::string, vector<pair<int, double>>>::iterator it; //传统写法
map<std::string, vector<std::pair<int, double>>> complexMap;
decltype(complexMap)::iterator it;  // 自动推导复杂类型
```



### 4.3.decltype与auto的区别

```ini
特性			auto				decltype
推导依据	根据初始化值推导	根据表达式类型推导
是否执行	执行表达式获取值	不执行表达式，只分析类型
常用场景	简化变量声明	     模板编程、复杂类型声明

例如：
int main() 
{
    int x = 10;
    
    // auto：执行表达式，推导结果类型
    auto a = x + 5.5;        // a 是 double，值为 15.5
    
    // decltype：不执行表达式，只分析类型  
    decltype(x + 5.5) b;     // b 是 double，但未初始化
    b = x + 5.5;             // 现在 b = 15.5
    
    return 0;
}
```



## 4.array数组

```c++
 C++ 里，vector、array和传统数组存在以下区别：//孙子 爸爸 爷爷
1. 定义与初始化
	传统数组：定义时需要明确指定大小，且大小在编译阶段就固定了。初始化方式较为直接。
		例如：
			int arr[5] = {1, 2, 3, 4, 5};
	std::array：它是 C++11 引入的容器，同样需要在编译时确定大小。不过它有更统一的接口
		例如：
			#include <array>
			std::array<int, 5> arr = {1, 2, 3, 4, 5};//创建一个有5个int成员的对象
	std::vector：属于动态数组，大小可以在运行时改变。初始化时可以不指定大小，也能指定初始大小和值。
		例如：
		#include <vector>
		std::vector<int> vec = {1, 2, 3, 4, 5};

2. 大小灵活性
    传统数组：大小固定，一旦定义就无法改变。
    std::array：大小在编译时确定，同样不可改变。
    std::vector：能够动态调整大小，可通过push_back、pop_back、resize等方法改变元素数量。
    
3. 内存管理
    传统数组：由栈内存分配，其生命周期取决于所在的作用域。当离开作用域时，数组内存会自动释放。
    std::array：同样在栈上分配内存，生命周期受作用域限制。
    std::vector：在堆上分配内存，会自动管理内存。当添加或移除元素时，vector会根据需要重新分配内存。
    
4. 功能和接口	
    传统数组：只有基本的数组操作，像通过下标访问元素，没有自带的成员函数。
    std::array：提供了一些成员函数，如size()、empty()、fill()等，并且支持迭代器。
    std::vector：拥有丰富的成员函数，如push_back()、pop_back()、erase()、insert()等，方便对元素进行操作。
    
5. 性能
    传统数组：由于没有额外开销，访问速度最快。
    std::array：与传统数组性能相近，只是多了一些成员函数的开销。
    std::vector：动态调整大小会带来一定的性能开销，不过在大多数情况下，这种开销可以忽略不计。
```

### 实例

```C++
#include <iostream>
#include <array>

using namespace std;

int main(void)
{

  std::array<int, 5> arr = {1, 2, 3, 4, 5};////创建一个有5个int成员的对象 栈上 编译阶段静态分配
    
  std::cout << "array values: ";

	//遍历
	for (auto it = arr.begin(); it != arr.end(); ++it) 
    {
   		std::cout << *it << " ";
  		}
 	 std::cout << std::endl;


  return 0;
}
```



## 6. ==移动语义==-掌握

- **移动语义**是一个总的概念，定义了如何在C++中高效管理资源，主要是通过转移资源而非复制。
- **移动构造**是实现移动语义的一种具体方式，通过定义移动构造函数，类可以支持资源的转移

### 6.1 右值

确切的说 C++ 中左值和右值的概念是从 C 语言继承过来的
通常情况下，判断某个表达式是左值还是右值，最常用的有以下 2 种方法

1）可位于赋值号（=）左侧的表达式就是左值；反之，只能位于赋值号右侧的表达式就是右值

```c++
int a = 5;
5 = a; //错误，5 不能为左值
其中，变量 a 就是一个左值，而字面量 5 就是一个右值
    
//C++ 中的左值也可以当做右值使用，例如：
int b = 10; // b 是一个左值
a = b; // a、b 都是左值，只不过将 b 可以当做右值使用
```

2)有名称的、可以获取到存储地址的表达式即为左值；反之则是右值

```c++
const int &c = 10;//常规的引用 称为左值引用    c=  //错误
```



### 6.2 右值引用

可以修改对象

```c++
C++11 标准新引入了另一种引用方式，称为右值引用，用 "&&" 表示。
和声明左值引用一样，右值引用也必须立即进行初始化操作，且只能使用右值进行初始化
```

右值引用用来绑定将要销毁的对象。

1 右值引用可以绑定常量

2 右值引用可以绑定表达式求值过程中创建的临时对象

#### 实例

```C++
int && a = 10;//正确  声明a为10的引用 右值引用   const int &a=10
a = 99;
cout<<a<<endl;//99

int num;//是左值   
//int && a = num;  //错误   右值引用不能初始化为左值 如果一定要左值初始化 怎么办？
```

### 6.3 .move函数

使用move函数是告诉编译器，有一个左值，但希望像右值一样处理它。

一旦一个左值被move函数操作过，那么它原来的值就不能保证还存在了。但是我们仍然可以给它赋一个新的值。

```C
int main()
{
    int num = 10;//a是左值
    int &&a = move(num);//num被移动之后，num原来的值就不能保证还存在了
    cout<<a<<endl;
    return 0;
}
```

### 6.4 移动构造函数

#### 6.4.1 概念

**移动构造函数**是实现移动语义的具体方式之一，用于高效转移资源，避免不必要的复制

移动构造可以默认生成（生成的前提条件有点多）

```c++
深拷贝就是在拷贝对象时，如果被拷贝的内部还有指针指向其它资源，自己需要重新开辟一块新内存资源，而不是简单的赋值
移动语义：可以理解为转移所有权，之前的拷贝是对于别人的资源，自己重新分配一块内存来复制对方资源，而对于移动语义，类似于转让或者资源窃取的意思，将那块资源转为自己所拥有，别人不再拥有也不会再使用，通过C++11新增的移动语义可以省去很多拷贝负担
```

#### 6.4.2 语法格式

```c++
MyClass(MyClass&& other) noexcept //other 是被移动的对象
//noexcept（可选）：表示移动构造函数不会抛出异常，通常建议添加以提高性能(编译器不需要为该函数生成异常处理代码（如栈展开和异常表)  
    //异常处理机制会引入额外的运行时开销，包括：维护异常处理表;在抛出异常时执行栈展开（调用析构函数）
```



#### 6.4.3 调用时机

```c++
std::move显式移动对象时
例如：
MyClass obj1;
MyClass obj2 = std::move(obj1); // 移动构造函数被调用
//移动 拷贝
```



##### 实例

 std::move的本质就强制类型转换，它无条件地将实参转为右值引用类型，继而用于移动语义

```C++
#include<iostream>
#include<cstring>
using namespace std;

class myString
{
    public:
        myString(const char* str)
        {
            //获取实参字符个数
            length = strlen(str)+1;

            //申请存储字符串堆空间
            ptr = new char[length];

            //存储字符串
            strcpy(ptr,str);
        }

        //自定义拷贝构造 不是简单值拷贝
        //深拷贝
        myString(const myString &other)
        {
            //获取存储字符串空间个数
            this->length = other.length;

            //申请新堆空间
            this->ptr = new char[length];

            //拷贝字符串
            strcpy(ptr,other.ptr);

            cout<<"拷贝构造"<<endl;
        }

        //移动构造函数    仅接受右值 默认的移动构造函数实际上跟默认的拷贝构造函数一样，都是“浅拷贝”。通常情况下，必须自定义移动构造函数
        myString(myString && other)//myString &&other = move(s1)
        {
            this->ptr= other.ptr;
            other.ptr=nullptr;//nullptr C++11里的空
            std::cout<<"move "<<endl;
        }

        void show()
        {
            cout<<ptr<<endl;
        }

        //释放堆空间
        ~myString()
        {
            delete []ptr;
        }
        char *ptr;//指向存储字符串的堆空间
        int length;//记录字符串长度 堆空间个数

};
int main()
{
    myString s1("are you ok?");
    s1.show();

    cout<<(void*)s1.ptr<<endl;

    //s2 是通过移动构造函数创建的新对象 对象 s1 变成了一个“移动对象”，因为它的资源被转移了。此时，s1仍然是一个有效的对象，但其资源可能已经被设置为 nullptr
    myString s2 = move(s1);//move 可以将对象标记为“可移动” 自动调用移动构造函数 完成资源掠夺
    s2.show();//are you ok?

    cout<<(void*)s2.ptr<<endl;
    cout<<(void *)s1.ptr<<endl;//空

}
```



#### 移动语义实现

![image-20250924164206387](assets/image-20250924164206387.png) 

 

  



### 6.5.移动赋值运算符重载

默认赋值运算符重载 浅拷贝

自定义运算符重载 深拷贝

```C++
#include <iostream>
using namespace std;
class A
{
public:
    A(int size):size(size)
    {
        data = new int[size];
    }
    A(){}

    //赋值运算符重载函数
   A& operator=(A& a)
    {
       if(this!=&a)
       {
           size = a.size;
           data= new int[size];
           memcpy(data, a.data,size);
           std::cout<<"赋值运算符重载函数"<<std::endl;
       }
        return *this;
    }

    ~A()
    {
        if(data!= nullptr)
        {
            delete [] data;
        }
    }
    int *data;
    int size;
};
int main(int argc, const char * argv[])
{
    A a(10);
    A b(20);
    a= b;//调用赋值运算符重载函数

    return 0;
}
```

#### 添加移动赋值运算重载

资源掠夺

```C++
#include <iostream>
using namespace std;
class A
{
public:
    A(int size):size(size)
    {
        data = new int[size];
    }
    A(){}

#if 0
    //赋值运算符重载函数
    A& operator=(A& a)
    {
        if(this!=&a)
        {
            size = a.size;
            data= new int[size];
            memcpy(data, a.data,size);
            std::cout<<"赋值运算符重载函数"<<std::endl;
        }
        return *this;
    }
#endif

    //移动赋值运算符重载函数
    A& operator=(A&& a)
    {
        if(this!=&a)
        {
            size = a.size;
            data= a.data;
            a.data = nullptr;
            std::cout<<"移动赋值运算符重载函数"<<std::endl;
        }
        return *this;
    }


    ~A()
    {
        if(data!= nullptr)
        {
            delete [] data;
        }
    }
    int *data;
    int size;
};
int main(int argc, const char * argv[])
{
    A a(10);
    A b(20);
    cout<<a.data<<endl;
    cout<<b.data<<endl;
    a= move(b);//调用赋值运算符重载函数
    cout<<a.data<<endl;
    cout<<b.data<<endl;//0

    return 0;
}
```

### 6.6.默认移动操作

#### 6.6.1 C++默认的成员函数

```ini
c++ 类中有默认成员函数，它们是：

(1)构造函数
(2)析构函数
(3)拷贝构造函数
(4)赋值重载
(5)取地址重载
   
在 c++11 中新增了两个：
(7)移动构造函数
(8)移动赋值运算符重载。    
```

#### 6.6.2 默认移动生成条件--了解

```ini
移动构造生成条件：类中没有显式声明移动构造函数、拷贝构造函数、赋值运算符重载、析构函数。
移动赋值生成条件：类中没有显式声明移动赋值运算符、拷贝构造函数、赋值运算符重载、移动构造函数、析构函数。
```



#### 6.6.3  默认移动构造和移动赋值默认行为-了解

```C++
默认生成的移动构造函数和移动赋值函数可以用于内置类型和自定义类型。
对内置类型（int、float。。）的成员会完成浅拷贝；对于自定义类型的成员，调用其移动构造函数（如果存在），否则调用 拷贝构造函数
```





## 7.==智能指针== ---重点

### 7.1 ==悬空指针==

#### 定义

悬空指针是指一个指针指向的内存已经被释放或无效，但指针仍然保留着该内存地址。这种情况下，指针指向的内存区域可能已经被系统回收或重新分配，访问该指针会导致未定义行为（如程序崩溃、数据损坏等）。

```c++
//1.释放内存后 指针未置空
int *ptr = new int(10);
delete ptr; // 释放内存
// ptr 现在是一个悬空指针   ptr=NULL

//2.返回局部变量的地址
int* getLocalPointer() {
    int x = 10;
    return &x; // 返回局部变量的地址
}
int *ptr = getLocalPointer(); // ptr 是悬空指针

```

#### 如何避免悬空指针？

```c++
1.释放内存后置空指针
2.避免返回局部变量的地址
3.使用智能指针替代裸指针
```



### 7.2 什么是智能指针？

智能指针(类)--都能避免内存泄漏

```c++
智能指针能够确保正确的销毁动态分配的对象。
智能指针就是一个类，是存储指向动态分配（堆）对象指针的类，当超出了类的作用域时，
类会自动调用析构函数自动释放资源。
智能指针的作用原理就是在函数结束时自动释放内存空间，不需要手动释放内存空间。
```

#### 实例：

Stu  *p;

p = new Stu;

delete p;//忘记delete 析构不会调用





### 7.3  如何使用

```c++
需要添加：
CONFIG += C++11
#include <memory>
```



### 7.4 智能指针分类

智能指针是个模板类，可以指定类型，传入指针通过构造函数初始化 当超出了类的作用域是，类会自动调用析构函数

```c++
C++ 标准模板库 STL（Standard Template Library） 一共给我们提供了四种智能指针：auto_ptr（抛弃）、unique_ptr、shared_ptr 和 weak_ptr
```


shared_ptr允许多个指针指向同一个对象，unique_ptr则“独占”所指向的对象



#### 7.4.1 auto_ptr  --了解

```c++
auto_ptr是这样一种指针：它是“它所指向的对象”的拥有者。这种拥有具有唯一性，即一个对象只能有一个拥有者，严禁一物二主。
当auto_ptr指针被摧毁时，它所指向的对象也将被隐式销毁，即使程序中有异常发生，auto_ptr所指向的对象也将被销毁。

（c++98的方案，c++ 11已经抛弃）采用所有权模式。缺点是：存在潜在的内存崩溃问题！
实例：
auto_ptr<string> p1(new string("hello baby!"));//int a(b)
auto_ptr<string> p2;
p2=p1;
cout<<"p2："<<*p2<<endl;
cout<<"p1："<<*p1<<endl;//没结果
auto_ptr不会报错.此时不会报错，p2剥夺了p1的所有权

所以auto_ptr的缺点是：存在潜在的内存崩溃问题！
总结：
1）生命周期结束时，销毁指向的内存空间；（避免只借不还的现象出现）
2）不能指向堆数组，只能指向堆对象（变量）；（若需要使用堆数组，我们可以自己实现内存回收机制）
3）一片堆空间只属于一个智能指针对象；或者，多个智能指针对象不能指向同一片堆空间；（避免多次释放同一个指针；）
```



#### 7.4.2 unique_ptr-了解

```c++
（替换auto_ptr）unique_ptr实现独占式拥有或严格拥有概念，
保证同一时间内只有一个智能指针可以指向该对象。
它对于避免资源泄露(例如“以new创建对象后因为发生异常而忘记调用delete”)特别有用。采用所有权模式。

实例：
unique_ptr<string> p1(new string("hello baby!"));//int a(b)
unique_ptr<string> p2;
p2=p1;//报错
cout<<"p2："<<*p2<<endl;
cout<<"p1："<<*p1<<endl;
编译器认为p2=p1非法，避免了p1不再指向有效数据的问题。因此，unique_ptr比auto_ptr更安全

总结：
一个指针对象指向一片内存空间，不能拷贝构造和赋值（auto_ptr 的进化版，没有使用权的转移）；
```



####  7.4.3 ==shared_ptr==  ---重点

强引用

##### 1)概念

```c++
shared_ptr是 C++ 的共享所有权智能指针，多个shared_ptr可以共同拥有同一个对象，通过引用计数自动管理内存生命周期。
    //该对象和其相关资源会在“最后一个引用被销毁”时候释放。
    
shared_ptr的原理：是通过引用计数的方式来实现多个shared_ptr对象之间共享资源。
1. shared_ptr在其内部，给每个资源都维护着一份计数，用来记录该份资源被几个智能指针对象共享。
3.智能指针脱离作用域，则引用计数减1    
2.引用计数为0，则释放内存资源
```

##### 2）引用计数

多个智能指针可以指向相同对象(引用计数)

###### 实例

```c++
#include <iostream>
#include <memory>
using namespace std;

int main()
{
    shared_ptr<int> p1(new int);//智能指针p1 指向一块整型的堆空间
    cout<<p1.use_count()<<endl;//返回当前空间的引用计数  1

    {
        shared_ptr<int> p2=p1;//智能指针p2也指向堆空间
        cout<<p2.use_count()<<endl;//2
    }//p2自动消亡
    
    cout<<p1.use_count()<<endl;//1

    return 0;
}
```

##### 3）智能指针具体应用

###### 实例


```c++
#include <iostream>
#include <memory>//智能指针添加头文件
#include<string>
using namespace std;

class Test
{
public:
    Test(string s):str(s)
    {
        cout<<str<<" 构造.."<<endl;
    }
    ~Test()
    {
        cout<<str<<" 析构"<<endl;
    }
    void show()
    {
        cout<<"show:"<<str<<endl;
    }
private:
    string str;
};
int main()
{
   // Test *p = new Test("hello");//
  
    shared_ptr<Test>  t1(new Test("hello"));//
 }
```

![image-20250924153640355](assets/image-20250924153640355.png) 





##### 4)  shared_ptr缺点

循环引用问题

```c++
#include <iostream>
#include <memory>
#include<string>
using namespace std;

class B;//前置声明

class A
{
public:
    A()
    {
        cout<<"A 构造..."<<endl;
    }
    ~A()
    {
        cout<<"A 析构"<<endl;
    }
    shared_ptr<class B> pb;//A中引用 B
};

class B
{
public:
    B()
    {
        cout<<"B 构造..."<<endl;
    }
    ~B()
    {
        cout<<"B 析构"<<endl;
    }
    shared_ptr<class A> pa;//B中引用A
};

int main()
{
    shared_ptr<class A> spa(new A());//spa--》   对象A   A引用计数 = 1
    shared_ptr<class B> spb(new B());// spb--》  对象B   B引用计数 = 1

    spa->pb = spb;  //对象A成员pb  --》对象B     对象B的引用计数:2  spb   A对象的成员pb   B引用计数 = 2 (spb + A.pb)
    cout<<"B对象的引用计数:"<<spb.use_count()<<endl;//2

    spb->pa = spa;//对象B的成员pa --》对象A    对象A的引用计数:2  spa   B对象成员pa A引用计数 = 2 (spa + B.pa)

    cout<<"A对象的引用计数:"<<spa.use_count()<<endl;//2
    
    // 此时引用计数：
	// A对象: spa(1) + B.pa(1) = 2
	// B对象: spb(1) + A.pb(1) = 2
    
    //析构调用时机:对象脱离作用域（对象消亡）  引用计数为0 才能调用析构函数
    
}// main函数结束，局部变量销毁
/* spa 消亡 A引用计数从2减到1（还剩B.pa指向A）
	 A对象的引用计数为1 A想消亡 需要将引用计数清零 需要B对象的pa消亡 也就需要B对象希望  总结:A对象消亡 必须B先消亡
//spb消亡 B引用计数从2减到1（还剩A.pb指向B）
	B对象的引用计数为1  如果要B对象消亡  需要将引用计数清零 需要A对象的成员pb消亡 需要A对象消亡  总结：B消亡 必须A先消亡
	
	结果：
	A对象引用计数 = 1（被B.pa指向）
	B对象引用计数 = 1（被A.pb指向）

	两个对象都无法释放！内存泄漏！
*/
```

 



![image-20250704155413397](assets/image-20250704155413397.png) 



##### 4) 解决循环引用问题

####  7.4.4  weak_ptr

`weak_ptr` 弱引用  不会增加引用计数，因此不会造成循环引用的内存泄漏

```c++
weak_ptr 是为了配合 shared_ptr 而引入的一种智能指针
将一个 weak_ptr 绑定到一个 shared_ptr 不会改变 shared_ptr 的引用计数。
从这个角度看，weak_ptr更像是shared_ptr的一个助手而不是智能指针。
例如：
   shared_ptr<int> p1(new int);
    cout<<p1.use_count()<<endl;//1
    weak_ptr<int> p2=p1;
    cout<<p2.use_count()<<endl;//1 weak_ptr 的创建并不会影响 shared_ptr 的引用计数值
```



##### 解决循环引用：

```c++
示例：
#include <iostream>
#include <memory>
#include<string>
using namespace std;

class B;
class A
{
    public:
    A()
    {
        cout<<"A 构造..."<<endl;
    }
    ~A()
    {
        cout<<"A 析构"<<endl;
    }
        weak_ptr<class B> pb;//A中引用 B
};

class B
{
    public:
    B()
    {
    cout<<"B 构造..."<<endl;
    }
    ~B()
    {
    cout<<"B 析构"<<endl;
    }
    weak_ptr<class A> pa;//B中引用A
};

int main()
{

    shared_ptr<class A> spa=make_shared<class A>();
    shared_ptr<class B> spb = make_shared<class B>();
    spa->pb = spb;
    spb->pa = spa;
}
//spa和spb指向的对象都得到释放！ 
```



### 7.5.智能指针基本原理-了解–课后看

模拟

```C++
template<typename T>

//模拟智能指针
class SmartPointer
{
private:
	T* p;

public:
	SmartPointer(T* px):p(px)
	{}

    ~SmartPointer()
    {
    	delete p;
    }
};

//Test
class Person
{
public:
    Person()
    {
        cout<<"create person"<<endl;
    }
    ~Person()
    {
    	cout<<"delete person"<<endl;
    }
};

int main()
{
	Person* px = new Person();
	SmartPointer<Person> sp(px);//sp.p = px
	return 0;
}

//创建我自己的智能指针对象，“指向”p，智能指针对象一定是能自己释放的对象。
```





### 笔试题

【1】请你介绍一下C++中的智能指针
参考回答：

```ini
智能指针主要用于管理在堆上分配的内存，它将普通的指针封装为一个栈对象。当栈对象的生存周期结束后，
会在析构函数中释放掉申请的内存，从而防止内存泄漏。C++ 11中最常用的智能指针类型为shared_ptr,
它采用引用计数的方法，记录当前内存资源被多少个智能指针引用。该引用计数的内存在堆上分配。
当新增一个时引用计数加1，当过期时引用计数减一。只有引用计数为0时，智能指针才会自动释放引用的内存资源。
```



【2】请你回答一下智能指针有没有内存泄露的情况
参考回答：

```ini
当两个对象相互使用一个shared_ptr成员变量指向对方，会造成循环引用，使引用计数失效，从而导致内存泄漏。
例如：
........................................
```

【3】 请你来说一下智能指针的内存泄漏如何解决
参考回答：

```ini
为了解决循环引用导致的内存泄漏，引入了weak_ptr弱指针，weak_ptr的构造函数不会修改引用计数的值，
从而不会对对象的内存进行管理，其类似一个普通指针，但不指向引用计数的共享内存，
但是其可以检测到所管理的对象是否已经被释放，从而避免非法访问。
```



## 8.lambda表达式

### 8.1 理解



```c++
Lambda 表达式是 C++11 引入的匿名函数 ，Lambda表达式的主要作用是**简化代码**，让你能用更简洁的方式编写函数（方法）
一个lambda表达式表示一个可调用的代码单元。可以将其理解为一个未命名的内联函数。
与普通函数不同，lambda表达式可以定义在函数内部，并且可以通过“捕获列表”使用函数的局部变量。
对于那种只在一两个地方使用的简单操作，使用lambda表达式是最适合的。
    
格式：[捕获列表](形参列表){ 函数体 } //定义lambda表达式可以忽略参数列表和返回值类型，但是必须有捕获列表和函数体。
//当代码复杂时，编译器代码可能推断不出返回值的类型，这是必须显式的声明返回值类型。
```





### 8.2 .lambda表达式的捕获列表

捕获列表可以使用函数中定义的局部变量。

#### 1) 值捕获

```C++
int main()
{
    int a = 10;
    auto f = [a]{return a;};//{}内是函数体 []内是捕获外部 可以捕获变量、引用
   // auto f = [a]{  a = 555;return a;};//错误 
    a = 20;
    cout<<a<<endl;//20
    cout<<f()<<endl;//10
    return 0;
}


//f 将被推导为 lambda 函数的类型  捕获a的值  {}内a是常量 const int a   {}是函数体
//f() 是一个 lambda 函数，它捕获了变量 a 的值（在创建时为 10）。即使后续将 a 修改为 20，f() 返回的仍然是最初捕获的值 10
```

 

 

 

 

#### 2) 引用捕获

要保证引用指向的对象在lambda执行的时候还活着。

```C++
int main()
{
    int a = 10;
    auto f = [&a]{return a;};//a=666
    a = 20;
   
    cout<<f()<<endl;//
     cout<<a<<endl;
    return 0;
}

//捕获a的引用 函数体内 可以修改a的值
```

 

#### 3) 隐式捕获

让编译器根据代码自己推断捕获的变量。

= 隐式值捕获

& 隐式引用捕获

```C++
int main()
{
    int a = 10, b = 20;
    auto f = [=]{return a+b;};//捕获a b的值
    auto f1 = [&]{return a+b;};//捕获a b的引用
    auto f2 = [=, &b]{return a+b;};//混合捕获，=必须在最前面，除了b是捕获引用，其他变量捕获值
    a = 0;
    b = 0;
    cout<<f()<<" "<<f1()<<" "<<f2()<<endl;//
    return 0;
}
```

### 8.3 Qt5 Lambda表达式--QT讲

```c++
注意： Lambda表达式是C++ 11 的内容，所以，需要再Pro项目文件中加入 CONFIG += C++11
 
connect(ui->pushButton_lambda,&QPushButton::clicked,
        [](   )
            {                
                qDebug()<<"Lambad";
            }
            );

接收者是 Lambda 表达式（匿名函数）。
槽函数是 Lambda 表达式中的代码
    
[],标识一个Lambda的开始，这部分必须存在。[] 是 捕获列表，用于指定 Lambda 表达式如何访问外部作用域中的变量。捕获列表中可以放置多种捕获方式

=：表示以值捕获的方式捕获所有外部变量。Lambda 表达式会复制这些变量的值，并在函数体中使用。
&：函数体内可以使用Lambda所在作用范围内所有可见的局部变量，是以引用传递方式。
this。函数体内可以使用Lambda所在类中的成员变量,值传递，使用当前对象本身而不是副本。
参数列表为空 ()，因为 clicked 信号没有参数

    QPushButton *pb = new QPushButton(this);
    pb->resize(100,30);
    pb->setText("点我");
    pb->move(100,100);

    connect(pb,&QPushButton::clicked,[=]()
    {
        pb->setText("真点呀");

    }
    );
```

### 练习：

```c++
#include<iostream>
using namespace std;
int main(){
    int a=9;
    //使用 mutable 关键字后，值捕获的变量可以在 Lambda 表达式内部被修改。
    //注意：修改的是 Lambda 表达式内部的副本，不会影响外部的原始变量。
    auto funl = [=]()mutable{return ++a;};
    cout<<"funl:"<<funl()<<endl;
    cout<<"a: "<<a<<endl;
    
    
    auto fun2 = [=]{return a+1;};
    auto fun3 = [&]{return a+1;};
    cout<<"0 fun2:"<<fun2()<<endl;
    cout<<"0 fun3: "<<fun3()<<endl;
    ++a;
    cout<<"++a执行之后的值"<<endl;
    cout<<"1 fun2:"<<fun2()<<endl;
    cout<<"1 fun3: "<<fun3()<<endl;
    cout<<"2 fun2:"<<fun2()<<endl;
    return 0;
}
```







## 9、=default和=delete

### 9.1. =default

```c++
= default 是一个特殊的语法，编译器就会生成默认实现。如默认构造函数、拷贝构造函数、赋值运算符重载和析构函数。//明确表达设计意图，提高代码可读性
```



#### 实例

```C++
#include <iostream>

using namespace std;

class Test
{
public:
    Test() = default;//显示指定生成默认构造函数 
   
    
    //用户自定义构造 默认构造不会生成
    Test(int a)
    {
        cout<<"1 arg"<<endl;
    }
    
    //显示的声明其他默认函数
    Test(const Test& other) = default;//默认拷贝构造函数
    Test& operator=(const Test& other) = default;//默认赋值运算符重载
    ~Test() = default;//默认析构函数
};

//Test::Test() = default;//定义在类的外部

int main()
{
    Test t1;//调用默认构造
    Test t2(1);
    Test t3(t1);
    t3 = t1;
    return 0;
}
```





### 9.2 =delete

```c++
 C++ 中，= delete 是一种特殊的语法，用于禁用特定的成员函数或特定的重载。这种做法允许你显式地禁用某个函数，使得在编译时期就能捕获到潜在的错误，提高代码的可读性和安全性
     
=delete一般用于阻止拷贝。
将拷贝构造函数和赋值运算符重载定义为私有也可以阻止拷贝。
相比私有化拷贝构造函数和赋值运算符重载来阻止拷贝，使用=delete还可以阻止友元的拷贝。
```



#### 实例

```C++
#include <iostream>
using namespace std;

class Test
{
public:
    Test()
    {}
    
    Test(const Test &other) = delete;//阻止拷贝 编译时尝试使用默认拷贝构造函数将会导致编译错误。
    
    Test& operator=(const Test& other) = delete;//阻止赋值
    //阻止拷贝构造函数和赋值运算符重载，这样可以确保该类对象不会被拷贝或赋值，从而防止意外的对象复制
};

int main()
{
    Test t1;
    Test t2 = t1;//默认调用拷贝构造  报错，阻止拷贝
    Test t3;
    t3 = t1;//报错，阻止赋值
    return 0;
}//  =delete 编译阶段发现错误
```



#### 实例

如果将析构函数定义成=delete或者私有，那么表示不能删除对象，此时只能使用new创建对象，不能以任何形式删除对象。所以正常情况下不可以将析构函数定义成=delete或者私有。

```C++
#include <iostream>

using namespace std;

class Test
{
public:
    Test()
    {}
    
    ~Test() = delete;
};

int main()
{
    Test t1;//报错，不让创建对象 自动调用析构
    Test* pt = new Test();//正确，允许创建对象
    delete pt;//错误，不允许删除对象 调用析构函数

    return 0;
}
```













