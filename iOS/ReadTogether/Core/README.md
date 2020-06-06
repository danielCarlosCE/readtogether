# Core

The entry point of the Read Together application. 

## Usage

Core is intended to be used as a Singleton in your application, so there's no public initializer. Use `shared` static property to access the shared instance.

You can access all available functionality via `useCases` property.   `Core.shared.useCases`

Example: 

```
let useCase = Core.shared.useCases.currentUserUseCase
useCase.currentUser { result in 
    // your code
}
```
