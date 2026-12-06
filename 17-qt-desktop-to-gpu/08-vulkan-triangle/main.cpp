#include "course.hpp"
#include <QGuiApplication>
#include <QFile>
#include <QImage>
#include <QTimer>
#include <QVulkanFunctions>
#include <QVulkanInstance>
#include <QVulkanWindow>
#include <cstring>
#include <vector>

class TriangleWindow;
class TriangleRenderer : public QVulkanWindowRenderer {
public:
    explicit TriangleRenderer(TriangleWindow* window) : window_(window) {}
    void initResources() override;
    void initSwapChainResources() override;
    void releaseSwapChainResources() override;
    void releaseResources() override;
    void startNextFrame() override;
private:
    bool check(VkResult result, const char* operation);
    VkShaderModule shader(const char* resource);
    TriangleWindow* window_;
    QVulkanDeviceFunctions* api_ = nullptr;
    VkShaderModule vertex_ = VK_NULL_HANDLE, fragment_ = VK_NULL_HANDLE;
    VkPipelineLayout layout_ = VK_NULL_HANDLE;
    VkPipeline pipeline_ = VK_NULL_HANDLE;
};
class TriangleWindow : public QVulkanWindow {
public:
    unsigned frames = 0;
    bool failed = false;
    QVulkanWindowRenderer* createRenderer() override { return new TriangleRenderer(this); }
    void fail(const char* message) { failed = true; std::cerr << "FAIL: " << message << '\n'; }
};
bool TriangleRenderer::check(VkResult result, const char* operation)
{
    if (result == VK_SUCCESS) return true;
    std::cerr << operation << " VkResult=" << result << '\n';
    window_->fail(operation); return false;
}
VkShaderModule TriangleRenderer::shader(const char* resource)
{
    QFile file(QString::fromUtf8(resource));
    if (!file.open(QIODevice::ReadOnly)) { window_->fail("Cannot read SPIR-V resource"); return VK_NULL_HANDLE; }
    const auto bytes = file.readAll();
    if (bytes.size() < 20 || bytes.size() % 4 != 0) { window_->fail("Invalid SPIR-V size"); return VK_NULL_HANDLE; }
    // Vulkan requires pCode to be uint32_t aligned; QByteArray alone does not express that contract.
    std::vector<uint32_t> words(static_cast<size_t>(bytes.size()) / 4);
    std::memcpy(words.data(), bytes.constData(), static_cast<size_t>(bytes.size()));
    if (words[0] != 0x07230203) { window_->fail("Invalid SPIR-V magic"); return VK_NULL_HANDLE; }
    VkShaderModuleCreateInfo info{}; info.sType = VK_STRUCTURE_TYPE_SHADER_MODULE_CREATE_INFO;
    info.codeSize = static_cast<size_t>(bytes.size()); info.pCode = words.data();
    VkShaderModule module = VK_NULL_HANDLE;
    check(api_->vkCreateShaderModule(window_->device(), &info, nullptr, &module), "vkCreateShaderModule");
    return module;
}
void TriangleRenderer::initResources()
{
    api_ = window_->vulkanInstance()->deviceFunctions(window_->device());
    if (!api_) { window_->fail("No device functions"); return; }
    std::cout << "Vulkan device: " << window_->physicalDeviceProperties()->deviceName << '\n';
    vertex_ = shader(":/triangle.vert.spv"); fragment_ = shader(":/triangle.frag.spv");
    if (window_->failed) return;
    VkPipelineLayoutCreateInfo info{}; info.sType = VK_STRUCTURE_TYPE_PIPELINE_LAYOUT_CREATE_INFO;
    check(api_->vkCreatePipelineLayout(window_->device(), &info, nullptr, &layout_), "vkCreatePipelineLayout");
}
void TriangleRenderer::initSwapChainResources()
{
    if (window_->failed) return;
    VkPipelineShaderStageCreateInfo stages[2]{};
    stages[0].sType = stages[1].sType = VK_STRUCTURE_TYPE_PIPELINE_SHADER_STAGE_CREATE_INFO;
    stages[0].stage = VK_SHADER_STAGE_VERTEX_BIT; stages[0].module = vertex_; stages[0].pName = "main";
    stages[1].stage = VK_SHADER_STAGE_FRAGMENT_BIT; stages[1].module = fragment_; stages[1].pName = "main";
    VkPipelineVertexInputStateCreateInfo vertexInput{};
    vertexInput.sType = VK_STRUCTURE_TYPE_PIPELINE_VERTEX_INPUT_STATE_CREATE_INFO;
    VkPipelineInputAssemblyStateCreateInfo assembly{};
    assembly.sType = VK_STRUCTURE_TYPE_PIPELINE_INPUT_ASSEMBLY_STATE_CREATE_INFO;
    assembly.topology = VK_PRIMITIVE_TOPOLOGY_TRIANGLE_LIST;
    VkPipelineViewportStateCreateInfo viewport{};
    viewport.sType = VK_STRUCTURE_TYPE_PIPELINE_VIEWPORT_STATE_CREATE_INFO;
    viewport.viewportCount = 1; viewport.scissorCount = 1;
    VkPipelineRasterizationStateCreateInfo raster{};
    raster.sType = VK_STRUCTURE_TYPE_PIPELINE_RASTERIZATION_STATE_CREATE_INFO;
    raster.polygonMode = VK_POLYGON_MODE_FILL; raster.cullMode = VK_CULL_MODE_NONE;
    raster.frontFace = VK_FRONT_FACE_COUNTER_CLOCKWISE; raster.lineWidth = 1;
    VkPipelineMultisampleStateCreateInfo multisample{};
    multisample.sType = VK_STRUCTURE_TYPE_PIPELINE_MULTISAMPLE_STATE_CREATE_INFO;
    multisample.rasterizationSamples = window_->sampleCountFlagBits();
    VkPipelineDepthStencilStateCreateInfo depth{};
    depth.sType = VK_STRUCTURE_TYPE_PIPELINE_DEPTH_STENCIL_STATE_CREATE_INFO;
    VkPipelineColorBlendAttachmentState attachment{};
    attachment.colorWriteMask = VK_COLOR_COMPONENT_R_BIT | VK_COLOR_COMPONENT_G_BIT | VK_COLOR_COMPONENT_B_BIT | VK_COLOR_COMPONENT_A_BIT;
    VkPipelineColorBlendStateCreateInfo blend{};
    blend.sType = VK_STRUCTURE_TYPE_PIPELINE_COLOR_BLEND_STATE_CREATE_INFO;
    blend.attachmentCount = 1; blend.pAttachments = &attachment;
    const VkDynamicState states[]{VK_DYNAMIC_STATE_VIEWPORT, VK_DYNAMIC_STATE_SCISSOR};
    VkPipelineDynamicStateCreateInfo dynamic{};
    dynamic.sType = VK_STRUCTURE_TYPE_PIPELINE_DYNAMIC_STATE_CREATE_INFO;
    dynamic.dynamicStateCount = 2; dynamic.pDynamicStates = states;
    VkGraphicsPipelineCreateInfo info{}; info.sType = VK_STRUCTURE_TYPE_GRAPHICS_PIPELINE_CREATE_INFO;
    info.stageCount = 2; info.pStages = stages; info.pVertexInputState = &vertexInput;
    info.pInputAssemblyState = &assembly; info.pViewportState = &viewport; info.pRasterizationState = &raster;
    info.pMultisampleState = &multisample; info.pDepthStencilState = &depth;
    info.pColorBlendState = &blend; info.pDynamicState = &dynamic;
    info.layout = layout_; info.renderPass = window_->defaultRenderPass();
    check(api_->vkCreateGraphicsPipelines(window_->device(), VK_NULL_HANDLE, 1, &info, nullptr, &pipeline_), "vkCreateGraphicsPipelines");
}
void TriangleRenderer::startNextFrame()
{
    if (!window_->failed && pipeline_) {
        const auto size = window_->swapChainImageSize();
        const auto command = window_->currentCommandBuffer();
        VkClearValue clear[2]{};
        clear[0].color.float32[0] = .055f; clear[0].color.float32[1] = .075f;
        clear[0].color.float32[2] = .12f; clear[0].color.float32[3] = 1;
        clear[1].depthStencil.depth = 1;
        VkRenderPassBeginInfo pass{}; pass.sType = VK_STRUCTURE_TYPE_RENDER_PASS_BEGIN_INFO;
        pass.renderPass = window_->defaultRenderPass(); pass.framebuffer = window_->currentFramebuffer();
        pass.renderArea.extent = {uint32_t(size.width()), uint32_t(size.height())};
        pass.clearValueCount = 2; pass.pClearValues = clear;
        api_->vkCmdBeginRenderPass(command, &pass, VK_SUBPASS_CONTENTS_INLINE);
        api_->vkCmdBindPipeline(command, VK_PIPELINE_BIND_POINT_GRAPHICS, pipeline_);
        VkViewport viewport{0, 0, float(size.width()), float(size.height()), 0, 1};
        VkRect2D scissor{{0, 0}, {uint32_t(size.width()), uint32_t(size.height())}};
        api_->vkCmdSetViewport(command, 0, 1, &viewport); api_->vkCmdSetScissor(command, 0, 1, &scissor);
        api_->vkCmdDraw(command, 3, 1, 0, 0); api_->vkCmdEndRenderPass(command); ++window_->frames;
    }
    window_->frameReady();
    // No busy animation loop is needed for a static triangle; resize/expose triggers another frame.
}
void TriangleRenderer::releaseSwapChainResources()
{
    if (api_ && pipeline_) api_->vkDestroyPipeline(window_->device(), pipeline_, nullptr);
    pipeline_ = VK_NULL_HANDLE;
}
void TriangleRenderer::releaseResources()
{
    if (!api_) return;
    if (vertex_) api_->vkDestroyShaderModule(window_->device(), vertex_, nullptr);
    if (fragment_) api_->vkDestroyShaderModule(window_->device(), fragment_, nullptr);
    if (layout_) api_->vkDestroyPipelineLayout(window_->device(), layout_, nullptr);
    vertex_ = fragment_ = VK_NULL_HANDLE; layout_ = VK_NULL_HANDLE;
}
int main(int argc, char** argv)
{
    console_utf8::configure(); QGuiApplication app(argc, argv); const auto args = app.arguments();
    QVulkanInstance instance; instance.setApiVersion(QVersionNumber(1, 1));
    if (!instance.create()) { std::cout << "SKIP: Vulkan instance unavailable, code=" << instance.errorCode() << '\n'; return 77; }
    TriangleWindow window; window.setVulkanInstance(&instance); window.setSampleCount(1);
    window.setTitle(QStringLiteral("08 · Vulkan 图形管线与 SPIR-V")); window.resize(860, 620); window.show();
    const int snapshot = args.indexOf("--snapshot");
    if (args.contains("--smoke") || snapshot >= 0) {
        QTimer timer; timer.setInterval(50); int attempts = 0;
        QObject::connect(&timer, &QTimer::timeout, &window, [&] {
            if (window.failed) { timer.stop(); app.exit(1); return; }
            if (++attempts > 100) { timer.stop(); std::cout << "SKIP: Vulkan surface/device unavailable\n"; app.exit(77); return; }
            if (!window.isValid() || window.frames == 0) return;
            timer.stop();
            if (!window.supportsGrab()) { std::cout << "SKIP: render submitted but framebuffer readback unsupported\n"; app.exit(77); return; }
            const auto image = window.grab();
            if (image.isNull()) { window.fail("Empty framebuffer"); app.exit(1); return; }
            const auto color = image.pixelColor(image.width() / 2, image.height() / 2);
            bool ok = color.red() + color.green() + color.blue() > 100;
            if (snapshot >= 0 && snapshot + 1 < args.size()) ok = image.save(args[snapshot + 1]) && ok;
            std::cout << "Vulkan frames=" << window.frames << " center=" << color.red() << ',' << color.green() << ',' << color.blue()
                      << (ok ? " PASS\n" : " FAIL\n"); app.exit(ok ? 0 : 1);
        }); timer.start();
        return app.exec();
    }
    return app.exec();
}
