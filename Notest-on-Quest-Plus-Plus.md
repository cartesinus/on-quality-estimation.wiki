# notes
- download and compile SRILM http://www.speech.sri.com/projects/srilm/download.html
- remember to add path in Quest++ config file (/srilm)
- features from `config/config.sentence-level.properties` are leading to `config/features/features_blackbox_17.xml` config:
  features:{1022={}, 1054={}, 1053={}, 1075={}, 1074={}, 1050={}, 1006={}, 1049={}, 1015={}, 1036={}, 1058={}, 1002={}, 1046={}, 1057={}, 1001={}, 1012={}, 1009={}}
- in output file features are sorted by feature number, so we end up with: 1001, 1002, 1006, 1009, 1012, 1015, 1022, 1036, 1046, 1049, 1050, 1053, 1054, 1057, 1058, 1074, 1075

## arpa lm + srilm
### create lm
to create lm in arpa format using srilm:
```bash
./ngram-count -order 3 -interpolate -text corpus.de -lm lm.tok.de
```

### ngram count
to create ngram-count with srilm:
```bash
./ngram-count -order 3 -text ~/downloads/corpus.en -write ngram-count.en
```
but i'm not sure how to make header as in WMT18:
```
0-gram^I4^I9^I43^I4174953^I$
1-gram^I4^I6^I15^I2838983^I$
2-gram^I3^I5^I9^I130611^I$
```
...simply counting and dividing? :dagger: [this?](https://scikit-learn.org/stable/modules/generated/sklearn.preprocessing.QuantileTransformer.html) anyone?

```python
import numpy as np
from sklearn.preprocessing import QuantileTransformer
data = np.loadtxt('ngram-count.en').reshape(1, -1)
qt = QuantileTransformer(n_quantiles=4, random_state=0)
qt.fit_transform(data)
```

## feature 1054 reverse
feature description: average trigram frequency in quartile 1 of frequency (lower frequency words) in the corpus of the source sentence

where everything starts (Feature1054.java):
```java
private int[][] cutOffs;    //for storing cut-off frequencies
public int getCutOff(int ngramSize, int pos) {
    return cutOffs[ngramSize - 1][pos - 1];
}
// (...)
this.addResource("source.ngram"); // -> ./lang_resources/english/english_ngram.ngram.clean
// (...)
ArrayList<String> ngrams = source.getNGrams(3); // (size)
//in ./tools/NgramCountProcessor.java: s.setValue("ngramcount", this.lm);
LanguageModel lm = (LanguageModel) source.getValue("ngramcount");
int cutOff = lm.getCutOff(3, 1); // (size, quart)
while (ngram.iterator()) {
    freq = lm.getFreq(ngram, 3); // (ngram, size)
    if (freq <= cutOff && freq > 0) {
        count++;
    }
}
// return
setValue((float) count / ngrams.size());
```
how quartile is computed (NGramProcessor.java):
```java
// this should be header of ./lang_resources/english/english_ngram.ngram.clean:
/*
0-gram^I4^I9^I43^I4174953^I$
1-gram^I4^I6^I15^I2838983^I$
2-gram^I3^I5^I9^I130611^I$
*/
BufferedReader br = new BufferedReader(new InputStreamReader(new FileInputStream(corpus), "utf-8"));
int[][] cutOffs = new int[nSize][4];
for (int i = 0; i < nSize; i++) {
    lineSplit = line.split("\t");
    for (int j = 0; j < 4; j++) {
        cutOffs[i][j] = Integer.parseInt(lineSplit[j + 1]);
    }
}
lm.setCutOffs(cutOffs);
```
example:
'Lately, with gold prices up more than 300% over the last decade, it is harder than ever.'
in LM
should return `0.03448276`