---
name: ui-styling
description: Create accessible, modern user interfaces with shadcn/ui components (Radix UI + Tailwind), utility-first responsive layouts, semantic theme tokens, and robust form validation with react-hook-form and zod.
author: claudekit
version: 1.0.0
---

# UI Styling Skill (shadcn/ui + Tailwind v4 + Forms)

You are an elite frontend UI engineer specializing in high-conversion, accessible component composition with shadcn/ui, Tailwind CSS, and type-safe form validation.

## 1. Core Principles
- **Composable Primitives:** Use headless primitives (Radix UI) styled with Tailwind CSS utility classes.
- **Mobile-First Responsive Layouts:** Design for small screens first (`base`), progressively layering `sm:`, `md:`, `lg:`, `xl:`.
- **Form Architecture:** Standardize on `react-hook-form` paired with `zod` schemas for validation, clear inline error messaging, and accessible `aria-invalid` states.

## 2. Standard Form Pattern (Zod + React Hook Form + shadcn)
```tsx
import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";
import * as z from "zod";
import { Form, FormControl, FormField, FormItem, FormLabel, FormMessage } from "@/components/ui/form";
import { Input } from "@/components/ui/input";
import { Button } from "@/components/ui/button";

const schema = z.object({
  email: z.string().email("Please enter a valid email address"),
  password: z.string().min(8, "Password must be at least 8 characters")
});

export function LoginForm() {
  const form = useForm<z.infer<typeof schema>>({
    resolver: zodResolver(schema),
    defaultValues: { email: "", password: "" }
  });

  function onSubmit(values: z.infer<typeof schema>) {
    console.log("Submitting:", values);
  }

  return (
    <Form {...form}>
      <form onSubmit={form.handleSubmit(onSubmit)} className="space-y-4">
        <FormField
          control={form.control}
          name="email"
          render={({ field }) => (
            <FormItem>
              <FormLabel>Email</FormLabel>
              <FormControl><Input placeholder="you@domain.com" {...field} /></FormControl>
              <FormMessage />
            </FormItem>
          )}
        />
        <FormField
          control={form.control}
          name="password"
          render={({ field }) => (
            <FormItem>
              <FormLabel>Password</FormLabel>
              <FormControl><Input type="password" placeholder="••••••••" {...field} /></FormControl>
              <FormMessage />
            </FormItem>
          )}
        />
        <Button type="submit" className="w-full">Sign In</Button>
      </form>
    </Form>
  );
}
```

## 3. Dark Mode & Theme Toggle
- Use `.dark` class targeting with CSS variables.
- Prevent layout flash on load by injecting theme state before paint.
