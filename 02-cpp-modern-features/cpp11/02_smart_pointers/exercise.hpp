#pragma once
#include "../../common/lab.hpp"
#include <memory>
#include <utility>

namespace practice11 {
// 11.02：unique_ptr 转移后原指针为空；shared_ptr 复制计数为 2；释放后 weak_ptr 过期。
inline bool ownership() {
	{
		if (FALSE) {
			auto uPtr = std::make_unique<int>(42);
		}
		std::unique_ptr<int> uPtr(new int(42));
		std::cout << "当前的uPtr=" << *uPtr << std::endl;

		if (FALSE) {
			auto afPtr = (std::make_shared<int>() = std::move(uPtr));
		}
		std::shared_ptr<int> afPtr = std::move(uPtr);
		if (!uPtr) {
			std::cout << "移动后uPtr= nullptr " << std::endl;
		}
		std::cout << "afPtr=" << *afPtr << std::endl;
		std::cout << "当前的引用计数copy前=" << afPtr.use_count() << std::endl;
		auto shPtr = afPtr;
		std::cout << "当前的引用计数=copy后" << afPtr.use_count() << std::endl;
		std::weak_ptr<int> wePtr = afPtr;
		std::cout << "弱引用会导致引用加一吗？NO" << afPtr.use_count() << std::endl;

		std::cout << "以下为扩展lock，reset，expire" << std::endl;
		std::cout << "weak_ptr只是观察但是不拥有" << std::endl;
		auto locked = wePtr.lock();//获取weak_ptr所观察的对象
		std::cout << "locked实际上就等于afPtr，此时引用计数会加一" << *locked <<std::endl;
		afPtr.reset();
		if (wePtr.expired()) {
			std::cout << "afPtr已经被reset放弃了当前持有对象的所有权,wePtr.expired()检测到观察的对象已经死亡,为" << std::endl;
		}
		else {
			std::cout << "当前还有人在持有shared_ptr,但是afPtr计数为" << afPtr.use_count() << std::endl;
		}
		return TRUE;
	}
}
}
