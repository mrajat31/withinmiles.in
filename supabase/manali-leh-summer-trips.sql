-- Manali to Leh summer trips 47-50. Run after ladakh-summer-trips.sql.
-- Existing slugs are not changed, so rerunning does not overwrite admin edits.

insert into public.trips (
  slug, title_en, description_en, destination, region, category, categories,
  duration_days, duration_nights, price, image_url, highlights,
  is_active, is_featured, difficulty, best_months, pickup_points,
  departure_note, price_note, itinerary, includes, excludes, things_to_carry
) values
(
  'manali-to-leh-classic-summer-road-trip',
  $$Manali to Leh Classic Summer Road Trip (Budget - Car / Tempo Traveller)$$,
  $$Travel the Manali-Leh Highway through the Atal Tunnel and high Himalayan passes before exploring Leh, Nubra Valley and Pangong Tso in a group of 6 to 15 travellers.$$,
  $$Manali, Jispa, Sarchu, Leh, Nubra & Pangong Tso$$,
  'ladakh', 'roadtrip', array['roadtrip', 'adventure'],
  9, 8, 28999, 'https://images.unsplash.com/photo-1732793395675-5f33fd7e296a?auto=format&fit=crop&w=1200&q=80',
  array[
    $$Cross the Atal Tunnel, Baralacha La, Gata Loops, Nakee La, Lachulung La and Tanglang La$$,
    $$Overnight halts at Jispa and Sarchu on the Manali-Leh route$$,
    $$Visit Leh, Shanti Stupa, Magnetic Hill, Sangam and Hall of Fame$$,
    $$Explore Nubra Valley via Khardung La and stay near Pangong Tso$$,
    $$Small group of 6 to 15 with vehicle support and oxygen backup$$
  ],
  true, false, 'moderate', 'June to September',
  $$Manali Private Volvo Stand / Mall Road (10:00 AM)$$,
  $$Weekly Saturday departures, late May to September, subject to highway opening and road conditions$$,
  $$₹28,999 triple sharing by Tempo Traveller (10-15 pax) | ₹31,499 triple sharing by SUV$$,
  $$Day 1: Arrive in Manali & Group Briefing
- Check into a hotel/guesthouse after arrival; evening introductions, route briefing and local cafe walk. Dinner and overnight in Manali.

Day 2: Manali to Jispa via Atal Tunnel & Sissu (approx. 93 km / 3.5-4 hrs)
- Drive through Atal Tunnel past Sissu Waterfall, Tandi and Keylong; dinner and overnight in a Jispa camp/hotel.

Day 3: Jispa to Sarchu via Baralacha La (approx. 85 km / 4-5 hrs)
- Pass Deepak Tal, Zingzingbar and Suraj Tal, crossing Baralacha La to Sarchu; dinner and overnight in camp.

Day 4: Sarchu to Leh via Gata Loops & Tanglang La (approx. 250 km / 9-10 hrs)
- Cross Gata Loops, Nakee La, Lachulung La, More Plains and Tanglang La. Dinner and overnight in Leh.

Day 5: Leh Rest & Sham Valley Sightseeing (approx. 120 km round trip)
- Visit Hall of Fame, Pathar Sahib, Magnetic Hill and Sangam; evening Shanti Stupa and Leh Market. Dinner and overnight in Leh.

Day 6: Leh to Nubra via Khardung La (approx. 125 km / 5-6 hrs)
- Cross Khardung La, visit Diskit Monastery and Hunder Sand Dunes; dinner and overnight in Nubra.

Day 7: Nubra to Pangong via Shayok (approx. 160 km / 6-7 hrs)
- Drive along the Shayok to Pangong Tso; dinner and overnight in a lakeside camp/cottage.

Day 8: Pangong to Leh via Chang La (approx. 150 km / 5-6 hrs)
- Return to Leh via Chang La and Thiksey Monastery; farewell dinner and overnight in Leh.

Day 9: Departure from Leh
- Breakfast and transfer to Leh Airport (IXL).

High altitude, weather and road conditions can require changes to the route or schedule; travellers with altitude symptoms should notify the trip team promptly.$$,
  array[
    $$Manali-to-Leh overland travel and sightseeing by non-AC Tempo Traveller (9-15 pax) or SUV (6-8 pax)$$,
    $$8 nights triple-sharing accommodation: 1 Manali, 1 Jispa, 1 Sarchu, 3 Leh, 1 Nubra and 1 Pangong$$,
    $$Daily breakfast and dinner$$,
    $$Required Ladakh permits and wildlife/environment fees, oxygen backup, first-aid kit and trip assistance$$
  ],
  array[
    $$Transport to Manali and return flights from Leh$$,
    $$Lunches, cafe orders, camel rides, monastery entry fees and tips$$,
    $$Extra stay or transport due to landslides, weather closures or medical emergencies$$,
    $$Anything not mentioned in the inclusions$$
  ],
  array[
    $$Warm down/fleece jacket, thermals, windproof layer, beanie, gloves and woollen socks$$,
    $$Good-grip shoes, UV-400 sunglasses, SPF 50+ sunscreen, lip balm and cold cream$$,
    $$Personal medicines after doctor consultation, 2L reusable water bottle, power bank and original government photo ID$$
  ]
),
(
  'manali-to-leh-signature-expedition-nathan-stay',
  $$Manali to Leh Signature Expedition with Nathan Stay (Premium - Innova Crysta / Force Urbania)$$,
  $$Start at the signature Nathan Stay near Naggar, then travel the Manali-Leh Highway to Nubra, Turtuk, Pangong and Hanle. This 11-day expedition includes the final night in Leh before departure.$$,
  $$Nathan (Naggar), Jispa, Leh, Nubra, Turtuk, Pangong & Hanle$$,
  'ladakh', 'roadtrip', array['roadtrip', 'adventure'],
  11, 10, 47999, 'https://images.unsplash.com/photo-1665509977005-ebf099fc59fd?auto=format&fit=crop&w=1200&q=80',
  array[
    $$Day 1 Nathan Stay near Naggar, with village hospitality and mountain views$$,
    $$Innova Crysta or luxury Force Urbania travel across the Manali-Leh Highway$$,
    $$Boutique Leh stays and premium Nubra and Pangong accommodation$$,
    $$Turtuk village and weather-dependent Hanle night-sky viewing$$,
    $$Group of 6 to 15 with oxygen support and photography stops$$
  ],
  true, false, 'moderate', 'June to September',
  $$Patlikuhal / Naggar Bridge / Manali Private Volvo Stand (morning transfer to Nathan Stay)$$,
  $$Weekly Saturday departures, June to September, subject to highway and route access$$,
  $$₹47,999 twin sharing by luxury Tempo Traveller/Force Urbania | ₹52,999 twin sharing by Innova Crysta$$,
  $$Day 1: Arrive at Nathan Stay & Village Unwind
- Transfer from Patlikuhal/Manali to Nathan village; village walk, bonfire, Himachali dinner and overnight at Nathan Stay.

Day 2: Nathan to Jispa via Atal Tunnel & Sissu (approx. 115 km / 4.5-5 hrs)
- Cross Atal Tunnel past Sissu and Keylong; overnight in a premium Jispa camp/hotel.

Day 3: Jispa to Sarchu via Baralacha La (approx. 85 km / 4-5 hrs)
- Pass Deepak Tal and Suraj Tal, cross Baralacha La and stay overnight in Sarchu.

Day 4: Sarchu to Leh via More Plains & Tanglang La (approx. 250 km / 9-10 hrs)
- Cross Gata Loops, Nakee La, Lachulung La and Tanglang La; dinner and overnight at a Leh hotel.

Day 5: Leh Acclimatization & Sham Valley
- Rest, then visit Hall of Fame, Sangam, Magnetic Hill and Shanti Stupa if conditions and health permit; overnight in Leh.

Day 6: Leh to Nubra via Khardung La (approx. 125 km)
- Cross Khardung La, visit Diskit Monastery and stay at Hunder.

Day 7: Turtuk Excursion (approx. 170 km round trip)
- Explore Turtuk's Balti lanes and apricot orchards, returning to Nubra for the night.

Day 8: Nubra to Pangong via Shayok (approx. 160 km)
- Drive to Pangong Tso and stay in a premium lakeside cottage.

Day 9: Pangong to Hanle via Chushul & Tsaga La
- Drive to Hanle for weather-dependent stargazing and overnight in a guesthouse, subject to road and permit access. A direct return to Leh via Chang La is an alternative by group arrangement.

Day 10: Hanle to Leh via Nyoma & Mahe (approx. 255 km)
- Return to Leh; dinner and overnight stay in Leh. If the direct-Leh alternative is selected, spend the day in Leh.

Day 11: Departure from Leh
- Breakfast and transfer to Leh Airport (IXL).

High altitude, weather and road conditions can require changes to the route or schedule; travellers with altitude symptoms should notify the trip team promptly.$$,
  array[
    $$Innova Crysta SUVs (maximum 4-5 guests per vehicle) or luxury Force Urbania for the circuit$$,
    $$10 nights twin-sharing accommodation: Nathan, Jispa, Sarchu, 2 Leh, 2 Nubra, Pangong, Hanle and final Leh night; the direct-Leh alternative changes the stay allocation$$,
    $$Daily breakfast and dinner; required permits and wildlife/environment fees$$,
    $$Oxygen cylinder, first-aid kit, mountain driver-guides and trip leadership$$
  ],
  array[
    $$Transit to Manali/Patlikuhal and return flights from Leh$$,
    $$Lunches, cafe orders, optional camel/ATV rides, monastery fees and tips$$,
    $$Expenses due to weather, landslides or flight delays$$,
    $$Anything not mentioned in the inclusions$$
  ],
  array[
    $$Insulated down jacket, thermals, fleece, beanie, gloves and walking shoes$$,
    $$UV-400 sunglasses, SPF 50+ sunscreen, lip balm and optional camera/tripod$$,
    $$Personal medicines after doctor consultation, 2L thermos, power bank and original government photo ID$$
  ]
),
(
  'manali-to-leh-bike-expedition-nathan-stay',
  $$Manali to Leh Bike Expedition with Nathan Stay (Budget - RE Himalayan + Support Seat Option)$$,
  $$Begin at Nathan Stay near Naggar and ride the Manali-Leh Highway onwards to Nubra and Pangong on a Royal Enfield Himalayan, with mechanic and backup vehicle support.$$,
  $$Nathan (Naggar), Jispa, Sarchu, Leh, Nubra & Pangong Tso$$,
  'ladakh', 'adventure', array['adventure', 'roadtrip'],
  10, 9, 29999, 'https://images.unsplash.com/photo-1763296973685-3d0bde1cc3d2?auto=format&fit=crop&w=1200&q=80',
  array[
    $$Nathan Stay village base for bike allotment, briefing and rider preparation$$,
    $$Ride Baralacha La, Nakee La, Lachulung La, Tanglang La, Khardung La and Chang La$$,
    $$Backup vehicle with luggage, spare parts, oxygen and mechanic; optional passenger seat$$,
    $$Overnight stops in Jispa, Sarchu, Leh, Nubra and Pangong$$,
    $$Group of 6 to 15 led by a Himalayan road captain$$
  ],
  true, false, 'advanced', 'June to September',
  $$Patlikuhal / Naggar Bridge / Manali Volvo Stand (transfer to Nathan Stay)$$,
  $$Weekly Saturday departures, June to September, subject to highway and route access$$,
  $$₹34,999 solo rider | ₹29,999 pillion/dual rider | ₹30,999 support Tempo Traveller seat$$,
  $$Day 1: Nathan Stay & Bike Allotment
- Transfer to Nathan, rest, inspect and collect bikes, pack luggage and attend the safety briefing.

Day 2: Nathan to Jispa via Atal Tunnel & Sissu (approx. 115 km / 4-5 hrs)
- Ride through the Kullu and Lahaul valleys to Jispa; overnight in camp/hotel.

Day 3: Jispa to Sarchu via Baralacha La (approx. 85 km / 4-5 hrs)
- Ride past Deepak Tal and Suraj Tal across Baralacha La; overnight in Sarchu camp.

Day 4: Sarchu to Leh via Gata Loops & Tanglang La (approx. 250 km / 9-10 hrs)
- Cross the high passes and More Plains; dinner and overnight in Leh.

Day 5: Leh Rest & Sham Valley Ride (approx. 120 km)
- Ride to Hall of Fame, Magnetic Hill, Sangam and Shanti Stupa if health and conditions permit; evening bike check and overnight in Leh.

Day 6: Leh to Nubra via Khardung La (approx. 125 km)
- Visit Diskit Monastery and Hunder dunes; overnight in Nubra.

Day 7: Nubra to Pangong via Shayok (approx. 160 km)
- Ride the Shayok valley to Pangong; dinner and overnight near the lake.

Day 8: Pangong to Leh via Chang La (approx. 150 km)
- Return to Leh, hand over bikes and enjoy a farewell dinner.

Day 9: Leh Buffer / Leisure Day
- Relax, visit Leh Market or Shanti Stupa, or use the day as a buffer for highway delays.

Day 10: Departure from Leh
- Transfer to Leh Airport (IXL).

High altitude, weather and road conditions can require changes to the route or schedule; travellers with altitude symptoms should notify the trip team promptly.$$,
  array[
    $$Royal Enfield Himalayan 411/450 with fuel from Nathan to Leh, or support Tempo Traveller seat for the non-riding tier$$,
    $$Luggage backup vehicle, spare parts, mechanic, oxygen, helmet and knee/elbow guards$$,
    $$9 nights triple-sharing accommodation including Nathan, Jispa, Sarchu, Leh, Nubra and Pangong$$,
    $$Daily breakfast and dinner, required permits, wildlife/environment fees and road captain$$
  ],
  array[
    $$₹10,000 refundable bike security deposit per bike and accidental damage costs$$,
    $$Transit to Manali/Patlikuhal, return flights, lunches and personal riding jackets/boots$$,
    $$Extra stay or evacuation costs due to landslides, weather closures or altitude sickness$$,
    $$Anything not mentioned in the inclusions$$
  ],
  array[
    $$Original MCWG driving licence for riders, original photo ID, armoured jacket, gloves and waterproof riding boots$$,
    $$Thermals, windproof layer, balaclava, neck buff, UV-400 sunglasses and SPF 50+ sunscreen$$,
    $$Personal medicines after doctor consultation, hydration pack/2L bottle and power bank$$
  ]
),
(
  'manali-to-leh-ultimate-bike-expedition-nathan-hanle-umling-la',
  $$Manali to Leh Ultimate Bike Expedition with Nathan Stay, Hanle & Umling La (Premium - RE Himalayan)$$,
  $$Ride from Nathan Stay near Naggar across the Manali-Leh Highway to Nubra, Pangong, Hanle and Umling La, with premium stays and backup support. Remote route access depends on conditions and permissions.$$,
  $$Nathan, Jispa, Sarchu, Leh, Nubra, Pangong, Hanle & Umling La$$,
  'ladakh', 'adventure', array['adventure', 'roadtrip'],
  11, 10, 42999, 'https://images.unsplash.com/photo-1786510075828-fee91be548ec?auto=format&fit=crop&w=1200&q=80',
  array[
    $$Nathan Stay village base with rider preparation and briefing$$,
    $$Royal Enfield Himalayan ride over Baralacha La, Tanglang La, Khardung La and Umling La$$,
    $$Twin-sharing boutique and premium accommodation on the route$$,
    $$Weather-dependent Hanle Dark Sky stargazing$$,
    $$Backup vehicle, mechanic, oxygen and road captain for a group of 6 to 15$$
  ],
  true, false, 'advanced', 'June to September',
  $$Patlikuhal / Naggar Bridge / Manali Volvo Stand (transfer to Nathan Stay)$$,
  $$Weekly Saturday departures, June to September, subject to highway and route access$$,
  $$₹49,999 solo rider | ₹42,999 pillion/dual rider | ₹44,999 support Tempo Traveller seat$$,
  $$Day 1: Nathan Stay & Expedition Briefing
- Transfer to Nathan, bike allotment and test ride, briefing, bonfire and Himachali dinner.

Day 2: Nathan to Jispa via Atal Tunnel (approx. 115 km)
- Ride through Atal Tunnel and Lahaul Valley; overnight in a Jispa camp/hotel.

Day 3: Jispa to Sarchu via Baralacha La (approx. 85 km)
- Cross Baralacha La and stay overnight in Sarchu.

Day 4: Sarchu to Leh via More Plains & Tanglang La (approx. 250 km)
- Ride Gata Loops, Nakee La, Lachulung La, More Plains and Tanglang La; overnight in Leh.

Day 5: Leh Acclimatization & Leisure
- Rest, optional Sham Valley sightseeing if health and conditions permit, and bike servicing; overnight in Leh.

Day 6: Leh to Nubra via Khardung La (approx. 125 km)
- Cross Khardung La and stay in Hunder.

Day 7: Nubra to Pangong via Shayok (approx. 160 km)
- Ride the Shayok route to Pangong and stay in a lakeside cottage.

Day 8: Pangong to Hanle via Chushul & Tsaga La (approx. 180 km)
- Ride the border corridor past Rezang La to Hanle, subject to access and conditions; stargazing and guesthouse stay.

Day 9: Hanle to Umling La & Return (approx. 150 km round trip)
- Ride to Umling La and return to Hanle, subject to health, weather, road conditions and permissions.

Day 10: Hanle to Leh via Nyoma & Mahe (approx. 255 km)
- Ride back along the Indus; bike handover and farewell dinner in Leh.

Day 11: Departure from Leh
- Breakfast and transfer to Leh Airport (IXL).

High altitude, weather and road conditions can require changes to the route or schedule; travellers with altitude symptoms should notify the trip team promptly.$$,
  array[
    $$Royal Enfield Himalayan 411/450 with fuel for the route, or support Tempo Traveller seat for the non-riding tier$$,
    $$Backup vehicle with luggage, spare parts, oxygen cylinder and mechanic$$,
    $$10 nights twin-sharing accommodation including Nathan, Jispa, Sarchu, Leh, Nubra, Pangong and Hanle$$,
    $$Daily breakfast and dinner, required permits including Hanle/Umling La, wildlife/environment fees and road captain$$
  ],
  array[
    $$₹10,000 refundable bike security deposit per bike and accidental damage costs$$,
    $$Transit to Manali/Patlikuhal, return flights, lunches and personal armoured gear$$,
    $$Extra stay or evacuation costs due to landslides, weather or altitude sickness$$,
    $$Anything not mentioned in the inclusions$$
  ],
  array[
    $$Original MCWG driving licence for riders, original photo ID, armoured riding jacket, insulated gloves and waterproof riding boots$$,
    $$Heavy thermals, balaclava, UV-400 sunglasses and SPF 50+ sunscreen$$,
    $$Personal medicines after doctor consultation, 2L thermos, camera/action camera and power bank$$
  ]
)
on conflict (slug) do nothing;
