20191222 11:04-: start working on quality estimation project that is capstone for 'introduction for machine learning'. i will use this research in my phd as well.
20191222 -16:15: created script `simple-methods.py` with comparison of 3 simple methods: decision trees, svm and mlp. results for best metods (in par svm and mlp) are at the level of 70%.
20200104 16:30-: preparing enviroment for runtime - this will be some kind of nematus server that will be able to translate sentence and then assign quality score? i'm not sure, but probably yes. i will download wmt model for this and also i'll try make sense of the LM provided in the data, so it can be used.
20200104 -19:37: finishing work for today. I've prepared pre-trained models for nematus (but i think that won't be used here). i've prepared few feature functions, that can be used in runtime. i've read quest++ src and found a goldmine of features and a way to implement them as well as a way to tune DT. i've draw some kind of gui for the system, i think it would be really cool to have a dt that will print feature list importance that then can be visualized in lstm_viz like tool.
20200106 17:00-: making this project push ready for github, as I want to test it on external data. This will require creating some wrappers to run it smoothly.
20200106 -21:15: uff, made a shit today. I'm really baaaaaad at conda enviroments. i made such a mess with them that it took me over an hour to make it work somehow. so in a result todays session didn't bring much to the project, just some not workin wrappers, but i guess next time i'll make it work.
20200107 20:58-: will add use feature to the project.
20200107 -22:58: adding use didn't bring much improvements, only slight improvement to decision trees.
20200111 14:35-: refactor day. i will create repo on github and push all my work.
20200111 -17:11: didn't do much, i have really long teeths today :(
20200119 14:00-: refactoring main learning script
20200119 -22:03: done with refactoring. i got framework for further extentions. just fyi, i didn't spend all that time coding, i had like 2 meals, dog walk and all other unrelated things :)
20200120 21:00-: writting some lorem-ipsum to save model, load it etc.
20200120 -22:30: ok, i'm quite happy with what i've got with this refactoring job. all inference and most feature_extraction is still only mockup, but anyway i have moved train/inference/feature extraction logic to different files
20200122 19:43-: start working on feature extraction
20200122 -23:36: oh boy... i've been working for a long, long time on generation of features 4 and 5, based on SRILM and although some simple 2 token examples are working (i mean returning correct score), the remaining are a mess and I can really tell what is going on. what-the-heck
20200123 21:50-: will work on sniplets for division data to 4 quartiles. also will move report-related description from repo to this wiki. 
20200123 -22:07: ok, i'm to tired, only some minor changes to documentation.
20200124 20:20-: will work on feature extraction.
20200124 -23:22: added quantile freq function to feature extraction (but without checking). added lm sent prob function (but without checking). adding decision tree config and parts in learning module to run it. it's friday, so i'm not commiting a shit. this would definately break something and i'm drinking wine.
20200125 15:26-: will finish yesterday feature implementation (testing it). will add mlp.
20200125 -18:20: mlp was added. feature extraction was fixed a little bit, and although it still need further work it is a step further.
20200126 14:30-: will work moslty on report. once it is finished i will go back to feautre extraction module.
20200126 -18:10: first version of report is ready. i've been working on feature extraction.
20200126 22:04-: will work on feature extraction.
20200126 -23:46: feature extraction although very slow is working for 13 out of 17 features.
