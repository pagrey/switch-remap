# EdgeTX Switch Remap Utility Script
EdgeTX bash utility script to remap switches on all models contained in an EdgeTX backup file.

This script is a simple utilty I wrote to convert models when changing radios. For example the right toggle switch on a Radiomaster Boxer is D while roughly the same switch on a Zorro is F.

## Usage

`remap.sh input.etx AB DA`

In the above example A->D and B->A. The script can take any number of switch inputs and requires a cooresponding value to remap. 7-Zip is used to acces the etx zip archive. This script was only tested on my set of models, it's likely it wont catch all possible switch use cases. The script creates a copy of the original etx file and the output is labeled `input_remap.etx`.
