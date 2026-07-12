from pathlib import Path

from reportlab.lib import colors
from reportlab.lib.pagesizes import A4
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib.units import mm
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.platypus import Paragraph, SimpleDocTemplate, Spacer, Table, TableStyle


ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "output" / "pdf" / "MoonInvariantKit_项目申报书.pdf"


def register_font() -> str:
    for font in [
        Path("C:/Windows/Fonts/msyh.ttc"),
        Path("C:/Windows/Fonts/simsun.ttc"),
        Path("C:/Windows/Fonts/simhei.ttf"),
    ]:
        if font.exists():
            pdfmetrics.registerFont(TTFont("CNFont", str(font)))
            return "CNFont"
    return "Helvetica"


def p(text: str, style: ParagraphStyle) -> Paragraph:
    return Paragraph(text.replace("\n", "<br/>"), style)


def main() -> None:
    font = register_font()
    OUT.parent.mkdir(parents=True, exist_ok=True)
    doc = SimpleDocTemplate(
        str(OUT),
        pagesize=A4,
        rightMargin=18 * mm,
        leftMargin=18 * mm,
        topMargin=16 * mm,
        bottomMargin=16 * mm,
    )
    title = ParagraphStyle("title", fontName=font, fontSize=18, leading=24, spaceAfter=8)
    body = ParagraphStyle("body", fontName=font, fontSize=9.1, leading=13.4, spaceAfter=4)
    h2 = ParagraphStyle(
        "h2",
        fontName=font,
        fontSize=11.2,
        leading=15,
        textColor=colors.HexColor("#111827"),
        spaceBefore=6,
        spaceAfter=3,
    )
    small = ParagraphStyle(
        "small",
        fontName=font,
        fontSize=8.4,
        leading=11.5,
        textColor=colors.HexColor("#374151"),
    )
    story = [
        p("MoonInvariantKit 项目申报书", title),
        p("面向 MoonBit 的契约式校验与状态不变量基础库", body),
    ]
    table = Table(
        [
            ["项目名称", "MoonInvariantKit：面向 MoonBit 的契约式校验与状态不变量基础库"],
            ["参赛者", "韦耀光"],
            ["联系方式", "19571935626"],
            ["GitHub 仓库", "https://github.com/WYG-NN6/MoonInvariantKit"],
            ["GitLink 仓库", "https://www.gitlink.org.cn/WYG-NN6/MoonInvariantKit"],
            ["项目方向", "MoonBit 软件质量基础设施 / 契约式校验基础库"],
            ["是否移植", "否，原创项目"],
        ],
        colWidths=[28 * mm, 132 * mm],
    )
    table.setStyle(
        TableStyle(
            [
                ("FONTNAME", (0, 0), (-1, -1), font),
                ("FONTSIZE", (0, 0), (-1, -1), 8.3),
                ("BACKGROUND", (0, 0), (0, -1), colors.HexColor("#f0fdf4")),
                ("TEXTCOLOR", (0, 0), (0, -1), colors.HexColor("#166534")),
                ("GRID", (0, 0), (-1, -1), 0.35, colors.HexColor("#d1d5db")),
                ("VALIGN", (0, 0), (-1, -1), "TOP"),
                ("TOPPADDING", (0, 0), (-1, -1), 4),
                ("BOTTOMPADDING", (0, 0), (-1, -1), 4),
            ]
        )
    )
    story += [table, Spacer(1, 4 * mm)]
    sections = [
        (
            "项目简介",
            "MoonInvariantKit 面向 MoonBit 库作者、工具开发者和教学场景，提供运行时契约式校验、数据不变量检查、状态机一致性校验和结构化报告导出能力。项目不做完整测试框架、schema 解析器或策略引擎，而是专注可嵌入的小型校验原语，让上层库可以统一表达通过、警告、失败、严重度和证据。",
        ),
        (
            "核心功能范围",
            "1. 提供 Severity、CheckResult、ContractReport 等结果模型。<br/>2. 提供整数范围、最小值、非空字符串、字符串长度等标量不变量检查。<br/>3. 提供数组非空、字符串唯一性、单调非递减等集合不变量检查。<br/>4. 提供 InvariantSuite，支持组合多条检查并生成报告。<br/>5. 提供 StateMachineSpec 和 validate_machine，校验初始状态、转移端点和同状态同事件唯一性。<br/>6. 提供 JSON 与 Markdown 导出、CLI 示例和测试。",
        ),
        (
            "创新点与差异说明",
            "MoonInvariantKit 与测试框架不同，它不是运行测试用例，而是为业务库和工具提供可嵌入的运行时契约检查；与 schema 验证器不同，它不依赖外部 DSL，而是使用 MoonBit 原生类型和函数组合；与策略引擎不同，它不处理授权或治理规则，而是聚焦软件质量和状态一致性。",
        ),
        (
            "实施计划",
            "第一阶段完成标量检查、集合检查、报告聚合、状态机校验、导出和测试。第二阶段补充字段路径、嵌套对象校验、不可达状态分析和报告差异对比。第三阶段补充更多示例、性能基准和与配置/数据工具的集成示范。",
        ),
        (
            "预期交付",
            "项目将交付 MoonBit 源码、README、架构文档、相关工作说明、验收清单、CI、CLI 示例、测试用例和 PDF 申报书。当前阶段不上传 Mooncakes，先以 GitHub 与 GitLink 公开仓库作为参赛提交材料。",
        ),
    ]
    for name, text in sections:
        story.append(p(name, h2))
        story.append(p(text, body))
    story.append(Spacer(1, 2 * mm))
    story.append(p("说明：本项目为原创 MoonBit 基础库，公开仓库以源码、测试、文档和 CI 为主要交付材料。", small))
    doc.build(story)
    print(OUT)


if __name__ == "__main__":
    main()
