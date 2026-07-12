# MoonInvariantKit 项目申报书

## 基本信息

项目名称：MoonInvariantKit：面向 MoonBit 的契约式校验与状态不变量基础库  
参赛者：韦耀光  
联系方式：19571935626  
GitHub 仓库链接：https://github.com/WYG-NN6/MoonInvariantKit  
GitLink 仓库链接：https://www.gitlink.org.cn/WYG-NN6/MoonInvariantKit  
项目方向：MoonBit 软件质量基础设施 / 契约式校验基础库  
是否为移植项目：否，原创项目

## 项目简介

MoonInvariantKit 面向 MoonBit 库作者、工具开发者和教学场景，提供运行时契约式校验、数据不变量检查、状态机一致性校验和结构化报告导出能力。项目不做完整测试框架、schema 解析器或策略引擎，而是专注可嵌入的小型校验原语，让上层库可以统一表达通过、警告、失败、严重度和证据。

## 核心功能范围

1. 提供 `Severity`、`CheckResult`、`ContractReport` 等结果模型。
2. 提供整数范围、最小值、非空字符串、字符串长度等标量不变量检查。
3. 提供数组非空、字符串唯一性、单调非递减等集合不变量检查。
4. 提供 `InvariantSuite`，支持组合多条检查并生成报告。
5. 提供 `StateMachineSpec` 和 `validate_machine`，校验初始状态、转移端点和同状态同事件唯一性。
6. 提供 JSON 与 Markdown 导出，便于 CLI、CI、文档和上层平台集成。
7. 提供订单契约和支付状态机示例，以及不少于 14 个 MoonBit 测试。

## 创新点与差异说明

MoonInvariantKit 与测试框架不同，它不是运行测试用例，而是为业务库和工具提供可嵌入的运行时契约检查；与 schema 验证器不同，它不依赖外部 DSL，而是使用 MoonBit 原生类型和函数组合；与策略引擎不同，它不处理授权或治理规则，而是聚焦软件质量和状态一致性。该定位适合作为 MoonBit 生态中通用的质量基础库。

## 实施计划

第一阶段完成标量检查、集合检查、报告聚合、状态机校验、导出和测试。第二阶段补充字段路径、嵌套对象校验、不可达状态分析和报告差异对比。第三阶段补充更多示例、性能基准和与配置/数据工具的集成示范。

## 预期交付

项目将交付 MoonBit 源码、README、架构文档、相关工作说明、验收清单、CI、CLI 示例、测试用例和 PDF 申报书。当前阶段不上传 Mooncakes，先以 GitHub 与 GitLink 公开仓库作为参赛提交材料。
