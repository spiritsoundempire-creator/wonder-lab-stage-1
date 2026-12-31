#include <juce_gui_extra/juce_gui_extra.h>
#include <BinaryData.h>
using namespace juce;

class Ui : public Component
{
public:
    Ui() { addAndMakeVisible(web); web.goToURL(WebBrowserComponent::getResourceProviderRoot()); }
    void resized() override { web.setBounds(getLocalBounds()); }
private:
    static std::optional<WebBrowserComponent::Resource> serve(const String& path)
    {
        if (path != "/" && path != "/index.html") return std::nullopt;
        auto* d = reinterpret_cast<const std::byte*>(BinaryData::index_html);
        return WebBrowserComponent::Resource { { d, d + BinaryData::index_htmlSize }, "text/html" };
    }
    // The WebView data folder must be writable, which Program Files is not.
    WebBrowserComponent web { WebBrowserComponent::Options()
        .withBackend(WebBrowserComponent::Options::Backend::webview2)
        .withWinWebView2Options(WebBrowserComponent::Options::WinWebView2()
            .withUserDataFolder(File::getSpecialLocation(File::userApplicationDataDirectory).getChildFile("Wonder Lab")))
        .withResourceProvider([](const String& p) { return serve(p); }) };
};

class Window : public DocumentWindow
{
public:
    Window() : DocumentWindow("Wonder Lab", Colour(0xff141b2b), allButtons)
    {
        setUsingNativeTitleBar(true);
        setContentOwned(new Ui(), false);
        setResizable(true, false);
        centreWithSize(1280, 760);
        setVisible(true);
        setFullScreen(true);
    }
    void closeButtonPressed() override { JUCEApplication::getInstance()->systemRequestedQuit(); }
};

class App : public JUCEApplication
{
public:
    const String getApplicationName() override { return "Wonder Lab"; }
    const String getApplicationVersion() override { return "0.1.0"; }
    void initialise(const String&) override { window = std::make_unique<Window>(); }
    void shutdown() override { window = nullptr; }
private:
    std::unique_ptr<Window> window;
};
START_JUCE_APPLICATION(App)
