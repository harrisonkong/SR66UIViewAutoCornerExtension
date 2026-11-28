# <img src="./docs/logo256.jpg" width="40" height="40" alt="skyRoute66 logo" style="vertical-align:middle"> SR66UIViewAutoCornerExtension

#### A Swift UIView extension for UIKit that simplifies automatic corner rounding based on a view's width, height, shorter edge, longer edge, or a constant radius, with support for dynamic layout changes.

![Swift](https://img.shields.io/static/v1?label=Swift&message=6.0%20or%20above&color=%23FF4400&style=plastic)
![iOS](https://img.shields.io/static/v1?label=iOS&message=13.0%20or%20above&color=yellow&style=plastic)
![License](https://img.shields.io/static/v1?label=license&message=MIT&color=green&style=plastic)
![Category](https://img.shields.io/static/v1?label=category&message=User%20Interface&color=blue&style=plastic) 

---

## VERSION HISTORY

| Version | Date | Description | Author |
| :--- | :--- | :--- | :--- |
| v1.0.0 | 2026-11-20 | Initial Swift Package Manager release | @harrisonkong |

## MINIMUM REQUIREMENTS

**Swift** 6.0 or above

**iOS** 13.0 or above

## DEPENDENCIES

- [SR66UIViewUtilities](https://github.com/harrisonkong/SR66UIViewUtilities) - 1.0.0 or above
- [SR66UIViewLengthCalculationBasis](https://github.com/harrisonkong/SR66UIViewLengthCalculationBasis) - 1.0.0 or above

Swift Package Manager automatically resolves these dependencies.

## WHAT IS IT?

Using a fixed corner radius in rectangular views often leads to inconsistent results when the device is rotated or when the view is resized. This package provides the basic functionality to calculate a corner radius dynamically based on the dimensions of the view.

## INSTALLATION

### Swift Package Manager

In Xcode, select:

**File → Add Package Dependencies...**

Enter the Git repository URL:

```url
https://github.com/harrisonkong/SR66UIViewAutoCornerExtension
```

Add the `SR66UIViewAutoCornerExtension` package product to your application target.

Import the package in source files that use it:

```swift
import SR66UIViewAutoCornerExtension
```

## HOW TO USE IT

For a use case, see `SR66UIView` at [SR66UIView](https://github.com/harrisonkong/SR66UIView)

Base your custom class on `UIView` or a descendant of `UIView`. Since extensions cannot add stored properties, descendants should override these four methods to provide the values.

```swift
@objc open func autoCornerRoundingBasis() -> LengthCalculationBasis {
    return .shorterEdge
}

@objc open func autoCornerRoundingConstant() -> CGFloat {
    return 30.0
}

@objc open func autoCornerRoundingEnabled() -> Bool {
    return false
}

@objc open func autoCornerRoundingFactor() -> CGFloat {
    return 12.0
}
```

The corner radius can be dynamically calculated or set to a constant based on one of the following:

- the width of the view
- the height of the view
- the length of the shorter edge of the view (width or height)
- the length of the longer edge of the view (width or height)
- a constant value

Descendants can call the following method to update the corner radius of the layer when the view is ready to redraw.

```swift
public func updateCornerRadius()
```

See also : [SR66UIViewLengthCalculationBasis](https://github.com/harrisonkong/SR66UIViewLengthCalculationBasis)


## KNOWN ISSUES

There are no known issues currently.

## LICENSE

`SR66UIViewAutoCornerExtension` is available under the [MIT License](LICENSE).
