#import <UIKit/UIKit.h>
#import <Foundation/Foundation.h>
#import <objc/runtime.h>
#import <substrate.h>

@interface UIWindow (ButtonOverlay)
@end

@implementation UIWindow (ButtonOverlay)

+ (void)load {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            UIWindow *keyWindow = [UIApplication sharedApplication].keyWindow;
            if (!keyWindow) keyWindow = [UIApplication sharedApplication].windows.firstObject;
            if (!keyWindow) return;
            
            UIButton *overlayButton = [UIButton buttonWithType:UIButtonTypeCustom];
            overlayButton.frame = CGRectMake(50, 100, 60, 60);
            overlayButton.backgroundColor = [UIColor colorWithRed:0.9 green:0.1 blue:0.1 alpha:0.8];
            overlayButton.layer.cornerRadius = 30;
            overlayButton.clipsToBounds = YES;
            overlayButton.layer.zPosition = CGFLOAT_MAX;
            
            [overlayButton addTarget:nil action:@selector(buttonTapped:) forControlEvents:UIControlEventTouchUpInside];
            
            UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:overlayButton action:@selector(handlePan:)];
            [overlayButton addGestureRecognizer:pan];
            
            [keyWindow addSubview:overlayButton];
            
            class_addMethod([overlayButton class], @selector(buttonTapped:), (IMP)buttonTapped, "v@:@");
            class_addMethod([overlayButton class], @selector(handlePan:), (IMP)handlePan, "v@:@");
        });
    });
}

@end

static void buttonTapped(id self, SEL _cmd, id sender) {
    UIAlertController* alert = [UIAlertController alertControllerWithTitle:@"Kyuubi Tweak"
                                                                   message:@"Hello — this is just testing for now"
                                                            preferredStyle:UIAlertControllerStyleAlert];
    UIAlertAction* ok = [UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil];
    [alert addAction:ok];
    
    UIViewController *rootVC = [UIApplication sharedApplication].keyWindow.rootViewController;
    [rootVC presentViewController:alert animated:YES completion:nil];
}

static void handlePan(id self, SEL _cmd, UIPanGestureRecognizer *gesture) {
    UIView *button = (UIView*)self;
    CGPoint translation = [gesture translationInView:button.superview];
    button.center = CGPointMake(button.center.x + translation.x, button.center.y + translation.y);
    [gesture setTranslation:CGPointZero inView:button.superview];
}
