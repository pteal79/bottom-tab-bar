<?php

namespace PTeal79\BottomTabBar;

use Native\Mobile\Edge\Layouts\Builders\TabBar;

/**
 * Switches a layout's tabs to the bottom tab bar: an icon over a label for
 * each tab, along the bottom of the screen on every device. NativePHP keeps
 * the tabs, selection, badges and navigation; only the bar is drawn here.
 *
 *     public function tabBar(NativeComponent $screen): ?TabBar
 *     {
 *         return BottomTabBar::apply(
 *             TabBar::make()->add(Tab::link('Home', '/home', ios: 'house')),
 *             activeColor: theme('primary'),
 *         );
 *     }
 *
 * Without the plugin's native code (e.g. on Android, which it doesn't
 * support), NativePHP falls back to the system tab bar.
 */
final class BottomTabBar
{
    public const IDENTIFIER = 'pteal79.bottom-tab-bar';

    /**
     * @param  string|null  $activeColor  Hex colour of the selected tab, e.g. '#F47920'.
     * @param  string|null  $inactiveColor  Hex colour of the other tabs. Defaults to the system's secondary colour.
     */
    public static function apply(TabBar $tabBar, ?string $activeColor = null, ?string $inactiveColor = null): TabBar
    {
        return $tabBar->presentation(self::IDENTIFIER, array_filter([
            'active_color' => $activeColor,
            'inactive_color' => $inactiveColor,
        ]));
    }
}
