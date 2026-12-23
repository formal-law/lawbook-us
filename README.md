# United States lawbook

Start with the [Constitution](constitution/README.md) or the [provision index](constitution/SOURCE.md). The text is indexed in full within the stated source boundary. Only individual questions have been formalized. [Guided cases](checks/README.md) hold the hypothetical records separately from the rules. The [reader](reader/build.py) builds from a pinned transcription offline.

Place this directory beside `hereby` and `reader`. Run from here with Python 3 and the Hereby Lean toolchain. The manifests import definitions from the sibling Hereby library. The guide uses the portable reader interface.

```sh
bash check.sh
bash check.sh --reader
```

The second command adds both readers and browser tests. It requires Node, Playwright and Chromium. Set `CHROMIUM` for a browser installed separately. Open `build/reader/index.html` to read the law, or `build/guide/index.html` to try scenarios. Keep generated pages under `build/` and out of the source folders.

The [review notes](REVIEW.md) record counterexamples and the limits of the two most recent studies. The starting point is the [last combined framework revision](https://github.com/formal-law/hereby/tree/9c6d6e5). It includes the original history of the rules, checks and transcription. The three Article VI register challenges formerly in the framework's environment tests now run in `checks/check.py`. The substantive books, transcription and records are unchanged by the move.
