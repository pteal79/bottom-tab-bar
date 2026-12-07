# pteal79/bottom-tab-bar

A bottom tab bar with icons for NativePHP Mobile on iPad.

On iPad, iPadOS shows the system tab bar as text only, at the top of the screen. This plugin
uses NativePHP's tab bar presentation hook to draw the tabs along the bottom instead: an icon over
a label for each tab, as on iPhone. NativePHP still owns the tabs, selection, badges, and
navigation, and it hides the bar while a screen is pushed.

iOS only. On Android, NativePHP falls back to the system tab bar.

## Install

```bash
composer require pteal79/bottom-tab-bar
php artisan native:plugin:register pteal79/bottom-tab-bar
```

## Use

Apply it to a layout's tab bar:

```php
use PTeal79\BottomTabBar\BottomTabBar;

public function tabBar(NativeComponent $screen): ?TabBar
{
    return BottomTabBar::apply(
        TabBar::make()
            ->add(Tab::link('Home', '/home', ios: 'house', android: 'home'))
            ->add(Tab::link('Messages', '/messages', ios: 'bubble.left.and.bubble.right', android: 'forum')),
        activeColor: theme('primary'),
    );
}
```

- **`activeColor`**: hex colour of the selected tab. It defaults to the app's accent colour.
- **`inactiveColor`**: hex colour of the other tabs. It defaults to the system secondary colour.
