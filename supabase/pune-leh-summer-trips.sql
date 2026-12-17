-- Pune to Leh summer trips 51-52. Run after ladakh-summer-trips.sql.
-- Existing slugs are not changed, so rerunning does not overwrite admin edits.
-- Photo sources: https://unsplash.com/photos/6a3qRnmM5es
--                https://unsplash.com/photos/ehPnm8zCSWc

insert into public.trips (
  slug, title_en, description_en, destination, region, category, categories,
  duration_days, duration_nights, price, image_url, highlights,
  is_active, is_featured, difficulty, best_months, pickup_points,
  departure_note, price_note, itinerary, includes, excludes, things_to_carry
) values
(
  'pune-to-leh-overland-road-trip-nathan-stay',
  $$Pune to Leh via Manali Overland Road Trip with Nathan Stay (Standard - Car / Tempo Traveller)$$,
  $$A 12-day Pune to Leh itinerary with coordinated transit, an included Delhi/Chandigarh Volvo transfer, Nathan Stay near Naggar, the Manali-Leh Highway, Nubra and Pangong. Pune onward transit and the Leh return flight are extra.$$,
  $$Pune to Leh via Nathan (Naggar), Manali, Jispa, Nubra & Pangong Tso$$,
  'ladakh', 'roadtrip', array['roadtrip', 'adventure'],
  12, 11, 35999, 'https://images.unsplash.com/photo-1532335835779-00bb68029576?auto=format&fit=crop&w=1200&q=80',
  array[
    $$Pune-to-Pune trip coordination; onward train/flight and return flight are not included$$,
    $$Included overnight Delhi/Chandigarh Volvo transfer and Nathan Stay near Naggar$$,
    $$Atal Tunnel, Baralacha La, Gata Loops, More Plains and Tanglang La$$,
    $$Sham Valley, Nubra via Khardung La and Pangong Tso$$,
    $$Group of 6 to 15 with oxygen backup and local hosts$$
  ],
  true, false, 'moderate', 'June to September',
  $$Pune Railway Station / Pune Airport (group coordination); direct joining at Delhi / Chandigarh Volvo stand$$,
  $$Weekly Friday departures, late May to September, subject to highway and route access$$,
  $$₹35,999 triple sharing by Tempo Traveller and Volvo | ₹38,999 triple sharing by SUV. Pune onward train/flight and Leh-Pune flight are extra; estimated ₹12,000-₹18,000 combined when booked separately, subject to availability and fares.$$,
  $$Day 1: Pune to Delhi / Chandigarh
- Coordinated flight or train from Pune; overnight transit or stay according to the selected mode. This transit and any Day 1 stay are not included.

Day 2: Delhi / Chandigarh to Kullu Valley
- Meet the group and board the included overnight semi-sleeper AC Volvo towards Patlikuhal / Manali.

Day 3: Nathan Stay & Village Unwind
- Pickup from Patlikuhal / Naggar Bridge to Nathan village. Rest, village walk, bonfire, Himachali dinner and overnight stay.

Day 4: Nathan to Jispa via Atal Tunnel & Sissu (approx. 115 km / 4.5-5 hrs)
- Cross Atal Tunnel, visit Sissu, Tandi and Keylong; overnight in a Jispa camp/hotel.

Day 5: Jispa to Sarchu via Baralacha La (approx. 85 km / 4-5 hrs)
- Pass Deepak Tal and Suraj Tal, cross Baralacha La; dinner and overnight in Sarchu.

Day 6: Sarchu to Leh via More Plains & Tanglang La (approx. 250 km / 9-10 hrs)
- Travel over Gata Loops, Nakee La, Lachulung La and Tanglang La; dinner and overnight in Leh.

Day 7: Leh Rest & Sham Valley (approx. 120 km round trip)
- Visit Hall of Fame, Pathar Sahib, Magnetic Hill, Sangam, Shanti Stupa and Leh Market if health and conditions permit; overnight in Leh.

Day 8: Leh to Nubra via Khardung La (approx. 125 km / 5-6 hrs)
- Visit Diskit Monastery and Hunder Sand Dunes; dinner and overnight in Nubra.

Day 9: Nubra to Pangong via Shayok (approx. 160 km / 6-7 hrs)
- Follow the Shayok valley to Pangong; dinner and overnight in a lakeside camp/cottage.

Day 10: Pangong to Leh via Chang La (approx. 150 km / 5-6 hrs)
- Return to Leh via Chang La and Thiksey; farewell dinner and overnight in Leh.

Day 11: Leh Buffer / Leisure Day
- Explore Leh or use the day as a buffer against highway delays; overnight in Leh.

Day 12: Leh to Pune
- Breakfast and transfer to Leh Airport for the separately booked return flight.

High altitude, weather and road conditions can require route or schedule changes; travellers with altitude symptoms should notify the trip team promptly.$$,
  array[
    $$Semi-sleeper AC Volvo from Delhi/Chandigarh to Patlikuhal/Manali$$,
    $$Nathan-to-Leh overland travel and Ladakh sightseeing by non-AC Tempo Traveller (9-15 pax) or SUV (6-8 pax)$$,
    $$9 nights triple-sharing accommodation: 1 Nathan, 1 Jispa, 1 Sarchu, 4 Leh, 1 Nubra and 1 Pangong; Day 2 is overnight Volvo transit$$,
    $$Breakfast and dinner from Day 3 dinner to Day 12 breakfast$$,
    $$Required Ladakh permits and wildlife/environment fees, oxygen backup, first-aid kit and trip leadership$$
  ],
  array[
    $$Pune to Delhi/Chandigarh train or flight and Leh to Pune return flight; book separately or at actuals on request$$,
    $$Any Day 1 transit accommodation; lunches, cafe orders, camel rides, monastery fees and tips$$,
    $$Extra stay or transport due to flight cancellations, landslides or weather delays$$,
    $$Anything not mentioned in the inclusions$$
  ],
  array[
    $$Warm down/fleece jacket, thermals, windproof layer, beanie, gloves and woollen socks$$,
    $$Good-grip shoes, UV-400 sunglasses, SPF 50+ sunscreen, lip balm and cold cream$$,
    $$Personal medicines after doctor consultation, 2L reusable water bottle, power bank and original government photo ID$$
  ]
),
(
  'pune-to-leh-ultimate-bike-expedition-nathan-stay',
  $$Pune to Leh via Manali Ultimate Bike Expedition with Nathan Stay (Premium - RE Himalayan)$$,
  $$A 13-day Pune to Ladakh itinerary with Nathan Stay, a Royal Enfield ride across the Manali-Leh Highway, Nubra, Pangong, Hanle and Umling La. Pune onward transit and the Leh return flight are extra.$$,
  $$Pune to Leh via Nathan, Manali, Nubra, Pangong, Hanle & Umling La$$,
  'ladakh', 'adventure', array['adventure', 'roadtrip'],
  13, 12, 46999, 'https://images.unsplash.com/photo-1732000981614-20fab03d4a10?auto=format&fit=crop&w=1200&q=80',
  array[
    $$Pune-to-Pune coordination and included Delhi/Chandigarh Volvo to the Kullu Valley; Pune transit and flights are extra$$,
    $$Nathan Stay and Royal Enfield Himalayan ride via Baralacha La, Tanglang La, Khardung La and Umling La$$,
    $$Twin-sharing Leh hotels and premium Jispa, Sarchu, Nubra and Pangong stays$$,
    $$Weather-dependent Hanle Dark Sky stargazing$$,
    $$Group of 6 to 15 with backup vehicle, mechanic, oxygen and road captain$$
  ],
  true, false, 'advanced', 'June to September',
  $$Pune Airport / Pune Railway Station (group coordination); direct joining at Delhi / Chandigarh Volvo stand$$,
  $$Weekly Friday departures, June to September, subject to highway and route access$$,
  $$₹54,999 solo rider | ₹46,999 pillion/dual rider | ₹48,999 support Tempo Traveller seat. Pune onward train/flight and Leh-Pune flight are extra; estimated ₹12,000-₹18,000 combined when booked separately, subject to availability and fares.$$,
  $$Day 1: Pune to Delhi / Chandigarh
- Coordinated train or flight departure and overnight transit or stay. This transit and any Day 1 stay are not included.

Day 2: Delhi / Chandigarh to Kullu Valley
- Group meetup and included overnight semi-sleeper AC Volvo towards Patlikuhal / Manali.

Day 3: Nathan Stay & Bike Allotment
- Pickup to Nathan, rest, bike inspection and allotment, test ride, bonfire and Himachali dinner.

Day 4: Nathan to Jispa via Atal Tunnel (approx. 115 km)
- Ride through Atal Tunnel and Lahaul Valley; overnight in a Jispa camp/hotel.

Day 5: Jispa to Sarchu via Baralacha La (approx. 85 km)
- Cross Baralacha La and stay overnight in Sarchu.

Day 6: Sarchu to Leh via More Plains & Tanglang La (approx. 250 km)
- Ride via Gata Loops, Nakee La, Lachulung La and Tanglang La; overnight in Leh.

Day 7: Leh Acclimatization & Leisure
- Rest, optional Sham Valley sightseeing if health and conditions permit, and bike servicing; overnight in Leh.

Day 8: Leh to Nubra via Khardung La (approx. 125 km)
- Cross Khardung La to Nubra and stay in Hunder.

Day 9: Nubra to Pangong via Shayok (approx. 160 km)
- Ride the Shayok route to Pangong; overnight in a lakeside cottage.

Day 10: Pangong to Hanle via Chushul & Tsaga La (approx. 180 km)
- Ride past Rezang La to Hanle, subject to permissions and conditions; stargazing and overnight guesthouse stay.

Day 11: Hanle to Umling La & Return (approx. 150 km round trip)
- Ride to Umling La and return to Hanle, subject to health, weather, road conditions and permissions.

Day 12: Hanle to Leh via Nyoma & Mahe (approx. 255 km)
- Ride back along the Indus; bike handover and farewell dinner in Leh.

Day 13: Leh to Pune
- Breakfast and airport transfer for the separately booked return flight.

High altitude, weather and road conditions can require route or schedule changes; travellers with altitude symptoms should notify the trip team promptly.$$,
  array[
    $$Semi-sleeper AC Volvo from Delhi/Chandigarh to Patlikuhal/Manali$$,
    $$Royal Enfield Himalayan 411/450 with fuel for the route, or support Tempo Traveller seat for the non-riding tier$$,
    $$Backup vehicle with luggage, spare parts, oxygen and mechanic$$,
    $$10 nights twin-sharing accommodation including Nathan, Jispa, Sarchu, Leh, Nubra, Pangong and Hanle; Day 2 is overnight Volvo transit$$,
    $$Breakfast and dinner, required permits including Hanle/Umling La, wildlife/environment fees and road captain$$
  ],
  array[
    $$Pune to Delhi/Chandigarh train or flight and Leh to Pune return flight; book separately or at actuals on request$$,
    $$Any Day 1 transit accommodation; ₹10,000 refundable bike deposit per bike and accidental damage costs$$,
    $$Lunches, personal armoured gear and extra stay/evacuation costs due to landslides, weather or altitude sickness$$,
    $$Anything not mentioned in the inclusions$$
  ],
  array[
    $$Original MCWG driving licence for riders, original photo ID, armoured jacket, insulated gloves and waterproof riding boots$$,
    $$Heavy thermals, balaclava, UV-400 sunglasses and SPF 50+ sunscreen$$,
    $$Personal medicines after doctor consultation, 2L thermos, camera/action camera and power bank$$
  ]
)
on conflict (slug) do nothing;
