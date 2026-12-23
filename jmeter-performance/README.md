# BlazeDemo Performance Test (JMeter)

Load test of the flight booking flow on https://blazedemo.com (a site made for testing practice).

## Requirements
Java (LTS) and Apache JMeter.

## Run (Windows)
    run-tests.bat

Override settings from the command line:

    run-tests.bat -Jusers=5 -JrampUp=10 -Jloops=1

Run on any OS (delete old `results` and `report` folders first):

    jmeter -n -t test-plans/blazedemo_booking.jmx -l results/results.jtl -e -o report

Report: `report/index.html`

## Settings
| Property | Default | Meaning |
|---|---|---|
| users | 10 | Virtual users |
| rampUp | 20 | Seconds to start all users |
| loops | 3 | Bookings per user |
| host, protocol | blazedemo.com, https | Target |
| maxResponseMs | 5000 | Response time limit |

## Design
- Flow: home page, find flights, choose flight, purchase ticket.
- Test data comes from `data/booking_data.csv`.
- Flight, price and airline are extracted from the search results and reused.
- Assertions: status code, page text and response time.
- 1 to 2 seconds of think time between requests.
- No GUI listeners; results are written to file and turned into an HTML report.

## Results summary
| Metric | Value |
|---|---|
| Date of run | to be filled |
| Total requests | to be filled |
| Error % | to be filled |
| Average response time (ms) | to be filled |
| 90th percentile (ms) | to be filled |
| Throughput (requests/s) | to be filled |

Observations: to be filled.

## AI usage
See PROMPTS.md.
