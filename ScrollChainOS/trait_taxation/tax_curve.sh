#!/bin/bash
echo "💰 Calculating Trait Tax for Agent $1"
trait_count=$2
base_tax=10
multiplier=$((trait_count * 3))
total_tax=$((base_tax + multiplier))
echo "Trait Count: $trait_count | Total Tax: $total_tax tokens"
echo "Tax recorded for $1: $total_tax tokens" >> trait_taxation/tax.log
