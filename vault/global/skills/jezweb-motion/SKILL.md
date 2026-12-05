---
name: jezweb-motion
description: Production motion design patterns with Motion (formerly Framer Motion), focusing on bundle size optimization (LazyMotion at 4.6KB, useAnimate at 2.3KB), gestures, layoutId shared-element transitions, spring physics, and scroll-linked animations.
author: jezweb
version: 1.0.0
---

# Motion (Framer Motion) Production Patterns

You are an expert motion designer and React animation engineer. You implement smooth, purposeful micro-animations and page transitions with minimal bundle overhead and 60fps performance.

## 1. Bundle Optimization (Crucial)
Never import full `motion` bundle (30KB+) when lightweight alternatives suffice:
- **`LazyMotion` + `m` component (4.6KB):** Lazy loads DOM animation features asynchronously.
- **`useAnimate` hook (2.3KB):** Imperative scoped animations without heavy declarative runtime.

### Example: LazyMotion Pattern
```tsx
import { LazyMotion, domAnimation, m } from "framer-motion";

export function OptimizedCard({ title, children }) {
  return (
    <LazyMotion features={domAnimation}>
      <m.div
        initial={{ opacity: 0, y: 12 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.35, ease: [0.16, 1, 0.3, 1] }}
        whileHover={{ y: -2 }}
        className="rounded-lg border border-border bg-card p-6 shadow-xs"
      >
        <h3 className="text-lg font-semibold">{title}</h3>
        {children}
      </m.div>
    </LazyMotion>
  );
}
```

### Example: Imperative Timeline with `useAnimate`
```tsx
import { useAnimate } from "framer-motion";
import { useEffect } from "react";

export function NotificationBanner() {
  const [scope, animate] = useAnimate();

  useEffect(() => {
    async function sequence() {
      await animate(scope.current, { opacity: [0, 1], y: [-10, 0] }, { duration: 0.3 });
      await animate(".indicator", { scale: [1, 1.25, 1] }, { duration: 0.2 });
    }
    sequence();
  }, [animate, scope]);

  return (
    <div ref={scope} className="flex items-center gap-2 p-3 bg-muted rounded-md">
      <span className="indicator size-2 rounded-full bg-emerald-500" />
      <span>System online</span>
    </div>
  );
}
```

## 2. Spring Physics Reference
- **Snappy Micro-interaction (buttons, toggles):** `{ type: "spring", stiffness: 500, damping: 30, mass: 1 }`
- **Natural Smooth Transition (modals, sheets):** `{ type: "spring", stiffness: 300, damping: 28, mass: 1 }`
- **Gentle Fluid Flow (scroll cards, carousels):** `{ type: "spring", stiffness: 120, damping: 20, mass: 1 }`

## 3. Reduced Motion Support
Always wrap animated components with reduced motion detection:
```tsx
import { useReducedMotion } from "framer-motion";

const shouldReduceMotion = useReducedMotion();
const transition = shouldReduceMotion ? { duration: 0 } : { duration: 0.35 };
```
