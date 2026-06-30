# Stewardship Change Review Agent - Pass 3 Vision

## Agent purpose

The agent helps a human reviewer answer one bounded question:

Does public imagery support visible land/water transition after dam removal, and which zones deserve human stewardship review?

## Agent workflow

1. Source Intake
   - official restoration context
   - public imagery time series
   - hydrography
   - terrain / slope / LiDAR / USGS 3DEP where available
   - optional vegetation index

2. Change Review
   - compare visible before/after patterns
   - create 3 to 5 review pins
   - label possible observations

3. Confidence Gate
   - supported
   - partially supported
   - needs more evidence
   - needs better imagery
   - needs expert source

4. Human Action
   - compare clear dates
   - inspect marked zones
   - check official monitoring
   - update review packet

## What the agent does not do

It does not certify ecological recovery, water quality, fish recovery, legal access, or restoration success.
