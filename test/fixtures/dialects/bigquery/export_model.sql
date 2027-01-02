EXPORT MODEL mydataset.mymodel;

EXPORT MODEL mydataset.mymodel
OPTIONS (URI = 'gs://bucket/path');

EXPORT MODEL `myproject.mydataset.mymodel`
OPTIONS (URI = 'gs://bucket/path', TRIAL_ID = 12);
