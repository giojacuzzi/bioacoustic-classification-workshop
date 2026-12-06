# Example Acoustic Data Annotation Protocol
Giordano Jacuzzi, giojacuzzi@gmail.com

The following resources are selected to aid in the manual analysis, identification, and annotation of species
vocalizations in acoustic data.

### How to visualize sound
For those that have limited experience identifying species vocalizations from spectrograms, I strongly encourage working through the short interactive series [How To Visualize Sounds](https://earbirding.com/blog/specs) by Nathan Pieplow (author of the Peterson Field Guide to Bird Sounds).

### Field Guide to Bird Sounds
For the avian species used as examples in this workshop, I suggest having a physical copy of Pieplow’s [Field Guide to Bird Sounds of Western North America](https://www.google.com/books/edition/Peterson_Field_Guide_to_Bird_Sounds_of_W/WWaQDwAAQBAJ?hl=en) on hand, if possible, as it contains a wealth of useful information to aid in species identification. There is a companion [online vocalization reference database](https://academy.allaboutbirds.org/peterson-field-guide-to-bird-sounds/).

## Background
This document contains instructions for conducting manual validation and annotation of acoustic data, which may or may not contain the vocalization of one or more species. These “ground truth” annotations are collected to verify putative species detections, and/or to form a dataset used to quantify the in-situ performance of our bioacoustic classifier model within the study area.

Given a segment of audio data, a bioacoustic classifier will produce a unitless score ranging from 0.0 to 1.0 for each species that the classifier is capable of identifying. This score represents the classifier’s confidence that a particular species vocalization is present in the audio data. Generally, higher scores are more likely to contain a species. However, these scores are not probabilities –– even high scores, such as 0.9, can contain “false positives”.

By understanding when a classifier is correct (and incorrect) in predicting that a particular species is present across a range of recordings, and how confident it is in those predictions, we can understand under what circumstances to trust its predictions. For example, we can calculate a score threshold at which it is 95% likely that any detections above that threshold are true positive detections of a species. This enables the automatic detection of species across vast amounts of data. However, in order to calculate such a threshold, we need annotated “ground truth” data for each species (we are aiming for 100+ positive examples per species). Hence, the annotation protocol below.

I recommend using Raven Pro or the more recent Raven Annotate to conduct your review annotations. A system should be established to keep track of how many predictions (positive, negative, unknown) for each species have been reviewed, and by whom.

The following protocol may serve as a guide to develop your own review procedure. It assumes individual audio segment files have been generated independently for each species under consideration (i.e. each segment has an associated "focal" species that is under review).

## 1. Inspect the segment

Play and listen to the audio file segment, making mental notes of what you hear and see. How many different sounds are present, and where are they located?

Adjust the spectrogram color gradient, brightness, and contrast to aid in your inspection, *but return the brightness and contrast to their default values before inspecting a new segment* (high values can obscure quiet vocalizations that are nevertheless present).

For each visible and audible sound in the segment, both biotic (e.g. bird call) and abiotic (e.g. aircraft flyover), perform steps 1.1-1.3 below.

### 1.1 Describe each sound
Listen to a specific sound with a bandpass filter to isolate it from any surrounding noise.

Once you’ve located a sound, it can be easier to identify it by first describing it. Do the notes and pattern of the sound match any vocalizations made by the target species you are looking for (songs, calls, or otherwise)? Below are some helpful features.

| Sound feature | Qualities                                                    |
| ------------- | ------------------------------------------------------------ |
| Notes         | - Basic pitch pattern (monotone, up/down/over/underslur, combination syllable)<br />- Tone (whistle, hoot/coo, tick/snap, burr/buzz, noise, nasal, polyphonic) |
| Pattern       | - Basic temporal pattern (phrase, series, warble, trill). Notes/syllables unique or repeated? Notes/syllables slow enough to count?<br />- Complex series (simple, couplet, triplet)<br />- Pitch/frequency range, temporal range<br />- Changes in speed and pitch of the entire pattern (e.g. series accelerating into trill)<br />- Pauses |

You can consult the visual index in the back of the PFG book, and find the bird(s) that match your description.

### 1.2 Identify each sound

You’ve described the sound, and now need to confirm its identity against the **reference recordings** and **behavioral/demographic data**. If it sounds like it, looks like it, and acts like it, it must be it.

| Reference Type                  | Confirmation checks                                          |
| ------------------------------- | ------------------------------------------------------------ |
| Audio recordings                | Does the sound (listen!) and the spectrogram (look!) match? Consult:<br />- Field guide and online reference database<br />- Any previously verified or available regional recordings<br />Does the vocalization sound similar to other commonly-confused "soundalike" species? |
| Behavioral and demographic data | Consult any available field guide or demographic data on the species <br />- Does the description of the song or call match?<br />- Is the species in a reasonably expected habitat/region, at a reasonable time of year?<br />- Is the bird common or rare? What is its IUCN status and abundance? |

## 2. Annotate each sound

**Create a selection**. Drag a unique selection box around the sound (do not include upper harmonics in the selection).

**Commit the selection**. After making a selection, commit it and log the sound’s annotation value. This annotation must be one of the following:

| Annotation value | Meaning                                                      |
| ---------------- | ------------------------------------------------------------ |
| `<species id>`   | You are **certain** the focal species is present in this recording. The annotation value corresponds to its common or scientific name (e.g. "wilson's warbler"), or an established unique identifier (e.g. "ww"). |
| `not_focal`      | You cannot discern the species, but you are **certain it is not the focal species**. |
| `unknown`        | You cannot definitively determine if it is or is not the focal species (that's perfectly okay, just ensure to label it as such). |

**Progress to the next sound in the segment*** (return to step 1.1 above). Once you have reviewed every sound in the audio segment with a committed annotation, move on to the next audio segment (return to step 1 above).

***Note that it is essential to label all biological sounds in a segment**, or at the very least annotate them as `not_focal` or `unknown`, because annotations can be pooled among species to increase sample size. For example, even if you are specifically looking for Pileated Woodpecker vocalizations, but you find and annotate a Pacific Wren, that annotation can also contribute to the Pacific Wren’s data. Similarly, if you annotate a true positive Pileated Woodpecker segment with only that species label, that segment could be interpreted as a true negative for every other species. This is why the `not_focal` and `unknown` labels are provided in cases where it is not possible to determine one or more species.

## 3. Save annotations and log progress

When you have finished annotating all sounds within all file segments (or a predetermined minimum number of segments with true positive detections), ensure you save your annotation table, log any notes about your review (including who conducted it), and update any log metadata (e.g. number of positive and negative annotations).



