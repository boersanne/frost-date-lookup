# frost-date-lookup

Bash script for looking up average last-spring / first-fall frost dates for a US location, using USDA hardiness zones as the lookup key.

```bash
$ frost-date-lookup 02139
zone           6b
last spring    April 5
first fall     Nov 1
growing days   210
notes          mid-Atlantic interior, Boston suburbs
```

## Install

```bash
curl -O https://raw.githubusercontent.com/boersanne/frost-date-lookup/main/frost-date-lookup
curl -O https://raw.githubusercontent.com/boersanne/frost-date-lookup/main/zones.tsv
chmod +x frost-date-lookup
```

Both files live in the same directory.

## Usage

```bash
frost-date-lookup <zipcode>
frost-date-lookup --city "Boston, MA"
frost-date-lookup --zone 6b
frost-date-lookup --list
```

Zip → zone mapping uses the first 3 digits of the zip and covers ~30 metro areas. For zips it doesn't recognize, look up your USDA zone at planthardiness.ars.usda.gov and pass `--zone`.

## Caveats

- **Averages**, not guarantees. Real last-frost in any given year drifts ±14 days from the mean.
- USDA zones describe winter cold extremes, not frost-free season exactly. Two cities in the same zone can have different growing-day counts. The dataset uses representative averages.
- US-only. For Canada, see Plant Hardiness of Canada (NRCan); for EU, see EU Hardiness Zones.

## Test

```bash
./test.sh
```

6 round-trip tests.

## License

[MIT](LICENSE).
