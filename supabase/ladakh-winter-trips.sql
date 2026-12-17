-- Ladakh winter trips 43-46. Run after ladakh-summer-trips.sql.
-- Existing slugs are not changed, so rerunning does not overwrite admin edits.

insert into public.trips (
  slug, title_en, description_en, destination, region, category, categories,
  duration_days, duration_nights, price, image_url, highlights,
  is_active, is_featured, difficulty, best_months, pickup_points,
  departure_note, price_note, itinerary, includes, excludes, things_to_carry
) values
(
  'leh-to-leh-frozen-winter-road-trip',
  $$Leh to Leh Frozen Winter Road Trip (Budget - 4x4 SUV / Tempo Traveller)$$,
  $$Witness winter Ladakh on a 6-day road trip through Sham Valley, Nubra and Pangong Tso. Travel in a small group of 6 to 15 in winter-prepared vehicles, with heated stays and oxygen support.$$,
  $$Leh, Nubra Valley & Frozen Pangong Tso, Ladakh$$,
  'ladakh', 'roadtrip', array['roadtrip', 'adventure'],
  6, 5, 23999, 'https://images.unsplash.com/photo-1667923218472-afd11607d3aa?auto=format&fit=crop&w=1200&q=80',
  array[
    $$At least 48 hours of acclimatization in Leh before crossing high-altitude passes$$,
    $$Winter landscapes at Pangong Tso, subject to conditions$$,
    $$Khardung La and Chang La in winter-prepared vehicles carrying snow chains$$,
    $$Sham Valley, the Sangam, Magnetic Hill and Hall of Fame$$,
    $$Small group of 6 to 15, with oxygen support and Ladakhi hospitality$$
  ],
  true, false, 'moderate', 'January to February',
  $$Leh Kushok Bakula Rimpochee Airport (IXL)$$,
  $$Weekly Saturday departures, December to March; frozen lake conditions are most likely in January and February$$,
  $$₹23,999 triple sharing by Tempo Traveller (10-15 pax) | ₹26,499 triple sharing by 4x4 SUV$$,
  $$Day 1: Arrive in Leh & Winter Acclimatization
- Airport pickup and transfer to a heated hotel/guesthouse; ginger tea, rest and hydration.
- Gentle evening walk in Leh Market if weather and health permit; dinner and overnight in Leh.

Day 2: Snowy Leh & Sangam Excursion (approx. 120 km round trip)
- Visit Hall of Fame, Gurudwara Pathar Sahib, Magnetic Hill and the Zanskar-Indus Sangam, conditions permitting.
- Visit Shanti Stupa if conditions permit; dinner and overnight in Leh.

Day 3: Leh to Nubra via Khardung La (approx. 125 km / 5-6 hrs)
- Depart only after completing at least 48 hours of acclimatization in Leh, subject to health, weather and road permissions. Adjust the schedule if needed.
- Cross Khardung La with snow chains as required; visit Diskit Monastery and Hunder dunes. Dinner and overnight in a heated Nubra homestay/guesthouse.

Day 4: Nubra to Pangong via Shayok (approx. 160 km / 6-7 hrs)
- Follow the Shayok River towards Pangong, road conditions permitting.
- Dinner and overnight in a heated village homestay near Spangmik/Lukung.

Day 5: Pangong to Leh via Chang La (approx. 150 km / 5-6 hrs)
- Sunrise photography and hot breakfast, then return to Leh across Chang La, with a Thiksey stop if daylight permits.
- Farewell dinner and overnight in Leh.

Day 6: Departure
- Breakfast and airport transfer to Leh Airport (IXL).

Lake ice and winter roads can be hazardous; do not enter the ice unless local authorities confirm access is safe.$$,
  array[
    $$Airport transfers and sightseeing by winter-prepared Tempo Traveller (9-15 pax) or 4x4 SUV (6-8 pax), with snow chains$$,
    $$5 nights triple-sharing heated accommodation: 3 nights Leh, 1 night Nubra and 1 night Pangong$$,
    $$Daily breakfast and dinner, including hot vegetarian and Ladakhi winter meals$$,
    $$Protected-area/environment and wildlife fees, oxygen cylinder, first-aid kit and trip assistance$$
  ],
  array[
    $$Flights and personal lunches/cafe orders$$,
    $$Camel rides, monastery entry tickets and personal tips$$,
    $$Extra stay or transport due to flight cancellations, snowfall or weather delays$$,
    $$Anything not mentioned in the inclusions$$
  ],
  array[
    $$Heavy down jacket rated to -20°C, 2-3 sets of thermals, fleece layers, waterproof snow pants and woollen socks$$,
    $$Insulated waterproof snow boots, balaclava, waterproof gloves, UV-400 sunglasses, SPF 50+ sunscreen and lip balm$$,
    $$1L thermos, personal medicines (Diamox/ORS after doctor consultation), power bank and original government photo ID$$
  ]
),
(
  'leh-to-leh-premium-winter-snow-leopard-expedition',
  $$Leh to Leh Premium Winter & Snow Leopard Zone Expedition (Premium - Heated 4x4 / Urbania)$$,
  $$Explore winter Ladakh on a 7-day premium expedition, with heated vehicle and accommodation options, a wildlife excursion near Ulley, Turtuk and Pangong Tso. Wildlife sightings and winter road access are not guaranteed.$$,
  $$Leh, Ulley, Nubra, Turtuk & Frozen Pangong Tso, Ladakh$$,
  'ladakh', 'roadtrip', array['roadtrip', 'adventure'],
  7, 6, 44999, 'https://images.unsplash.com/photo-1629929065470-6f75e8e26913?auto=format&fit=crop&w=1200&q=80',
  array[
    $$Heated 4x4 SUVs or winter-spec Urbania with experienced local drivers and snow chains$$,
    $$Centrally heated Leh hotels and insulated Nubra and Pangong stays$$,
    $$Ulley wildlife excursion with local spotters; sightings are not guaranteed$$,
    $$Turtuk village and winter views of Pangong Tso$$,
    $$Small group of 6 to 15 with oxygen support$$
  ],
  true, false, 'moderate', 'January to February',
  $$Leh Kushok Bakula Rimpochee Airport (IXL)$$,
  $$Weekly Saturday departures, January to March$$,
  $$₹44,999 twin sharing by luxury Tempo Traveller/Urbania | ₹49,999 twin sharing by dedicated heated 4x4 SUV$$,
  $$Day 1: Arrive in Leh & Acclimatization
- Private transfer to a centrally heated boutique hotel, welcome kahwa and rest.
- Gentle Shanti Stupa visit if health and weather permit; dinner and overnight in Leh.

Day 2: Ulley Wildlife Zone & Sangam
- Drive to Ulley with local wildlife spotters looking for Bharal, ibex, foxes and snow leopard signs, conditions permitting. Sightings are not guaranteed.
- Stop at the Sangam on the return; dinner and overnight in Leh.

Day 3: Leh to Nubra via Khardung La (approx. 125 km)
- Depart only after completing at least 48 hours of acclimatization in Leh, subject to health, weather and road permissions. Adjust the schedule if needed.
- Cross Khardung La and visit Diskit Monastery and Hunder dunes; dinner and overnight in an insulated Nubra lodge.

Day 4: Turtuk Winter Village Trail (approx. 170 km round trip)
- Drive along the Shayok to Turtuk, explore its Balti lanes and return to Nubra for dinner and overnight.

Day 5: Nubra to Pangong via Shayok (approx. 160 km)
- Drive to Pangong and check into a heated or bukhari-warmed homestay; photography and stargazing are weather dependent.

Day 6: Pangong to Leh via Chang La (approx. 150 km)
- Breakfast, then return over Chang La with a Thiksey Monastery stop if conditions allow. Farewell dinner and overnight in Leh.

Day 7: Departure
- Breakfast and airport transfer.

Lake ice and winter roads can be hazardous; do not enter the ice unless local authorities confirm access is safe.$$,
  array[
    $$Heated 4x4 SUVs (maximum 4 guests per vehicle) or luxury Force Urbania (9-15 pax), with snow chains and winter drivers$$,
    $$6 nights twin-sharing accommodation in heated Leh hotels and warm Nubra/Pangong lodges or homestays$$,
    $$Daily breakfast and dinner$$,
    $$Protected-area/environment fees, Ulley wildlife spotter, oxygen cylinder and trip leadership$$
  ],
  array[
    $$Airfare and lunches/cafe orders$$,
    $$Telephoto camera or binocular rentals, monastery entry fees and tips$$,
    $$Expenses from flight cancellations, avalanche delays or medical emergencies$$,
    $$Anything not mentioned in the inclusions$$
  ],
  array[
    $$Heavy -25°C down parka, Merino base layers, fleece, waterproof snow pants, insulated gloves and snow boots$$,
    $$Optional binoculars or telephoto lens, UV-400 sunglasses, SPF 50+ sunscreen and lip balm$$,
    $$1L vacuum thermos, personal medicines, spare camera batteries, power bank and original government photo ID$$
  ]
),
(
  'leh-to-leh-frozen-valley-winter-bike-expedition',
  $$Leh to Leh Frozen Valley Winter Bike Expedition (Budget - RE Himalayan + Support Seat Option)$$,
  $$A 6-day winter Royal Enfield expedition through Nubra and Pangong, with heated stays, a mechanic and oxygen support. Winter riding is subject to road, weather and rider safety conditions.$$,
  $$Leh, Nubra Valley & Frozen Pangong Tso, Ladakh$$,
  'ladakh', 'adventure', array['adventure', 'roadtrip'],
  6, 5, 24999, 'https://images.unsplash.com/photo-1701599346813-86e5897b4bc2?auto=format&fit=crop&w=1200&q=80',
  array[
    $$Late February to March riding window, subject to road and weather conditions$$,
    $$Winter-serviced Royal Enfield Himalayan with mechanic and backup vehicle$$,
    $$At least 48 hours of acclimatization in Leh before high-altitude passes$$,
    $$Heated Nubra and Pangong homestays instead of winter tents$$,
    $$Optional support Tempo Traveller seat for non-riders; group size 6 to 15$$
  ],
  true, false, 'advanced', 'Late February to March',
  $$Leh Kushok Bakula Rimpochee Airport (IXL)$$,
  $$Select departures, late February to March$$,
  $$₹28,999 solo rider | ₹24,999 pillion/dual rider | ₹25,999 support Tempo Traveller seat$$,
  $$Day 1: Arrive in Leh & Acclimatization
- Airport transfer to heated hotel, rest, hydration and winter riding/black-ice safety briefing.

Day 2: Sham Valley & Sangam Test Ride (approx. 120 km)
- Test ride to Hall of Fame, Pathar Sahib, Magnetic Hill and Sangam, subject to safe conditions.
- Evening bike check; overnight in heated Leh hotel.

Day 3: Leh to Nubra via Khardung La (approx. 125 km)
- Depart only after completing at least 48 hours of acclimatization in Leh, subject to health, road and weather conditions. Adjust the schedule if needed.
- Ride with road captain and backup vehicle; overnight in a heated Nubra homestay/guesthouse.

Day 4: Nubra to Pangong via Shayok (approx. 160 km)
- Follow the Shayok route if conditions permit; dinner and overnight in a bukhari-heated homestay.

Day 5: Pangong to Leh via Chang La (approx. 150 km)
- Return to Leh only when road conditions permit; bike handover, farewell dinner and overnight.

Day 6: Departure
- Airport transfer to Leh Airport (IXL).

Black ice may persist even in daylight. Routes and riding are subject to local authorities and the road captain's safety assessment.$$,
  array[
    $$Winter-serviced Royal Enfield Himalayan 411/450 with fuel, or support Tempo Traveller seat for the non-riding tier$$,
    $$Helmet and knee/elbow guards, mechanic, luggage backup, spare parts and medical oxygen$$,
    $$5 nights triple-sharing heated accommodation: 3 nights Leh, 1 night Nubra and 1 night Pangong$$,
    $$Daily breakfast and dinner, protected-area/environment fees and winter road captain$$
  ],
  array[
    $$₹12,000 refundable bike security deposit per bike and accidental damage costs$$,
    $$Flights, lunches, personal thermal riding gear and evacuation or weather-delay extra nights$$,
    $$Anything not mentioned in the inclusions$$
  ],
  array[
    $$Original MCWG driving licence for riders, original photo ID, armoured winter riding jacket, waterproof gloves and riding boots$$,
    $$2-3 sets of Merino thermals, balaclava, anti-fog visor/goggles, UV-400 sunglasses and SPF 50+ sunscreen$$,
    $$1L thermos, personal medicines after doctor consultation, lip balm and spare phone/action-camera batteries$$
  ]
),
(
  'leh-to-leh-supported-winter-bike-expedition',
  $$Leh to Leh Supported Winter Bike Expedition (Premium - RE Himalayan + 4x4 Heated Support)$$,
  $$A 7-day premium winter bike expedition with Royal Enfield Himalayas, heated support vehicle, boutique Leh stays, Turtuk and Pangong Tso. Riding and access are subject to winter conditions.$$,
  $$Leh, Nubra, Turtuk & Frozen Pangong Tso, Ladakh$$,
  'ladakh', 'adventure', array['adventure', 'roadtrip'],
  7, 6, 39999, 'https://images.unsplash.com/photo-1732793380032-0bd9322551f7?auto=format&fit=crop&w=1200&q=80',
  array[
    $$Heated 4x4 support vehicle carrying snow chains$$,
    $$Heated Leh hotels and warm Nubra and Pangong lodges or homestays$$,
    $$Turtuk winter excursion along the Shayok, conditions permitting$$,
    $$Winter road captain, mechanic, spare parts and medical oxygen$$,
    $$Twin-sharing accommodation and a small group of 6 to 15$$
  ],
  true, false, 'advanced', 'Late February to March',
  $$Leh Kushok Bakula Rimpochee Airport (IXL)$$,
  $$Select departures, February to March$$,
  $$₹47,999 solo rider | ₹39,999 pillion/dual rider | ₹41,999 heated 4x4 support vehicle seat$$,
  $$Day 1: Arrive in Leh & Acclimatization
- Private transfer to centrally heated hotel, rest, welcome kahwa, bike inspection and black-ice briefing.

Day 2: Sham Valley & Sangam Test Ride (approx. 120 km)
- Midday test ride to Hall of Fame, Pathar Sahib, Magnetic Hill and Sangam, subject to safe conditions; mechanic checks in Leh.

Day 3: Leh to Nubra via Khardung La (approx. 125 km)
- Depart only after completing at least 48 hours of acclimatization in Leh, subject to health, road and weather conditions. Adjust the schedule if needed.
- Ride with the support vehicle; visit Diskit Monastery and stay in a warm Nubra lodge.

Day 4: Turtuk Winter Ride (approx. 170 km round trip)
- Ride alongside the Shayok to Turtuk if conditions permit; explore the village and return to Nubra for dinner.

Day 5: Nubra to Pangong via Shayok (approx. 160 km)
- Ride to Pangong if the route is safe and open; dinner and overnight in a warm lakeside homestay.

Day 6: Pangong to Leh via Chang La (approx. 150 km)
- Return to Leh when conditions permit, hand over bikes and enjoy a farewell dinner.

Day 7: Departure
- Breakfast and airport transfer.

Black ice may persist even in daylight. Routes and riding are subject to local authorities and the road captain's safety assessment.$$,
  array[
    $$Winter-spec Royal Enfield Himalayan 411/450 with fuel, or support vehicle seat for the selected non-riding tier$$,
    $$Heated 4x4 support SUV or optional winter Tempo Traveller with snow chains, mechanic, spares and medical oxygen$$,
    $$6 nights twin-sharing heated accommodation: 3 nights Leh, 2 nights Nubra and 1 night Pangong$$,
    $$Daily breakfast and dinner, protected-area/environment fees and winter road captain$$
  ],
  array[
    $$₹12,000 refundable bike security deposit per bike and accidental damage costs$$,
    $$Flights, lunches, personal heavy-winter riding gear and weather-delay extra nights$$,
    $$Anything not mentioned in the inclusions$$
  ],
  array[
    $$Original MCWG driving licence for riders, original photo ID, armoured winter riding jacket, insulated waterproof gloves and riding boots$$,
    $$Merino base layers, fleece, balaclava, anti-fog visor/goggles, UV-400 sunglasses and SPF 50+ sunscreen$$,
    $$1L thermos, personal medicines after doctor consultation, lip balm and spare camera/phone batteries$$
  ]
)
on conflict (slug) do nothing;
