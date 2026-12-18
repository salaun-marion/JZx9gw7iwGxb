// Created with jtex v.1.0.21
#import "jdh.typ": *

#import "myst-imports.typ": *

#let tableStyle = (
  map-cells: cell => {
    if (cell.y == 0) {
      return (..cell, content: strong(text(cell.content, 8pt)))
    }
    (..cell, content: text(cell.content, 8pt))
  },
  auto-vlines: false,
  map-hlines: line => {
    if (line.y == 0 or line.y == 1) {
      line.stroke = gray + 1pt;
    } else {
      line.stroke = 0pt;
    }
    return line
  },
)

#show: template.with(
  frontmatter: (
    title: "Mapping the Latent Past: Assessing Large Language Models as Digital Tools through Source Criticism",
          open-access: true,
        github: "https://github.com/salaun-marion/JZx9gw7iwGxb",
        doi: "10.1515/jdh-2023-0018",
        // pubmatter takes the venue as a string: the JDH issue name (JDH-041).
        venue: "Digital tools",
            date: datetime(
      year: 2025,
      month: 10,
      day: 30,
    ),
        keywords: ("Large language models","Artificial intelligence","Generative AI","Benchmarking","Optical character recognition","Oral history","Prompt engineering",),
      authors: (
        (
        name: "Daniel Hutchinson",
          orcid: "0000-0003-2759-5318",
              affiliations: ("1"),
        ),
      ),
    affiliations: (
        (
        id: "1",
        name: "Belmont Abbey College",
      ),
      ),
      license: (id: "CC-BY-NC-ND-4.0", name: "Creative Commons Attribution Non Commercial No Derivatives 4.0 International", url: "https://creativecommons.org/licenses/by-nc-nd/4.0/"),
    ),
  options: (
      qr_code: "files/qr-c39f0f4e0fbb0b6952ba4c3f693d66a4.png",
        fingerprint: "files/fingerprint-9da3e26a25d8d19a595c979527420d63.svg",
        article_url: "https://journalofdigitalhistory.org/en/article/JZx9gw7iwGxb",
          figure_placement: "none",
    ),
  parts: (
      abstract: [This article examines how digital historians can use large language models (LLMs) as research tools while critically assessing their limitations through source criticism of their underlying training data. Case studies of LLM performance on historical knowledge benchmarks, oral history transcriptions, and OCR corrections reveal how these technologies encode patterns of whose history has been digitised and made computationally legible. These variations in performance across linguistic and temporal domains reveal the uneven terrain of knowledge encoded within generative AI systems. By mapping this "jagged frontier" of AI capabilities, historians can evaluate LLMs not just as tools but as historical sources shaped by the scale and diversity of their training. The article concludes by examining how historians can develop new forms of source criticism to navigate generative AI's uneven potential while contributing to broader debates about these technologies' societal impact.],
    ),
  )

// This may be moved below the first paragraph to start columns later
// #set page(columns: 2, margin: (x: 1.5cm, y: 2cm),)

/* Written by MyST v1.10.1 */

#jdh-cell(2)
//  #region editable=true jupyter={"outputs_hidden": false} slideshow={"slide_type": ""} 

= Introduction <introduction>

//  #endregion 


#jdh-cell(3)
//  #regioneditable=true jupyter={"outputs_hidden": false} slideshow={"slide_type": ""} 

In 2003, Roy Rosenzweig predicted that digital historians would need to develop new techniques "to research, write, and teach in a world of unheard-of historical abundance" #cite(<Rosenzweig2003>). Over the past two decades historians have risen to this challenge, embracing digital mapping, network analysis, distant reading of large text collections, and machine learning as part of a growing methodological toolkit #cite(<GrahamEtAl2015>). The use of these tools also revealed that every approach possesses distinct strengths and weaknesses, qualities informed not only by practical use but also by critical and ethical perspectives. Generative artificial intelligence (AI) has emerged as another potential tool for historians, particularly large language models (LLMs), the most prominent form of this technology. These models possess striking capacities to generate, interpret, and manipulate data across a range of modalities. The rapidly-expanding scope of these capabilities and their limits remain intensely debated, as do their broader social, economic, cultural, and environmental impacts. Yet while still an emerging technology, historians are already demonstrating generative AI's potential as a versatile digital tool. Historians are also contributing to the critical discourse surrounding this new domain, raising key questions about how these models are created, their propensity to reinforce existing inequalities, and their potential to distort our understanding of the past (Meadows \& Sternfeld, 2023).

//  #endregion 


#jdh-cell(4)
//  #regioneditable=true jupyter={"outputs_hidden": false} slideshow={"slide_type": ""} 

Sarah Oberbichler and Cindarella Petz advance this dialogue by distinguishing between AI applications as tools that support existing research processes and AI as methods that shape historical interpretation itself. They convincingly argue that "researchers using AI as a supporting tool need basic AI literacy to effectively utilise these technologies while maintaining critical awareness of their limitations" #cite(<OberbichlerPetz2025>). This distinction becomes particularly salient when considering LLMs as a new form of historical source. The contours of these sources can be read through the nature of their training, the data hierarchies encoded within them, and the patterns that inform their responses. LLMs represent an algorithmic cartography of our collective digital culture, featuring prominent peaks of capability as well as uncanny valleys of stochastic distortion. In making these sources legible we can examine how these models are influenced by their time and place, and anchored by a particular and often distorted view of the world. Exploring this uneven terrain represents an approach Ted Underwood has described as mapping the "latent space" of generative AI, where these computational landscapes can be utilised for scholarly ends #cite(<Underwood2021>). However, as Frédéric Clavert reminds us, this terrain is not a neutral expanse. It is instead a "grid of interpretations," a matrix by which underlying cultural hierarchies determine how models organise and recombine the basis for their abilities: their training data. As historians explore and critique generative AI, understanding this relationship offers important insights into its potential use #cite(<Clavert2024>).

//  #endregion 


#jdh-cell(5)
//  #region editable=true jupyter={"outputs_hidden": false} raw_mimetype="" slideshow={"slide_type": ""} 

= What Do AIs "Know" About History? Evaluating LLMs as Historical Sources <what-do-ais-know-about-history-evaluating-llms-as-historical-sources>

//  #endregion 


#jdh-cell(6)
//  #regioneditable=true jupyter={"outputs_hidden": false} slideshow={"slide_type": ""} 

Mapping this algorithmic cartography requires an understanding of how these models learn about the past and what they "know" about history\; and perhaps more importantly, whose past has been learned and whose history remains obscured. A useful tool in reading these models as sources are technical assessments of their capacities for historical knowledge. By examining where models excel and where they falter, we can trace how their training data amplifies certain voices while silencing others. Such assessments can inform the use of generative AI for historical ends.

At the most fundamental level generative AI models are statistical representations of the datasets on which they are trained. Machine learning techniques like deep learning and innovations like the Transformer network architecture have enabled the development of models that can extract and encode patterns from massive datasets #cite(<VaswaniEtAl2023>). Researchers have further discovered that these models exhibit a range of "emergent" capabilities (Wei et al., 2022). For example, LLMs can summarise texts, perform language translation, write working computer code, and compose informative responses on a wide array of subjects - all without specific training on how to perform such tasks #cite(<BrownEtAl2020>). Moreover, these emergent capacities seem to "scale", meaning new models exhibit enhanced performance through training on ever-greater quantities of data and computation #cite(<KaplanEtAl2020>). The nature of these emergent capacities remains a matter of intense research and debate, as do the ethical and legal questions surrounding their use. However, a growing body of research suggests that forms of historical competency are among these emergent capacities - but such competencies emerge unevenly, a reflection of the selective patterns of whose past is ultimately encoded into these models.

Assessing these capacities requires analytical humility, particularly regarding claims concerning LLM "knowledge" and "understanding." Incisive critics of this technology characterise LLMs as "stochastic parrots" that excel at mimicry rather than comprehension #cite(<BenderEtAlnd>). Direct engagement with these models quickly reveals both their remarkable breadth and their narrow limits. Yet these limitations do not mean LLMs are of no interest or utility to historians. Indeed, the facility of these models in reflecting and recombining their training data represents a distinctive form of engaging with the past. Such engagement is grounded in probabilistic synthesis rather than analytical understanding, but precisely for that reason LLMs are worth investigating as a computational distillation of how the past has been recorded, preserved, and digitised. While the technical complexities of natural language processing and machine learning are increasingly common features of the historian's toolkit, technical expertise in these domains is helpful but not necessary to assess the historical capacities of LLMs. It is from the traditional vantage of source criticism that historians possess a unique perspective in evaluating these technologies. Indeed, the most widely-used measures for LLM historical knowledge was created not by computer scientists, but inadvertently by historians.

Benchmarking - that is systematically testing LLM performance against established forms of historical knowledge - provides an accessible methodology for both evaluating the capabilities of these models and the underlying patterns shaping these capacities. One of the most widely-used measures for LLM performance is the Massive Multitask Language Understanding (MMLU) benchmark, developed in 2021 by researchers led by Dan Hendryks. This benchmark contains nearly 16,000 questions from 57 academic disciplines ranging in difficulty from an elementary educational level to postgraduate curricula in professional domains like law and medicine. History is measured in this benchmark through some six hundred questions taken from the Advanced Placement (A.P.) curricula for U.S., European, and World history #cite(<HendrycksEtAl2021>). Hundreds of thousands of secondary students across the globe annually enrol in these curricula, which are designed to replicate the rigours of an introductory, university-level history course. The educators who developed and refined these programs likely never imagined their work would serve as a technical benchmark, and the appropriateness of such a standard can be debated #cite(<Marshall2020>), #cite(<Wong2018>). Yet this benchmark, however imperfect, offers historians an accessible means to evaluate this highly technical domain.

//  #endregion 


#jdh-cell(7)
//  #region editable=true jupyter={"outputs_hidden": false} slideshow={"slide_type": ""} 

In this benchmark, LLMs are given an excerpt from a historical source followed by a multiple-choice question, and are then instructed to identify the correct answer. Below is an example question drawn from the U.S. History curriculum:

*U.S. History Benchmark, Question 5:*

This question refers to the following information.

#quote(block: true)["I was once a tool of oppression \
And as green as a sucker could be \
And monopolies banded together \
To beat a poor hayseed like me."

"The railroads and old party bosses \
Together did sweetly agree\; \
And they thought there would be little trouble \
In working a hayseed like me. . . ."]_The Hayseed_

The song, and the movement that it was connected to, highlight which of the following developments in the broader society in the late 1800s?

*A*: Corruption in government, especially as it related to big business, energised the public to demand increased popular control and reform of local, state, and national governments. \
*B*: A large-scale movement of struggling African American and white farmers, as well as urban factory workers, was able to exert a great deal of leverage over federal legislation. \
*C*: The two-party system of the era broke down and led to the emergence of an additional major party that was able to win control of Congress within ten years of its founding. \
*D*: Continued skirmishes on the frontier in the 1890s with American Indians created a sense of fear and bitterness among western farmers.

*Correct Answer: A*

//  #endregion 


#jdh-cell(8)
//  #regionjupyter={"outputs_hidden": false} 

The MMLU benchmarks were first tested in 2021 against the then-leading LLM, OpenAI's GPT-3. Twenty-five percent accuracy represented random chance\; ninety percent performance reflected expert-level accuracy. GPT-3 achieved over fifty percent accuracy, and its performance in these fields numbered among the top third of all the academic disciplines in the benchmarks. However, in no field did GPT-3 achieve expert-level accuracy #cite(<HendrycksEtAl2021>). Yet GPT-3's successors, scaled on ever greater quantities of data, moved decisively past the benchmark's measurement for competence into the range of subject expertise.

Research into how LLMs develop capabilities during training - called mechanistic interpretability - offers suggestive evidence in explaining these gains. The Pythia LLM series, developed by EleutherAI, consists of models trained to different sizes, allowing researchers to study how different types of performance emerge during training #cite(<BidermanEtAl2023>). Researchers developed an approach to track the emergence of historical capabilities across this series at distinct points in LLM development: across the model's training process, through its model architecture, and with increasing model size. They observed that physics and mathematics were domains that manifested earlier in the training process, while historical fluencies emerged only as the models grew larger in size. This research suggests that historical frameworks only emerge when a model has been trained on sufficient amounts of data, and that such capabilities require more sophisticated patterns built up during training #cite(<SawmyaEtAl2025>). However, once that scaling occurs and "emergence" is reached, the gains are substantial.

Rapid advances in model development have occurred since 2021, and so too has LLM performance on the MMLU. Below are results from a replication study conducted in September 2024 across a series of leading LLMs, along with the initial Hendryks test:

//  #endregion 

#show figure: set block(breakable: breakableDefault)
#figure(
  image("files/Table 1 - MMLU Bench-0917259447715ebf819a7470ccaba340.png", width: 100%),
  caption: [
Accuracy of Selected LLMs on History Questions in the MMLU Benchmarks
],
  kind: "figure",
  supplement: [Figure],
) <fig:llm>


#jdh-cell(10)

#hermeneutics-block[
The specific accuracy rates for GPT-3 for the initial Hendryks study: US History, 52.9%\; European History, 53.9+%\; and World History, 56.1%. Full data for questions for history and other disciplines can be found at: #cite(<Hendrycks2023>). Many thanks to Dan Hendrycks for sharing the discipline-specific accuracy rates for these fields. Data from this replication study can be accessed via the HELM Leaderboard for the MMLU Benchmark, hosted by the Center for Research on Foundation Models at Stanford University #cite(<MaiLiang2024>).


]


#jdh-cell(11)
//  #regioneditable=true jupyter={"outputs_hidden": false} slideshow={"slide_type": ""} 

Rapid advances on this benchmark have been made in just a few years, with a variety of commercial and open-source LLMs now demonstrating expert-level accuracy on all three of the history subject exams. These findings mirror the striking performance of generative AI models in other knowledge domains such as medical school curricula #cite(<NoriEtAl2023>), bar exams #cite(<Katz2022>), and a host of other standardised assessments #cite(<OpenAI2023>).

Yet, why do some LLMs perform better in some knowledge domains than others? Why does a model correctly answer one question, while other questions generate errors? There is a temptation to parse the model's performance in ways relatable to our human perspective. The human test taker might approach the question by assessing what types of historical thinking is required, what sort of knowledge is offered by the options, and how the historical source relates to the question. But, of course, LLMs aren't human - and unlike the human test taker, these models have already seen the questions in advance. In 2024 alone, over 950,000 students took A.P. History exams #cite(<Boardnd>). Significant online resources have emerged to serve the sizeable population of students and instructors participating in this international curriculum. Hundreds of exam questions have migrated online via the collective efforts of the test prep publishing industry, various study apps, and uploaded example tests. Given the scale of LLM training sets, many of these models have been trained on the very questions meant to test their competencies, a phenomenon known as "benchmark leakage" #cite(<XuEtAl2024>). This raises fundamental questions about what benchmarks like the MMLU actually measures. If those who critique LLMs as "stochastic parrots" are correct, these gains in performance come from improvements in models memorising their training data through intensive computational training, and not through gains in analytical abilities #cite(<BenderEtAlnd>).

It's useful then to reflect on what data the model is actually memorising, as the emergent capabilities of LLMs derive from the vast datasets used to train them. The data collection built for training one of the first notable LLMs, OpenAI's GPT-3 model, encompassed the majority of English-language Wikipedia, Reddit's thousands of discussion forums, extensive corpora of digitised books and academic articles, and the billions of web pages contained in the Common Crawl repository #cite(<BrownEtAl2020>). The training sets used for subsequent LLMs often remain obscure, as AI firms keep their data a highly valued proprietary asset (ironically, perhaps, as the future of LLMs may depend on pending litigation concerning copyright infringement in the use of this data). But however vast the scale of such training sets, they nonetheless reflect the particular composition of our digital world: the most prevalent voices that have been digitised, the knowledge systems that inform them, and the dynamics of the analog world that produced them. Thus, such benchmarks might better be thought of as a measure of a LLM's "artificial memory", rather than "artificial intelligence."

Embedded within that memory are the legacies of the primary dataset for training LLMs: the Internet itself. While developers seek to remove potentially offensive texts from their training sets, the sheer scale of this data makes selective curation a significant technical challenge. This reality has troubled previous AI implementations. Well-intentioned researchers have created chatbots that spew hateful invective, human resources applications that refuse to hire female applicants, and algorithms based on criminal justice sentencing guidelines that starkly reinforce racial disparities already prevalent in the carceral system #cite(<BartonGenie2019>). Early models in the GPT series have been known to unexpectedly generate responses in innocuous contexts containing violent imagery, sexually explicit language, and racial, ethnic, and religious slurs #cite(<Strickland2021>). These findings further confirm the prescient warnings offered by scholars such as Safiya Umoja Noble #cite(<Noble2018>), Timnit Gebru #cite(<Gebru2020>), Ruha Benjamin #cite(<Benjamin2019>), Kate Crawford #cite(<Crawford2021>), and Trevor Paglen #cite(<CrawfordPaglennd>) on digital practices that reinforce analog inequalities. Some AI researchers consider such behaviours as lamentable but solvable problems through further technical advances, particularly with the use of methods like Reinforcement Learning from Human Feedback (RLHF) #cite(<ChristianoEtAl2023>). Reducing the impact of such biases is a significant research area, particularly through the creation of smaller, more carefully curated datasets for AI training. However, historians may share the skepticism of some researchers concerning such mitigations #cite(<GehmanEtAl2020>). Bias emerges from more than just explicit language or imagery but from the very structures of societies. Can any historical source be separated from its context as a neutral artefact, free of its creator's perspective and the influences of its time? What about the untold millions of sources that make up the scale of an LLM's training set?

A further consideration is not only do LLMs reproduce existing distortions from their source data, but also generate new forms of misinformation. LLMs tend to confidently assert error as fact, a phenomenon described by AI researchers as "hallucinations." Unlike traditional historical sources where inconsistency or implausibility can be used to judge sources, hallucinations emerge from the same statistical processes that generate accurate information, errors seamlessly integrated and contextually appropriate even when factually false. This tendency represents a major challenge in LLM research and for many practical applications of this technology #cite(<JiEtAl2023>). Rectifying such hallucinations is a significant area of LLM research. However, some scholars, like computational linguist Emily Bender, argue that such behaviours are inherent flaws in LLMs #cite(<OBrien2023>).

Rather than viewing bias and hallucination as technical problems to solve, historians can use them to assess the digitised knowledge that shapes generative AI. LLMs reveal their limitations most clearly at the boundaries of their training data. Studying the nature of these errors offers valuable insights. In examining how historical capabilities emerge unevenly, historians can map more than just what LLMs know - they can also chart the gaps embedded within these models. Indeed, subsequent benchmarking studies help illustrate these patterns, exposing not just what LLMs "know", but whose knowledge they amplify and whose perspectives remain obscured. Recent studies reveal that LLMs depend as much on the composition of training data as on computational scale, exposing systematic hierarchies across three key dimensions: linguistic representation, geographic inclusion, and interpretive complexity.

Linguistic hierarchies emerge starkly in specialised benchmarks. FoundaBench, a Chinese knowledge benchmark of over 3,000 questions akin to the MMLU, employed 200 multi-choice questions to assess LLM performance on questions on Chinese history gauged at the middle and high school levels. Smaller LLMs trained on extensive Chinese-language training data were found to outperform larger multilingual models like GPT-4 #cite(<LiEtAl2024>). This finding suggests that training data composition, not just computational scale, is a key indicator of historical capabilities, revealing how linguistic representation creates uneven performance across cultural domains.

Geographic representation reveals even starker disparities. The HiST-LLM benchmark is based on 36,000 data points contained in the Seshat Global History Databank, a structured repository containing data from 600 historical societies from every United Nations region and drawn from the Neolithic period to the Industrial Revolution. Scholars used this benchmark to test seven LLMs on historical knowledge domains from across the globe. While all the LLMs performed better than random chance, none performed at an expert level. Moreover, LLM performance was weakest in questions relating to sub-Saharan Africa and Oceania. Such weaknesses are suggestive of the limited training data from these areas, reflecting a longer history of unequal access to digitalisation, preservation, and infrastructure - digital divides now embedded in AI systems #cite(<HauserEtAl2024>).

The most severe limitations emerge when benchmarks test interpretive rather than factual capabilities. The HiBenchLLM study challenged 14 leading LLMs on French regional history, specifically the history of the Poitou region. Unlike multiple-choice formats, these questions demanded responses featuring qualitative analysis and contextual understanding. Models averaged only 38% accuracy, with performance varying dramatically across question types. Even extensive French-language training proved insufficient for complex interpretive tasks, suggesting that LLMs are at their best when confronting "precise data about well-defined topics" but struggle with the analytical approaches central to historical scholarship #cite(<ChartierEtAl2025>).

Collectively, these benchmarking studies reveal LLMs as sources with distinct characteristics that directly inform their use in digital scholarship. When LLMs excel at certain tasks, they're often drawing on well-represented training patterns\; when they falter, they may be encountering domains outside their inherited knowledge base. The uneven landscape of LLM historical knowledge - expert-level performance on A.P. curricula but systematic gaps in non-Western domains - exposes more than just technical limitations. These patterns reveal how historical knowledge has been preserved, prioritised, and made computationally accessible. LLMs do not know history\; they instead reflect the particular version of history that has survived the transition from analog to digital, from local to global, and from a diverse chorus of individual voices to a singular, probabilistic synthesis. The following case studies examine this dynamic between amplification and silence across different use cases, beginning with technologies designed to capture voices themselves.

//  #endregion 


#jdh-cell(12)
//  #region editable=true jupyter={"outputs_hidden": false} slideshow={"slide_type": ""} 

= Case Studies: LLMs as Tools for Data Preparation <case-studies-llms-as-tools-for-data-preparation>

//  #endregion 


#jdh-cell(13)
//  #regionjupyter={"outputs_hidden": false} 

Navigating the uneven terrain of LLM capabilities requires understanding what Ethan Mollick describes as the "jagged frontier": a landscape where peaks of performance in well-represented domains contrast sharply with valleys of limitation on the edges of their training data #cite(<Mollick2024>). While future technical advances might smooth the contours of this frontier, assessing LLMs as sources can help scholars map both the peaks and valleys of this  knowledge space. Such approaches can aid historians in identifying both the emergent capacities of these technologies and their inherited limitations.

Understanding this terrain requires recognising how LLM outputs can be guided and directed. One means for guidance is what researchers call "in-context learning," an emergent ability enabling "language models to learn tasks given only a few examples in the form of demonstration"  #cite(<DongEtAl2024>). This allows historians to selectively activate portions of the model's inherited knowledge across a spectrum of intervention: from guiding responses through contextual examples to retraining the model itself through fine-tuning on specialised datasets. However, such interventions come with their own costs and limitations. Simple prompting techniques require domain expertise but minimal technical resources, while fine-tuning demands substantial computational power and specialised datasets. Moreover, such approaches raise both practical and critical concerns: how best to instruct these models? What analytical frameworks do our demonstrations privilege? Do these interventions merely reshape the inherited biases of LLMs, rather than eliminate them?

The following case studies explore these dynamics at work by focusing on generative AI's potential on foundational tasks instead of more complex forms of interpretation. This progression reflects a strategic approach to LLM evaluation: testing these systems first as tools for data preparation and cleanup, before considering their use as an analytical method. Digitised historical materials frequently require transcriptions, error correction, and metadata extraction - essential but time-consuming tasks that can become research bottlenecks #cite(<DasuJohnson2003>). By examining how LLMs can streamline these key tasks, historians can better assess both their utility and their systematic limitations.

The applied case studies employ a variety of AI systems, most notably OpenAI's GPT-4o and Whisper. These choices merit explicit justification given the broader landscape of available AI systems. These models were selected for their consistent placement at the top of performance benchmarks, their widespread adoption in academic research, and their accessibility through user-friendly interfaces that require minimal technical expertise. This accessibility matters: historians seeking to evaluate AI capabilities do not need to navigate complex computational systems to begin their assessments. However, this use should not be read as an endorsement of proprietary AI systems. Throughout these case studies, open-source/open-weight alternatives like Meta's LLaMA series and EleutherAI's Pythia models are discussed alongside commercial offerings.

Rather than comprehensive performance assessments, these examples illustrate how source criticism can be used to understand generative AI's potential as a research tool. The effectiveness of LLMs in even basic tasks depends heavily on the conventions and biases encoded in their training data. In mapping where these systems excel and where they struggle, these case studies identify methods for mitigating systematic limitations while leveraging the real strengths of LLMs. Indeed, scholars are already finding that within the confines of these limitations there is real potential to advance historical research.

//  #endregion 


#jdh-cell(14)

#hermeneutics-block[
Utilising the Code Examples

The code demonstrations in this article require API keys to access AI models. These keys may offer free access for limited academic use and typically require only email registration. Availability may vary by region.

Below are instructions for obtaining keys from the two primary platforms used in these case studies:

For OpenAI's GPT-4o and Whisper:

+ Visit #link("https://platform.openai.com/signup")[https://platform.openai.com/signup]
+ After email verification, go to #link("https://platform.openai.com/api-keys")[https://platform.openai.com/api-keys]
+ Click *"Create new secret key"* and copy the generated key
+ Insert your key in the code by replacing the empty quotes: os.environ\["OPENAI\_API\_KEY"\] = "your\_key\_here"

For HuggingFace (open-source models):

+ Create a free account at #link("https://huggingface.co/welcome")[https://huggingface.co/welcome]
+ Visit #link("https://huggingface.co/settings/tokens")[https://huggingface.co/settings/tokens]
+ Click *"Create new token"*
+ Copy the generated token
+ Insert your token in the code: os.environ\["HF\_TOKEN"\] = "your\_token\_here"

Both platforms offer extensive documentation for troubleshooting. Readers preferring to avoid commercial services can focus exclusively on the HuggingFace examples, which use open-source alternatives.


]


#jdh-cell(15)
//  #region editable=true jupyter={"outputs_hidden": false} slideshow={"slide_type": ""} 

= Whose Voices Are Heard? LLMs and the Hierarchies of Oral History <whose-voices-are-heard-llms-and-the-hierarchies-of-oral-history>

//  #endregion 


#jdh-cell(16)
//  #regioneditable=true jupyter={"outputs_hidden": false} slideshow={"slide_type": ""} 

Oral history provides a useful case study for demonstrating the potential utility and risks of generative AI. Transcribing audio recordings is a central activity in this methodology, a task typically requiring significant time and labor. As one oral history guide notes, transcribing a single hour typically requires six to eight hours of manual processing and review (Ritchie, 2003). However, specialised generative AI models enable significant streamlining of this task, potentially transforming hours of labor into just minutes. Scholars are already using these techniques to complete multi-lingual transcriptions of aging and vulnerable media #cite(<LeheckaEtAl2023>) and powering new forms of community-based scholarship and teaching (Rochester Institute of Technology, n.d.). However, like an audio system calibrated for certain frequencies, these models perform best on speech most prominently featured in their training. Underrepresented voices and linguistic varieties may be lost in the static.

Notable among generative AI models is Whisper, an audio transcription and translation model developed by OpenAI that belongs to the same Transformer family as the GPT LLM series. Trained on over 680,000 hours of audio recordings and paired transcripts, this model demonstrates performance comparable (and in some cases exceeding) the accuracy rates of human transcriptions on performance benchmarks. Despite these strengths, Whisper is prone to error and hallucination, like other forms of generative AI #cite(<KoeneckeEtAl2024>). Most critically, Whisper reproduces the same linguistic hierarchies found in text-based LLMs.  Approximately 65% of the training data is in English (some 438,000 hours of audio), while the remaining 35% of the corpus represents 98 other distinct languages. The scale of coverage in this subset varies significantly, with many languages represented by less than a thousand hours of data #cite(<RadfordEtAl2022>). Such disparities reflect and reinforce digital divides, creating a computational hierarchy where a privileged few languages become readily audible to AI models while many others remain indistinct.

In this test we'll examine how Whisper's training impacts its performance on oral history transcriptions in two different languages. Below are the first two minutes of a transcribed oral history of historian John Hope Franklin by the Southern Oral History Program at the University of North Carolina #cite(<Franklin1990>). Recorded on audiotape in 1990, this segment features multiple voices, crosstalk, filler words, and background noise - typical features for many oral history recordings, but features that nonetheless complicate efforts to create accurate transcripts. In the code below, we will use Whisper to transcribe the audio segment and compare it against the professionally prepared transcript.

//  #endregion 


#jdh-cell(17)

#hermeneutics-block[
The Whisper series is offered as a series of voice recognition and voice translation models across several tiers of computing power and available on sites like HuggingFace. However, for simplicity this demonstration code uses OpenAI's API for the Whisper-2-large model. As of September 2024, OpenAI charged \$0.36 per hour of recorded time for transcriptions using the API.

For a detailed and informative tutorial on using and analysing Whisper, see: #cite(<Schultz2024>).


]

#narrative-code-block[
```python
# installing libraries
!pip install openai
!pip install jiwer
!pip install rich
!pip install huggingface-hub
```


]#narrative-code-block[
```python
# Enter OpenAI API key in the space below.
# Access to OpenAI's API keys can be found here: https://beta.openai.com/signup

import os
os.environ["OPENAI_API_KEY"] = " "
```


]#narrative-code-block[
```python
# Code for transcribing oral history segment with Whisper API

import requests
from openai import OpenAI
import time
from rich.console import Console
from rich.console import Console
from rich.text import Text

# Initialize the OpenAI client
client = OpenAI()

# URL for the audio file on GitHub
audio_url = "https://github.com/jdh-observer/JZx9gw7iwGxb/raw/refs/heads/main/media/A-0339_edited.mp3"

# Save location for the downloaded audio file
file_path = "./A-0339_edited.mp3"

# Download the audio file and save it locally
response = requests.get(audio_url)
with open(file_path, "wb") as audio_file:
    audio_file.write(response.content)

# Measure the transcription time for the audio file
start_time = time.time()

# Transcribe the audio
with open(file_path, "rb") as audio_file:
    transcription = client.audio.transcriptions.create(
        model="whisper-1", 
        file=audio_file
    )
whisper_transcript = transcription.text

end_time = time.time()

# Calculate the actual transcription time
automation_time = end_time - start_time

# Calculate the estimated transcription time for 1 hour based on the transcription time for audio segment
audio_length_seconds = 153  # 2 minutes and 33 seconds
estimated_time_for_one_hour = (automation_time / audio_length_seconds) * 3600  # Time for 1 hour (3600 seconds)

# Convert estimated time for better readability
hours = int(estimated_time_for_one_hour // 3600)
minutes = int((estimated_time_for_one_hour % 3600) // 60)
seconds = int(estimated_time_for_one_hour % 60)

console = Console()

# Outputs with rich formatting
output_text = (
    f"[bold]Whisper Transcription time:[/bold] {automation_time:.2f} seconds\n\n"
    f"[bold]Estimated Transcription Time for an hour recording at this rate:[/bold] "
    f"{hours} hours, {minutes} minutes, {seconds} seconds\n\n"
    f"[bold]Raw Whisper Transcript[/bold]\n"
    f"[dim]{whisper_transcript}[/dim]"
)

# Print outputs
console.print(output_text, width=console.size.width)
```


]
#jdh-cell(21)
//  #region jupyter={"outputs_hidden": false} 

The code below generates a audio player to listen to the audio segment. Listen and follow along to observe Whisper's performance.

//  #endregion 

#show figure: set block(breakable: breakableDefault)
#figure(
  image("files/sound-f9382e7275db3048949d882435f041b7.svg", width: 100%),
  caption: [
*Citation:* _"John Hope Franklin and John Egerton, Conducted by Oral History Interview with John Hope Franklin, July 27, 1990. Interview A-0339. Southern Oral History Program Collection (\#4007)."_ #link("https://docsouth.unc.edu/sohp/A-0339/menu.html")[https://docsouth.unc.edu/sohp/A-0339/menu.html]  \
#link("https://journalofdigitalhistory.org/en/article/JZx9gw7iwGxb?idx=25")[Listen to the audio online]
],
  kind: "sound",
  supplement: [Sound],
) <aud:franklin>


#jdh-cell(23)
//  #region jupyter={"outputs_hidden": false} 

Based on the professional standard, this excerpt would take approximately fifteen to twenty minutes to manually transcribe. Whisper achieved this in less than ten seconds.

How accurate is the model compared to a human-produced transcript? Due to the stochastic nature of these models, each time you run this code slightly different variations might occur, particularly in the most challenging segments. The code block below visualises a sample transcription produced by Whisper that was annotated and compared against the original. Notable omissions and discrepancies are highlighted. Whisper's accuracy is then calculated via a standard metric for audio transcription, the word error rate (WER).

//  #endregion 

#narrative-code-block[
```python
import requests
import re
from jiwer import wer
from IPython.display import display, HTML

# Function to clean HTML tags
def clean_html(text):
    return re.sub(r'<.*?>', '', text)

# URLs for the transcripts on GitHub
original_file_url = "https://raw.githubusercontent.com/jdh-observer/JZx9gw7iwGxb/refs/heads/main/media/revised_original_transcript_formatted.txt"
whisper_file_url = "https://raw.githubusercontent.com/jdh-observer/JZx9gw7iwGxb/refs/heads/main/media/revised_whisper_transcript_formatted.txt"

# Download and read the contents of the original and whisper transcripts
original_transcript = requests.get(original_file_url).text
whisper_transcript = requests.get(whisper_file_url).text

# Clean the transcripts for WER calculation
cleaned_original_transcript = clean_html(original_transcript)
cleaned_whisper_transcript = clean_html(whisper_transcript)

# Calculate the Word Error Rate (WER)
error_rate = wer(cleaned_original_transcript, cleaned_whisper_transcript)

# Add <br> tags to preserve line breaks in the text
original_transcript = original_transcript.replace('\n', '<br>')
whisper_transcript = whisper_transcript.replace('\n', '<br>')

# Ensure that color highlighting also includes bolding
whisper_transcript = whisper_transcript.replace(
    'style="background-color: #fbb;"',
    'style="background-color: #7C0000; font-weight: bold;"'
)

original_transcript = original_transcript.replace(
    'style="background-color: #bfb;"',
    'style="background-color: #007C00; font-weight: bold;"'
)

# Display the two transcripts side by side using HTML in Jupyter
html_content = f'''
<div style="display: flex;">
    <div style="width: 50%; padding-right: 20px; border-right: 1px solid black;">
        <h4>Original Transcript: (discrepancies in green)</h4>
       {original_transcript}
    </div>
    <div style="width: 50%; padding-left: 20px;">
        <h4>Whisper Transcript: (discrepancies in red)</h4>
        {whisper_transcript}
    </div>
</div>
<br><br>
<div style="text-align: center;">
    <h4>Word Error Rate (WER) for Whisper: {error_rate:.2%}</h4>
</div>
'''

# Render the HTML content in Jupyter
display(HTML(html_content))
```


]
#jdh-cell(25)
//  #regionjupyter={"outputs_hidden": false} 

There are some suggestive observations we can take from these results. Closer inspection of the Whisper transcript shows some errors, a significant omission, differences in syntax, and literal transcriptions that an edited transcript would likely leave out. But given the media format and its audio quality, the oral historian has a solid first draft in seconds. While the WER score indicates a need for final human review, that review will take considerably less effort and enable oral historians to shift their focus to interpreting, annotating, and validating their transcriptions. And even the best human transcriptions still contain errors. Take note of the final paragraph in the original transcript, which names Harvard as the destination of E. Franklin Frazier in 1934\; but the noted sociologist actually joined the faculty of Howard University. Here Whisper accurately corrects a human error in the transcription. Whisper's performance in this particular recording offers an example of its comparative strength in standard forms of English, reflecting the weighting of its training process.

However, its reliability suffers when encountering languages less represented in its training. In the second test we'll use a segment of an oral history conducted in Vietnamese, a language representing some 2,300 hours of the Whisper dataset, or less than one percent of the model's total training data #cite(<RadfordEtAl2021>). Below is an annotated interview of Bao Ninh conducted by the staff of the Vietnam Center and Sam Johnson Vietnam Archive at Texas Tech University versus Whisper's output #cite(<Ninh2005>).

//  #endregion 

#narrative-code-block[
```python
# Code for transcribing oral history segment with Whisper API

import requests
from openai import OpenAI
import time
from rich.console import Console
from rich.console import Console
from rich.text import Text

# Initialize the OpenAI client
client = OpenAI()

# URL for the audio file on GitHub
audio_url = "https://github.com/jdh-observer/JZx9gw7iwGxb/raw/refs/heads/main/media/OH0435_edited.mp3"

# Save location for the downloaded audio file
file_path = "./OH0435_edited.mp3"

# Download the audio file and save it locally
response = requests.get(audio_url)
with open(file_path, "wb") as audio_file:
    audio_file.write(response.content)

# Measure the transcription time for the audio file
start_time = time.time()

# Transcribe the audio
with open(file_path, "rb") as audio_file:
    transcription = client.audio.transcriptions.create(
        model="whisper-1", 
        file=audio_file
    )
whisper_transcript = transcription.text

end_time = time.time()

# Calculate the actual transcription time
automation_time = end_time - start_time

# Calculate the estimated transcription time for 1 hour based on the transcription time for audio segment
audio_length_seconds = 170  # 2 minutes and 50 seconds 
estimated_time_for_one_hour = (automation_time / audio_length_seconds) * 3600  # Time for 1 hour (3600 seconds)

# Convert estimated time for better readability
hours = int(estimated_time_for_one_hour // 3600)
minutes = int((estimated_time_for_one_hour % 3600) // 60)
seconds = int(estimated_time_for_one_hour % 60)

console = Console()

# Outputs with rich formatting
output_text = (
    f"[bold]Whisper Transcription time:[/bold] {automation_time:.2f} seconds\n\n"
    f"[bold]Estimated Transcription Time for an hour recording at this rate:[/bold] "
    f"{hours} hours, {minutes} minutes, {seconds} seconds\n\n"
    f"[bold]Raw Whisper Transcript[/bold]\n"
    f"[dim]{whisper_transcript}[/dim]"
)

# Print outputs
console.print(output_text, width=console.size.width)
```


]
#jdh-cell(27)
//  #region jupyter={"outputs_hidden": false} 

Below is the raw audio of the interview. As in the last recording, there is crosstalk, background noise, and multiple speakers.

//  #endregion 

#show figure: set block(breakable: breakableDefault)
#figure(
  image("files/sound-f9382e7275db3048949d882435f041b7.svg", width: 100%),
  caption: [
*Citation:* _"Interview with Bao Ninh, Conducted by Richard B. Verrone and Khanh Le. March 17, 2005. Interview OH0435. Vietnam Center and Sam Johnson Vietnam Archive, Texas Tech University."_ #link("https://vva.vietnam.ttu.edu/repositories/2/digital_objects/412347", "https://vva.vietnam.ttu.edu/repositories/2/digital_objects/412347")  \
#link("https://journalofdigitalhistory.org/en/article/JZx9gw7iwGxb?idx=31")[Listen to the audio online]
],
  kind: "sound",
  supplement: [Sound],
) <aud:baoninh>


#jdh-cell(29)
//  #region jupyter={"outputs_hidden": false} 

To measure Whisper's accuracy another annotated transcription is compared against the professionally prepared transcript. Notable omissions and discrepancies are highlighted, with the WER score displayed.

//  #endregion 

#narrative-code-block[
```python
import requests
import re
from jiwer import wer
from IPython.display import display, HTML

# Function to clean HTML tags
def clean_html(text):
    return re.sub(r'<.*?>', '', text)

# URLs for the transcripts on GitHub
original_file_url = "https://raw.githubusercontent.com/jdh-observer/JZx9gw7iwGxb/refs/heads/main/media/vi_original_highlighted_2.txt"
whisper_file_url = "https://raw.githubusercontent.com/jdh-observer/JZx9gw7iwGxb/refs/heads/main/media/vi_whisper_highlighted_2.txt"

# Download and read the contents of the original and whisper transcripts
original_transcript = requests.get(original_file_url).text
whisper_transcript = requests.get(whisper_file_url).text

# Clean the transcripts for WER calculation
cleaned_original_transcript = clean_html(original_transcript)
cleaned_whisper_transcript = clean_html(whisper_transcript)

# Calculate the Word Error Rate (WER)
error_rate = wer(cleaned_original_transcript, cleaned_whisper_transcript)

# Add <br> tags to preserve line breaks in the text
original_transcript = original_transcript.replace('\n', '<br>')
whisper_transcript = whisper_transcript.replace('\n', '<br>')

# Ensure that color highlighting also includes bolding
whisper_transcript = whisper_transcript.replace(
    'style="background-color:#fbb;"',
    'style="background-color:#7C0000; font-weight: bold;"'
)

original_transcript = original_transcript.replace(
    'style="background-color:#bfb;"',
    'style="background-color:#007C00;font-weight: bold;"'
)

# Display the two transcripts side by side using HTML in Jupyter
html_content = f'''
<div style="display: flex;">
    <div style="width: 50%; padding-right: 20px; border-right: 1px solid black;">
        <h4>Original Transcript: (discrepancies in green)</h4>
       {original_transcript}
    </div>
    <div style="width: 50%; padding-left: 20px;">
        <h4>Whisper Transcript: (discrepancies in red)</h4>
        {whisper_transcript}
    </div>
</div>
<br><br>
<div style="text-align: center;">
    <h4>Word Error Rate (WER) for Whisper: {error_rate:.2%}</h4>
</div>
'''

# Render the HTML content in Jupyter
display(HTML(html_content))
```


]
#jdh-cell(31)
//  #regionjupyter={"outputs_hidden": false} 

These results offer a marked contrast to the previous example. In the English language transcript, Whisper largely captured the audio content with reasonable fidelity, although its errors and omissions still indicate the importance of human review. In contrast, the Vietnamese transcript features a variety of significant distortions, ranging from phonetic errors to hallucinated text. Perhaps most concerning is the model's inability to effectively capture important terms from the recording such as Việt Minh (North Vietnam's Communist movement) and Tây Nguyên (the Central Highlands region of Vietnam). Such findings illustrate how generative AI's performance degrades at the margins of its training.

However, the relationship between training data and performance is more nuanced than simple hour counts suggest, as the diversity of data proves as crucial as its scale. For example, a study examining Whisper's performance on two Mandarin language datasets found a wide variation in transcription reliability, despite the presence of 35,000 hours of this language in Whisper's dataset, making it the second most prominent language besides English #cite(<RadfordEtAl2022>). Closer examination revealed that one of the datasets was primarily based on mainland Chinese dialects while the other was compiled from Mandarin speakers from Singapore and Malaysia. While the underlying language of both datasets are the same, the regional distinctions between the two resulted in a significant divergence in performance #cite(<PengEtAl2023>). Such findings suggest that data hierarchies operate not just between languages but within them, reflective of the larger geographic and cultural patterns encoded within generative AI systems.

Understanding these limitations enables targeted strategies for overcoming them. One notable example is the development of custom transcription models trained for a distinctive archive. The Shoah Foundation Institute's Visual History Archive (SHI-VHA) is a collection of 54,000 interviews of Holocaust survivors in 32 languages. While the bulk of these recordings are in English, a substantial collection were recorded in German and Czech. Moreover, the advanced age of most of the interviewees (averaging 75 years old), the presence of heavy accents, and the emotionally charged nature of the interviews resulted in recordings difficult for multilingual models like Whisper to accurately transcribe. Researchers at the University of West Bohemia Pilsen developed custom transcription models trained on the distinct features of the archive itself, and specialised for each language. Collectively these monolingual models were far smaller in terms of their datasets (24,000 hours in total) when compared the scale of Whisper's training (680,000 hours), but that specialisation made all the difference. Fine-tuning these specialised models produced transcriptions that significantly outperformed Whisper #cite(<LeheckaEtAl2023>).

What are the implications of these findings? In considering generative AI models like Whisper for oral history transcriptions, historians should consider whose voices are most amplified by these technologies and whose voices are comparatively silent. For interviews conducted in high-frequency languages and in standard diction, such models can effectively streamline and accelerate a labor-intensive process, even if the final output still requires human review. Yet even in well-represented languages the influence of dialects, accents, and other demographic factors can play significant roles in the fidelity of the transcription. For historians working in lower frequency languages, generative AI models may prove particularly problematic. These shortcomings can be addressed through the creation of custom models trained on specialised datasets reflective of their targeted domain. However, such approaches possess their own challenges. Assembling datasets of sufficient size and diversity is itself a labor intensive process, and the computational resources and technical knowledge required for such training is often significant.

Yet not all customised mitigations require substantial resources or technical expertise. The capacity of generative AI models for in-context learning can be leveraged through carefully designed prompts and representative examples. This approach proves particularly valuable when applied to another foundational challenge in digital history: correcting errors in optical character recognition scans.

//  #endregion 


#jdh-cell(32)
//  #region jupyter={"outputs_hidden": false} 

= Whose Past Becomes Legible? OCR Correction and the Limits of Computational Vision <whose-past-becomes-legible-ocr-correction-and-the-limits-of-computational-vision>

//  #endregion 


#jdh-cell(33)
//  #regioneditable=true jupyter={"outputs_hidden": false} slideshow={"slide_type": ""} 

Another use case for generative AI models is error correction of optical character recognition (OCR) scans. To make historical sources useful for digital analysis they must first be transformed into a computationally legible format, converting documents into searchable text. While OCR techniques are effective when applied to well-preserved documents using modern typefaces, such approaches falter when applied to the diverse texts often encountered by historians. OCR scans of handwritten manuscripts, documents with complex layouts and historical typefaces, and materials degraded by the passage of time often contain significant errors. As Ian Milligan has demonstrated, the prevalence of such errors creates an "illusionary order" where digitised historical collections appear comprehensively accessible while actually containing systematic gaps #cite(<Milligan2013>). LLMs are potential tools in closing these gaps. However, these models are encoded with temporal and linguistic hierarchies inherited from their training data, making historical sources unevenly legible to AI systems. LLM-based OCR correction thus risks creating its own illusionary order, where strengths in well-represented domains mask systematic weaknesses.

To understand these risks, it's useful to compare LLMs to existing OCR approaches widely used in digital history. Machine learning techniques, such as those pioneered by the research team at Transkribus, have enhanced the quality, speed, and cost-effectiveness of OCR for a broad range of historical texts #cite(<MuehlbergerEtAl2019>). However, even these approaches require assembling datasets of annotated examples to train specialised models. While such domain-specific training yields measurable improvements, the resources needed to build these models and their narrow applicability limit their scalability. LLMs, in contrast, have been trained on vast datasets of varying formats, languages, and styles. Researchers are exploring the suitability of these models as a generalised method for OCR correction. As in other contexts, LLM performance in these areas offers insights into the historically contingent nature of their training.

The technical frontier in this domain is particularly jagged. LLMs demonstrate promising results for error correction in areas that are well-reflected in their underlying training data, particularly multimodal models trained on both text and images. Moreover, "prompt engineering" - the use of tailored prompts to leverage LLMs' capacities for in-context learning - offers a flexible approach to adapting corrections to specific formats and styles. However, despite this potential LLMs demonstrate considerable variance in performance based on the quality of the underlying training data and model's size. LLM-based OCR correction can achieve significant improvements for high-quality images and well-represented languages, but for poor-quality images and underrepresented languages LLMs can actually degrade the underlying accuracy of OCR scans.

The following examples demonstrate this variance. The image below is taken from a newspaper published in a German prisoner-of-war camp in the United States during World War II and later microfilmed by the Library of Congress. POW editors used American typesetting equipment in producing this publication, and the text lacks umlauts, eszetts, or other diacritics used in German language sources of the era. Such omissions give these texts a unique textual "accent" that helps illustrate LLM capacities for OCR correction.

//  #endregion 

#show figure: set block(breakable: breakableDefault)
#figure(
  image("files/fig-lotse-6-30-1945-ac9129a72760e0b6c9eca4c89b197cd1.png", width: 100%),
  caption: [
*Source:* _"Nur ein Film?,"_ _Die Lotse_ (Camp McCain, Mississippi), 30 June 1945. In: Karl John Richard Arndt, editor. _German P.O.W. Camp Papers_. (Washington, D.C.: Library of Congress Photoduplication Service, 1965). Reel 9.
],
  kind: "figure",
  supplement: [Figure],
) <fig:lotse-6-30-1945>


#jdh-cell(35)
//  #region jupyter={"outputs_hidden": false} 

The following code block demonstrates an LLM's facility in correcting a raw OCR scan of this image. Here an initial scan produced by Google's Cloud Vision OCR Service is fed to a small LLM, LLaMA-3.2-3B-Instruct, a model developed by Meta. The model's prompt instructions are simple: "Correct this OCR output. Provide only the corrected text."  By again using the word error rate (WER), we can compare the relative accuracy of the model against human performance. Discrepancies between the human transcription and the LLM outputs are highlighted.

//  #endregion 

#narrative-code-block[
```python
# Set your HF API token here 
os.environ["HF_TOKEN"] = ""

# Initialize Hugging Face Inference Client via Inference Endpoint
client = InferenceClient(
    provider="auto",
    api_key=os.environ["HF_TOKEN"]
)
```


]#narrative-code-block[
```python
# Functions for Comparing and Displaying OCR Corrections

import requests
import difflib
from jiwer import wer
from IPython.display import display, HTML

# Fetch text content from a URL
def fetch_text_from_url(url):
    response = requests.get(url)
    response.raise_for_status()
    return response.text.strip()

# Annotate diffs between two texts
def annotate_differences(diff, target):
    result = []
    for word in diff:
        if word.startswith('+') and target == 'ocr':
            result.append(f'<span style="color:green;background-color:#e6ffe6;">{word[2:]}</span>')
        elif word.startswith('-') and target == 'human':
            result.append(f'<span style="color:red;background-color:#ffe6e6;">{word[2:]}</span>')
        elif word.startswith(' '):
            result.append(word[2:])
    return ' '.join(result)

# Display WER and annotated HTML
def display_side_by_side(ocr_output, corrected_output, title_ocr, title_corrected):
    diff = list(difflib.Differ().compare(ocr_output.split(), corrected_output.split()))
    ocr_annotated = annotate_differences(diff, 'ocr')
    corrected_annotated = annotate_differences(diff, 'human')
    html = f'''
    <div style="display: flex;">
        <div style="width: 50%; padding-right: 20px; border-right: 1px solid black;">
            <h4>{title_ocr}</h4><div>{ocr_annotated}</div>
        </div>
        <div style="width: 50%; padding-left: 20px;">
            <h4>{title_corrected}</h4><div>{corrected_annotated}</div>
        </div>
    </div>'''
    display(HTML(html))

def run_comparison(ocr_output, corrected_output, title_ocr, title_corrected):
    display_side_by_side(ocr_output, corrected_output, title_ocr, title_corrected)
    error_rate = wer(corrected_output, ocr_output)
    label = title_corrected.split('(')[0].strip()
    display(HTML(f'<h4>Word Error Rate (WER) for {label}: {error_rate:.2%}</h4>'))

```


]#narrative-code-block[
```python
# OCR Correction with LLaMA-3.2-3B-Instruct, simple prompt

from huggingface_hub import InferenceClient

# Initialize Hugging Face client (assumes HF_TOKEN in env)
client = InferenceClient()

# Load files
ocr_output = fetch_text_from_url("https://raw.githubusercontent.com/jdh-observer/JZx9gw7iwGxb/refs/heads/main/media/die_lotse_1_ocr_output.txt")
human_output = fetch_text_from_url(https://raw.githubusercontent.com/jdh-observer/JZx9gw7iwGxb/refs/heads/main/media/die_lotse_1_human_correction.txt")
prompt_instructions = "Correct this OCR output. Provide only the corrected text."

# Query LLaMA
def query_llama(prompt, text):
    response = client.chat.completions.create(
        model="meta-llama/Llama-3.2-3B-Instruct",
        messages=[{"role": "user", "content": f"{prompt_instructions}\n\n{text}"}]
    )
    return response.choices[0].message.content

llama_output = query_llama(ocr_prompt, ocr_output)

# Display comparison
run_comparison(
    ocr_output, human_output,
    "Human Corrected Transcript (Corrections in green)",
    "OCR Transcript (Errors in red)"
)

run_comparison(
    llama_output, human_output,
    "Human Corrected Transcript (Corrections in green)",
    "LLaMA Corrected Transcript (Errors in red)"
)

```


]
#jdh-cell(39)
//  #regioneditable=true jupyter={"outputs_hidden": false} slideshow={"slide_type": ""} 

Here we can observe the limitations of a smaller model and a simple prompting approach when applied to a novel form of historical source material. Instead of correcting the scan, the model actually makes the output less accurate. Moreover, the model adds German diacritics and special characters. While such characters would be expected in a probabilistic correction, they do not actually reflect the original text, resulting in a distortion of the underlying source. This failure illustrates a fundamental challenge: LLMs trained on modern digital text tend to struggle with historical documents that diverge from contemporary norms. This pattern of anachronistic standardisation extends far beyond this example. A recent study of OCR corrections of German medical periodicals from 1951-1990 reveals that LLMs systematically impose newer orthographic standards from the post-1996 language reforms onto earlier texts #cite(<DanilovaAangenendt2025>). LLM training data dominated by contemporary web content thus creates temporal hierarchies within languages. Older standards, historical typography, and period-specific language render certain historical sources more opaque to AI models.

However, these defects can be partially mitigated by providing the model with more detailed guidance. In the next example, the simple instruction to  "correct this OCR output" is replaced with a #link("https://raw.githubusercontent.com/jdh-observer/JZx9gw7iwGxb/refs/heads/main/media/prompts/ocr_prompt.txt", "prompt") containing three key elements: clear instructions about the specific OCR correction task, relevant context about the source material, and several representative examples demonstrating how the model should address similar corrections. These examples demonstrate the desired correction style while explicitly instructing the model to preserve the text's original character - including the absence of German diacritics like "ü" and "$beta$" that would normally appear in German text but were omitted due to the wartime printing constraints. This approach, called few-shot prompting, leverages LLMs' capacity for in-context learning and adapting behaviour based on demonstration. By showing the model several examples of appropriate corrections, historians can guide AI performance toward domain-specific requirements without requiring technical interventions.

//  #endregion 

#narrative-code-block[
```python
# OCR Correction with LLaMA-3.2-3B-Instruct, few-shot prompting

from huggingface_hub import InferenceClient

# Initialize Hugging Face client (assumes HF_TOKEN in env)
client = InferenceClient()

# Load files
ocr_output = fetch_text_from_url("https://raw.githubusercontent.com/jdh-observer/JZx9gw7iwGxb/refs/heads/main/media/die_lotse_1_ocr_output.txt")
human_output = fetch_text_from_url("hhttps://raw.githubusercontent.com/jdh-observer/JZx9gw7iwGxb/refs/heads/main/media/die_lotse_1_human_correction.txt")
ocr_prompt = fetch_text_from_url("https://raw.githubusercontent.com/jdh-observer/JZx9gw7iwGxb/refs/heads/main/media/prompts/ocr_prompt.txt")

# Query LLaMA
def query_llama(prompt, text):
    response = client.chat.completions.create(
        model="meta-llama/Llama-3.2-3B-Instruct",
        messages=[{"role": "user", "content": f"{prompt}\n\n{text}"}]
    )
    return response.choices[0].message.content

llama_output = query_llama(ocr_prompt, ocr_output)

# Display comparison
run_comparison(
    ocr_output, human_output,
    "Human Corrected Transcript (Corrections in green)",
    "OCR Transcript (Errors in red)"
)

run_comparison(
    llama_output, human_output,
    "Human Corrected Transcript (Corrections in green)",
    "LLaMA Corrected Transcript (Errors in red)"
)

```


]
#jdh-cell(41)
//  #region jupyter={"outputs_hidden": false} 

In using few-shot prompting the model now actually demonstrates improvement in the accuracy of the OCR scan, although significant errors remain uncorrected and diacritics are still added in the output. While the prompt proved useful in steering the model towards greater accuracy, the effectiveness of this approach scales with the size of the model. Indeed, substantial improvements are produced when applying this prompt to a LLM an order of magnitude in size, OpenAI's GPT-4o. Trained on a vaster corpus of multilingual text and possessing more robust capacities for in-context learning, it demonstrates both greater accuracy in correcting the OCR scan and greater fidelity in adhering to the prompt instructions.

//  #endregion 

#narrative-code-block[
```python
# OCR correction with GPT-4o, few shot prompting

from openai import OpenAI

# Initialize client (assumes OPENAI_API_KEY already set in env)
client = OpenAI()

# Load files
ocr_output = fetch_text_from_url("https://raw.githubusercontent.com/jdh-observer/JZx9gw7iwGxb/refs/heads/main/media/die_lotse_1_ocr_output.txt")
human_output = fetch_text_from_url("https://raw.githubusercontent.com/jdh-observer/JZx9gw7iwGxb/refs/heads/main/media/die_lotse_1_human_correction.txt")
ocr_prompt = fetch_text_from_url("https://raw.githubusercontent.com/jdh-observer/JZx9gw7iwGxb/refs/heads/main/media/prompts/ocr_prompt.txt")

# Query GPT-4o
def query_gpt4(prompt, text):
    response = client.chat.completions.create(
        model="gpt-4o",
        messages=[{"role": "user", "content": f"{prompt}\n\n{text}"}]
    )
    return response.choices[0].message.content

gpt4_output = query_gpt4(ocr_prompt, ocr_output)

# Display comparison
run_comparison(
    ocr_output, human_output,
    "Human Corrected Transcript (Corrections in green)",
    "OCR Transcript (Errors in red)"
)

run_comparison(
    gpt4_output, human_output,
    "Human Corrected Transcript (Corrections in green)",
    "GPT-4 Corrected Transcript (Errors in red)"
)
```


]
#jdh-cell(43)
//  #region jupyter={"outputs_hidden": false} 

Here GPT-4o effectively corrects the OCR scan and abides by the prompt instructions, dropping the WER rate to a rate comparable to human transcriptions. GPT-4o also tends to omit German diacritics, abiding by the specific instructions in guiding the correction. This model's strong performance on a high-quality image in a high-frequency language is another example of LLMs's strengths for domains well-represented in its underlying training data. However, such optimal conditions are not always representative of the actual OCR scans digital historians need correcting.

//  #endregion 


#jdh-cell(44)

#hermeneutics-block[
The use of few-shot prompting in the previous example demonstrates the importance of crafting effective instructions and contextual information to guide LLM outputs toward desired outcomes, a practice known as "prompt engineering." Few-shot prompting represents just one approach among a rapidly growing number of prompt engineering techniques, each designed to leverage different aspects of LLMs' capacity for in-context learning #cite(<VatsalDubey2024>). While effective prompt engineering does not require extensive technical expertise, it demands clear communication skills and, crucially for historical applications, deep domain knowledge about the sources and contexts being analysed. Such knowledge can help identify the hierarchies embedded in AI training data, allowing historians to craft prompts that mitigate predictable distortions while leveraging the models' strengths. As LLMs become increasingly integrated into digital workflows, prompt engineering may join skills like data visualisation and network analysis as critical components of the historian's toolkit.

For those seeking to develop these capabilities, a useful starting point is #link("http://DAIR.AI")[DAIR.AI]'s Prompt Engineering Guide, which provides accessible examples of various prompting approaches and techniques #cite(<Saravia2022>).


]


#jdh-cell(45)
//  #regionjupyter={"outputs_hidden": false} 

Indeed, recent research reveals that LLMs become less effective when applied across diverse document types and languages. A study testing seven LLM models on historical Finnish texts found that prompt-based OCR correction proved "presently infeasible for this language," with even advanced models like GPT-4 achieving only modest improvements. The same models performed significantly better on English datasets, confirming the linguistic hierarchies observed in other applications #cite(<KanervaEtAl2025>). Such patterns hold at larger scales. Swiss researchers tested fourteen different LLMs across diverse historical materials ranging from Byzantine papyri to twentieth-century newspapers. Their conclusion was stark: "Not only do \[LLMs\] not improve the original transcriptions, they usually degrade them." The degradation followed predictable patterns: worst performance on low-frequency texts like medieval Greek, and only modest improvements on contemporary materials in well-represented languages. Even GPT-4, the strongest performer, offered limited gains and frequently introduced hallucinations. As the researchers concluded, "LLM-based post-correction of historical transcripts \[is\] a rather distant prospect" #cite(<BorosEtAl2024>).

The challenges become even more apparent at industrial scales. Pleias, a French AI research group, created a massive dataset of LLM-corrected OCR scans: one billion words from French, English, German, and Italian cultural heritage repositories. Utilising specialised models demonstrating real strengths in this domain, several systematic problems nonetheless surfaced in this process. Most notably, the models sometimes suffered from language-switching errors, where OCR mistakes trigger incorrect language detection and the models produce corrections in the wrong language entirely - such as turning English newspaper text into French, for example. Though specialised models demonstrated such errors less frequently than in general-purpose LLMs, such tendencies highlight the fundamental challenges of using AI for historical text correction #cite(<Langlaisnd>).

Multimodal LLMs - models trained on both text and images - offer a potential mitigation to these limitations. Rather than relying solely on textual patterns, these models can incorporate visual information from the original document to further guide their corrections. Just as LLMs develop emergent abilities when trained across a wide array of texts, so too do multimodal LLMs develop similar capacities for "reading" images when trained on visual datasets paired with annotated text. The following example demonstrates how models trained in this manner can be prompted not just with textual instructions and the raw OCR scan, but with the underlying image itself. The image below also comes from the same German POW newspaper used earlier, but this example is chosen because it contains significant "noise" and distortion, rendering it more difficult for both OCR and generative AI models to parse.

//  #endregion 

#show figure: set block(breakable: breakableDefault)
#figure(
  image("files/fig-lotse-3-15-1945-6e23f1f6ed1539b76750ed2d09529c87.png", width: 100%),
  caption: [
*Source:* _"Zum Geleit,"_ _Die Lotse_ (Camp McCain, Mississippi), 15 March 1945. In: Karl John Richard Arndt, editor. _German P.O.W. Camp Papers_. (Washington, D.C.: Library of Congress Photoduplication Service, 1965). Reel 9.
],
  kind: "figure",
  supplement: [Figure],
) <fig:lotse-3-15-1945>


#jdh-cell(47)
//  #region jupyter={"outputs_hidden": false} 

The next example demonstrates this multimodal approach in action. We'll compare four approaches to the same distorted text: a human transcription (our baseline), the original OCR scan, GPT-4o correction using text-based prompting, and GPT-4o correction with both prompting and visual input. This approach reveals how providing the model with the original image can result in a more accurate correction.

//  #endregion 

#narrative-code-block[
```python
# OCR correction with GPT-4o, few shot prompting and use of original image 

from openai import OpenAI
import base64
import requests

# Initialize OpenAI client (API key assumed to be loaded from env)
client = OpenAI()

# Helper: Encode image as base64
def encode_image_to_base64(image_url):
    response = requests.get(image_url)
    response.raise_for_status()
    return base64.b64encode(response.content).decode("utf-8")

# Text-only GPT-4o query (uses only ocr_prompt.txt)
def query_gpt4_text_only(prompt, ocr_output):
    full_prompt = f"{prompt}\n\nOCR Output:\n{ocr_output}\n\nPlease correct the OCR errors."
    response = client.chat.completions.create(
        model="gpt-4o",
        messages=[{"role": "user", "content": full_prompt}],
        max_tokens=1500,
        temperature=0.0
    )
    return response.choices[0].message.content

# Multimodal GPT-4o query (uses few-shot + gpt_vision_prompt.txt)
def query_gpt4_with_image(prompt, ocr_output, base64_image):
    full_prompt = f"{prompt}\n\nOCR Output:\n{ocr_output}\n\nPlease correct the OCR errors."
    response = client.chat.completions.create(
        model="gpt-4o",
        messages=[
            {
                "role": "user",
                "content": [
                    {"type": "image_url", "image_url": {"url": f"data:image/png;base64,{base64_image}"}},
                    {"type": "text", "text": full_prompt}
                ]
            }
        ],
        max_tokens=1500,
        temperature=0.0
    )
    return response.choices[0].message.content

# --- File URLs ---
file_urls = {
    "image": "https://raw.githubusercontent.com/jdh-observer/JZx9gw7iwGxb/refs/heads/main/media/die_lotse_3-15-45_1.png",
    "ocr": "https://raw.githubusercontent.com/jdh-observer/JZx9gw7iwGxb/refs/heads/main/media/die_lotse_2_ocr_output.txt",
    "corrected": "https://raw.githubusercontent.com/jdh-observer/JZx9gw7iwGxb/refs/heads/main/media/die_lotse_2_human_correction.txt",
    "ocr_prompt": "https://raw.githubusercontent.com/jdh-observer/JZx9gw7iwGxb/refs/heads/main/media/prompts/ocr_prompt.txt",
    "gpt_vision_prompt": "https://raw.githubusercontent.com/jdh-observer/JZx9gw7iwGxb/refs/heads/main/media/prompts/gpt_vision_prompt.txt",
    "few_shot": "https://raw.githubusercontent.com/jdh-observer/JZx9gw7iwGxb/refs/heads/main/media/prompts/vision_few_shot.txt"
}

# --- Load content ---
ocr_output = fetch_text_from_url(file_urls["ocr"])
human_corrected_output = fetch_text_from_url(file_urls["corrected"])
base64_image = encode_image_to_base64(file_urls["image"])

# Prompts
text_only_prompt = fetch_text_from_url(file_urls["ocr_prompt"])
vision_prompt = fetch_text_from_url(file_urls["gpt_vision_prompt"])
few_shot_examples = fetch_text_from_url(file_urls["few_shot"])
multimodal_combined_prompt = f"{vision_prompt}\n\n{few_shot_examples}"

# --- GPT-4o Outputs ---
gpt4o_text_output = query_gpt4_text_only(text_only_prompt, ocr_output)
gpt4o_image_output = query_gpt4_with_image(multimodal_combined_prompt, ocr_output, base64_image)

# --- Comparisons ---
run_comparison(
    ocr_output,
    human_corrected_output,
    "Human Corrected Transcript (Corrections in green)",
    "OCR Transcript (Errors in red)"
)

run_comparison(
    gpt4o_text_output,
    human_corrected_output,
    "Human Corrected Transcript (Corrections in green)",
    "GPT-4o (Few Shot Prompting) Output (Errors in red)"
)

run_comparison(
    gpt4o_image_output,
    human_corrected_output,
    "Human Corrected Transcript (Corrections in green)",
    "GPT-4o (With Image + Few-Shot Prompt) Output (Errors in red)"
)

```


]
#jdh-cell(49)
//  #regioneditable=true jupyter={"outputs_hidden": false} slideshow={"slide_type": ""} 

The results show improvement with each additional form of context provided to the model. Detailed instructions, examples, and a visual "ground truth" all help the model in better correcting the scan. However, how much improvement occurs depends on whether the source material resembles what the model learned during training.

Recent studies confirm multimodal AI's potential while revealing familiar limitations. Two research teams tested whether multimodal LLMs could outperform specialised handwriting text detection (HTD) software on historical manuscripts. The first study compared Google's Gemini against traditional handwriting detection models on historical manuscript collections, including Jeremy Bentham's English-language papers. While the HTD specialised models needed extensive training on specific examples to achieve highest accuracy, Gemini performed competitively on  English-language materials without any customisation #cite(<Li2024>). A second study tested multimodal LLMs against HTD models created by Transkribus, using a custom dataset of English manuscripts from the 18th-19th centuries written in 33 different hands and of varying quality. The multimodal models consistently outperformed the specialised software, with Claude-Sonnet-3.5 achieving 20% better accuracy. Most importantly, these models proved effective at correcting errors from other transcription tools, reaching near-human levels of accuracy #cite(<HumphriesEtAl2024>).

However, the same linguistic hierarchies emerge even in these models. Gemini's competitive performance was limited to English documents\; when tested on German and French historical texts, it performed "dramatically worse," confirming that even visual training data reflects the same biases found in text-only models #cite(<Li2024>). Rather than eliminating bias, multimodal models simply extend new forms of distortion into visual domains. Just as text-only LLMs tend to favour languages and time periods best represented in their training, multimodal models carry these same preferences into image processing.

These biases come from training on massive collections of internet images paired with text descriptions. The LAION-5B dataset, one of the few publicly available multimodal training collections, illustrates this problem clearly. Despite containing five billion image-text pairs in 100 languages, the dataset heavily favours English content. German represents only 6.6% of examples, while French accounts for 7.4% - disparities that likely explain why such models perform worse on non-English historical documents. As the dataset developers acknowledge, such internet-scraped collections risk "amplifying the social bias" of their sources. These datasets thus reproduce the same digital hierarchies that shaped text-only models, now mapped across visual terrains #cite(<SchuhmannEtAl2022>).

What are the implications of these findings for digital historians considering LLMs for OCR correction? The current evidence indicates this domain is another contour in the jagged frontier of generative AI. LLMs have promise as a generalised OCR tool for aiding digitization of historical materials in high-frequency languages, using standard orthography, and created in recent decades enjoy the most effective correction by LLMs. However, these same models can degrade the accuracy of texts in underrepresented languages or linguistic norms.

These findings suggest the need for strategic rather than wholesale adoption of LLM-based OCR correction. In domains where models excel, generative AI can be applied as a useful tool to circumvent research bottlenecks. Approaches such as few-shot prompting, model fine-tuning, and multimodal AI can help address limitations in those domains where models fall short. Yet such mitigations still present important limits. The efficiencies gained must be weighed against the risks of encoding systematic distortions into digitised historical sources. Understanding these trade-offs requires a new form of source criticism adapted to computational tools. Indeed, in employing generative AI historians must consider whose version of the past becomes computationally legible and whose remains obscured.

//  #endregion 


#jdh-cell(50)
//  #region editable=true jupyter={"outputs_hidden": false} slideshow={"slide_type": ""} 

= Mapping the Latent Past: How Historians Can Chart Generative AI's Uneven Potential <mapping-the-latent-past-how-historians-can-chart-generative-ais-uneven-potential>

//  #endregion 


#jdh-cell(51)
//  #regioneditable=true jupyter={"outputs_hidden": false} slideshow={"slide_type": ""} 

These case studies reveal how training data fundamentally shapes generative AI's utility as a historical tool. By understanding this relationship, historians can better navigate an uneven landscape: well-mapped territories where these technologies excel, and the _terra incognita_ where they falter. The latent space of generative AI emerges from this particular cultural topography, one encoded by the linguistic, geographic, and temporal hierarchies of our digital past. In considering generative AI as a tool for data preparation and cleanup, scholars need legible maps illustrating this jagged topography. The same caution applies when considering generative AI as an interpretative method.

The boundary between tool and method becomes visible in structured data extraction, where LLMs move from transcribing historical records to categorising them. As Lauren Tilton reminds us, "\[a\]rtificial intelligence now tags, classifies, and filters the very sources historians encounter" #cite(<Tilton2023>). A recent study at the Leibniz Institute of European History examines this practice in action. LLMs were used to identify relevant articles about the 1908 Messina earthquake from a a multilingual newspaper corpus, and offer a justification for their "decisions." In the German-language subset, most models retrieved relevant articles with better-than-80 percent accuracy, although results varied based on prompt approach and model size. When asked to defend their rationales, however, the models consistently relied on place names and dates in making their "judgements", and seldom based on the articles' historical arguments. LLMs, in other words, could identify where and when with some confidence, but stumbled over why - a sharp contour between categorization and historical interpretation #cite(<Oberbichler2025>).

If the Messina experiment mapped the limits of factual retrieval, a second study shows how those gulfs widen when LLMs attempt to reason about history itself. A team of historians recently pushed the ChatGPT model family into this interpretive terrain, posing 84 questions on the history of Fascist Italy to GPT-3.5, GPT-4, and GPT-4o. More than half of the answers contained factual errors, chronological confusion, or ambiguous interpretations. While GPT-4o outscored its predecessors, a deeper look exposed striking patterns: every model fixated on late-regime flashpoints (1938, 1940, 1943) while largely ignoring the movement's formative years. The bias extended to citations: English-language scholarship was privileged over recent Italian literature even when the prompts were in Italian. Such clustering, the authors warn, does more than skew emphasis\; it recycles dated narratives that "downplay aspects of the regime's violent and totalitarian nature" #cite(<DeNinnoandLacriola2025>). Such concerning tendencies reveal how LLMs can perpetuate historiographical frames that scholars have spent decades correcting.

One approach to respond to the limitations of LLMs is "agentic" AI systems that empower models to seek new data beyond their frozen training sets. By connecting an LLM to search engines, domain databases, code interpreters, or retrieval-augmented-generation (RAG) pipelines, designers hope to overcome hallucination and fill gaps in a model's training. Harvard's Library Innovation Lab, for instance, has released WARC-GPT, a RAG system that empowers LLMs to query web-archive collections to aid research requests #cite(<CargneluttiEtAl2024>). STORM, from Stanford's Open Virtual Assistant Lab, goes further: this system uses a panel of specialist LLM "experts" to scour the web and assemble Wikipedia-style articles on demand #cite(<ShaoEtAl2024>). Yet, as Benjamin Schmidt cautions, these systems "not only give us new haystacks to search in\; they also change the types of needles people will find" #cite(<Schmidt2023>). If the relationship holds between training data and performance, then agentic AI merely shifts the modalities of bias, rather than abolishing it. Early RAG studies appear to bear this out #cite(<HuEtAl2024>). The persistence of bias across these sophisticated systems confirms that the hierarchies mapped in our case studies are not technical bugs to be patched but fundamental features of how AI systems inherit and amplify the inequalities of their training data.

The project of mapping the latent past - understanding how AI systems encode and reshape historical memory - extends beyond identifying current limitations. A growing body of research has established the uneven potential of generative AI as a historical tool. However, this technology's rapid development and potent social impact means this terrain can shift in unexpected ways. Historians should create disciplinary atlases that guide future exploration over this protean space. Further benchmarks are needed to probe historical fluency where today's models are silent: in less-represented languages, non-Western chronologies, and marginalised perspectives. Identifying these silences can inform the development of specialised corpora that can be used to make muted voices audible both to the models and to the scholars who use them. Indeed, as LLMs become increasingly embedded in our digital lives, historians should continue to use their expertise to inform the larger debates about the ethical, political, and environmental costs of generative AI.  By approaching LLMs critically, ethically, and collaboratively, digital historians are contributing to Roy Rosenzweig's vision of examining the "unheard-of historical abundance" of the digital age with tools that deepen, rather than distort, our understanding of the past.

//  #endregion 


#jdh-cell(52)
//  #region editable=true jupyter={"outputs_hidden": false} slideshow={"slide_type": ""} 

= Acknowledgements <acknowledgements>

//  #endregion 


#jdh-cell(53)
//  #region editable=true jupyter={"outputs_hidden": false} slideshow={"slide_type": ""} 

I am grateful to Abraham Gibson for extending an invitation to present the preliminary research findings of this article with the Digital History Working Group in May 2022, organised by the Consortium For History of Science, Technology, and Medicine. I would also like to express my appreciation to my colleagues William Mattingly, Patrick Wadden, and Ian Crowe for their insightful commentary on the article, and to the editorial staff and reviewers for the Journal of Digital History. This article was facilitated by a sabbatical semester generously granted by the Office of Academic Affairs at Belmont Abbey College.

//  #endregion

#jdh-bibliography(read("main.bib"), title: text(10pt, "References"), style: "apa")
