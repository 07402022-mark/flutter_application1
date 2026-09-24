# CC105 — Refactor the Spaghetti Screen
## Atomic Design Justification Write-up

This refactor keeps the original starter app's visible layout and behavior while separating UI responsibilities into Atoms, Molecules, Organisms, a Template, and a Page. The `CatalogPage` remains the only UI layer that owns the actual product list and real catalog state. The `CatalogTemplate` only receives widget slots and never imports a product model. Form validation and temporary form state live in the `AddProductForm` organism, not in raw Page widget code.

### Atoms

**SectionTitle — Atom.** `SectionTitle` is a single styled text element used for headings such as “Search Products,” “Catalog,” and “Add New Product.” It is an Atom because it has one rendering responsibility, has no internal state, and contains no application or business logic.

**CatalogTextField — Atom.** `CatalogTextField` is the smallest reusable search text input used by the catalog UI. It does not decide what a search means or filter any data; it only renders a `TextField` and forwards text changes through a callback, which keeps all real search behavior outside the Atom.

**CatalogTextFormField — Atom.** This widget wraps the visual configuration shared by the name, price, and description form inputs. It is an Atom because it is still one primitive input control. The validator is injected from above rather than defined here, so the Atom stays stateless and logic-free.

**CatalogDropdownField — Atom.** This is one reusable dropdown form control. It only renders the supplied choices and forwards changes. It does not decide the product category or perform domain logic, which keeps it within the Atom rule.

**PrimaryButton — Atom.** `PrimaryButton` is the reusable styled button used by product-card actions. It receives only a label and callback and does not know what the action means. Because it contains no business decision and no state, it remains an Atom.

**SubmitButton — Atom.** `SubmitButton` is the fixed full-width submit control used by the add-product form. It reproduces the original submit-button styling and only forwards its press event; validation and submission are handled by the Organism, so the Atom itself contains no form logic.

**ProductIcon — Atom.** `ProductIcon` renders the fixed icon box used by each product card. It only receives an `IconData` value and applies the original visual styling, so it is a single presentation primitive with no logic.

**DeleteButton — Atom.** `DeleteButton` renders the red delete icon button and forwards the click event. The actual deletion of a product is not performed here; that operation is kept in the Page, so the Atom remains stateless and reusable.

### Molecules

**SearchSection — Molecule.** `SearchSection` combines the `SectionTitle` Atom and `CatalogTextField` Atom into one small reusable search unit. It does not own catalog data and does not perform filtering; it only forwards the query to the Page, which makes it a Molecule rather than an Organism.

**ProductInfo — Molecule.** `ProductInfo` groups the product name, category, and formatted price into one cohesive information block. These text elements belong together inside a product card, but the widget has no independent application behavior or core state, so a Molecule is the appropriate level.

**ProductActions — Molecule.** `ProductActions` combines the “Add to Cart” button and delete button. It provides the small action cluster used by a product card, but it does not actually add or delete data; it only forwards callbacks. That prevents business logic from leaking below the Organism/Page boundary.

**ProductNameField — Molecule.** This widget configures the generic `CatalogTextFormField` Atom for the product-name role. The validation function is supplied by the form Organism, so the Molecule has no validation rules of its own and simply composes a reusable field configuration.

**ProductPriceField — Molecule.** This widget configures the generic text-form Atom with the `Price` label and numeric keyboard. It receives its validator from the Organism instead of containing price rules, which keeps it reusable and free of business/form-processing logic.

**ProductCategoryField — Molecule.** `ProductCategoryField` configures the reusable dropdown Atom for the category role and forwards selection changes. The actual category choices are injected by the form Organism instead of being owned by the Molecule, keeping domain decisions at or above the Organism boundary.

**ProductDescriptionField — Molecule.** This widget configures the generic form-field Atom as the optional multi-line description control. It contains no validation, submission, or catalog logic, so it remains a presentation-focused Molecule.

### Organisms

**CatalogAppBar — Organism.** The app bar is a complete top-level interface region with its own title and styling. It is extracted as an Organism because it represents a distinct section of the screen that can be supplied to the Template as a complete unit.

**ProductCard — Organism.** `ProductCard` combines the `ProductIcon` Atom with the `ProductInfo` and `ProductActions` Molecules to form one complete catalog item. It receives a `Product` and callback functions but does not own or mutate the product list itself. This makes it a reusable Organism with presentation composition but no core data ownership.

**CatalogSection — Organism.** `CatalogSection` represents the complete catalog region: its heading plus the current list of `ProductCard` organisms. It receives a product list from the Page and forwards user actions upward. The list is not owned or changed here, satisfying the rule that Organisms may coordinate UI but should not own the application's core data.

**AddProductForm — Organism.** This is the correct home for the form's local UI state, controllers, category selection, validation, and submit coordination. It validates the name and price, packages the valid field values into `ProductFormData`, and sends that data to the Page through `onSubmit`. It does not assign product IDs, add to the product list, or show the success message. That creates a clear Organism/Page boundary: the Organism manages the form interaction while the Page performs the real catalog state update.

### Template

**CatalogTemplate — Template.** `CatalogTemplate` controls only the screen layout: `Scaffold`, scrolling, padding, spacing, divider, and the positions of the app bar, search section, catalog section, and add-product section. All of those areas are accepted as widget slots. The file never imports `Product` or any domain model, so it follows the requirement that Templates must not own or know real application data.

### Page

**CatalogPage — Page.** `CatalogPage` is the only Atomic Design UI layer that owns the actual product list, next product ID, and current search query. It performs filtering, deletion, creation of new `Product` objects, and the SnackBar feedback that depends on real catalog actions. It wires the real data down into Organisms and the Template, which matches the rule that Pages connect actual application state to the lower presentation layers.

## Classification I Was Least Certain About

The closest classification decision was `ProductCard`. It could look small enough to call a Molecule, but it combines multiple separate Molecules (`ProductInfo` and `ProductActions`) plus an Atom and represents a complete repeated catalog region with its own interaction boundary. For that reason I classified it as an Organism. The important layering rule is still preserved: it receives data and callbacks from above and never owns or mutates the Page's product list.

## Behavior Preserved from the Starter

- Search still filters product names case-insensitively as the user types.
- The original seven products, names, prices, categories, and icons are unchanged.
- “Add to Cart” still shows the same confirmation text.
- Delete still immediately removes the selected product.
- Product-name validation still requires a non-empty value.
- Price validation still requires a value, a valid number, and a value greater than zero.
- Description remains optional.
- A newly added product still uses the inventory icon and the selected category.
- Successful submit still clears the form fields, increments the ID, resets the search state, and shows the green “added to catalog” SnackBar.
