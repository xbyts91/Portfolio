# Typst Templates

The `portfolio.typ` file defines the shared page setup and theorem environments.

## Usage

```typst
#import "../../templates/typst/portfolio.typ": *

#show: portfolio.with(
  "Document Title",
  subtitle: "Document Subtitle",
  author: "Leo",
  reference: [Reference or source information]
)
```

## Available Environments

- `theorem`
- `definition`
- `proposition`
- `lemma`
- `remark`
- `proof`
- `code`
