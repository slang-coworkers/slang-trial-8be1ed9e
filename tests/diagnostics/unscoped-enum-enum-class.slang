//DIAGNOSTIC_TEST:SIMPLE(diag=CHECK):

// An `enum class` declaration is scoped, while the `[UnscopedEnum]` attribute
// specifies an unscoped enum. Declaring both is conflicting and must be
// diagnosed, instead of silently making the enumeration unscoped.

[UnscopedEnum]
enum class Conflicting
{
    Value1,
    Value2,
}
//CHECK: conflicting enum scope declaration: 'enum class' cannot be combined with '[UnscopedEnum]'
//CHECK: '[UnscopedEnum]' attribute

// Only the `enum class` form is scoped, and must stay clean.
enum class Scoped
{
    A,
}

// Only the `[UnscopedEnum]` form is unscoped, and must stay clean.
[UnscopedEnum]
enum Unscoped
{
    B,
}
