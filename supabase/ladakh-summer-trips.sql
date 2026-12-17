-- ============================================================
-- withinmiles.in - Ladakh Summer Batch 1 (Trips 39-42)
-- Run in Supabase SQL Editor. Safe to rerun.
-- ============================================================

alter table public.trips add column if not exists categories text[];
alter table public.trips add column if not exists difficulty text;
alter table public.trips add column if not exists batches jsonb;
alter table public.trips add column if not exists best_months text;
alter table public.trips add column if not exists pickup_points text;
alter table public.trips add column if not exists departure_note text;
alter table public.trips add column if not exists price_note text;
alter table public.trips add column if not exists itinerary text;
alter table public.trips add column if not exists includes text[] not null default '{}';
alter table public.trips add column if not exists excludes text[] not null default '{}';
alter table public.trips add column if not exists things_to_carry text[] not null default '{}';

-- Existing databases may still use the original region allowlist.
alter table public.trips drop constraint if exists trips_region_check;
alter table public.trips add constraint trips_region_check
  check (region in (
    'maharashtra','himachal','uttarakhand','kashmir','ladakh',
    'arunachal','meghalaya','goa','international','other'
  ));

insert into public.trips (
  slug, title_en, description_en, destination, region, category, categories,
  duration_days, duration_nights, price, image_url, highlights,
  is_active, is_featured, is_sold_out, difficulty,
  best_months, pickup_points, departure_note, price_note,
  itinerary, includes, excludes, things_to_carry
) values
(
  'leh-to-leh-classic-summer-road-trip',
  'Leh to Leh Classic Summer Road Trip (Budget - Car / Tempo Traveller)',
  'Experience the essentials of Ladakh on our curated 6-day Leh to Leh Summer Car Expedition. Travel in a small group of 6 to 15 explorers in a Tempo Traveller or SUV across Sham Valley, Nubra Valley, and Pangong Tso.',
  'Leh, Nubra Valley & Pangong Tso, Ladakh',
  'ladakh', 'roadtrip', array['roadtrip','adventure'],
  6, 5, 19999,
  'https://images.unsplash.com/photo-1684819063618-ba674679347b?auto=format&fit=crop&w=1200&q=80',
  array[
    'Day 1 acclimatization in Leh',
    'Khardung La and Hunder Sand Dunes',
    'Pangong Tso lakeside camp',
    'Sham Valley highlights',
    'Small group of 6 to 15 travellers'
  ],
  true, true, false, 'moderate',
  'May to September',
  'Leh Kushok Bakula Rimpochee Airport (IXL)',
  'Weekly Saturday departures (May to September)',
  '₹19,999 triple sharing by Tempo Traveller (10-15 pax) | ₹21,999 triple sharing by Innova/SUV',
  $$Day 1: Arrive in Leh and acclimatize. Airport pickup, rest, evening Leh Market and Shanti Stupa.
Day 2: Sham Valley excursion to Hall of Fame, Spituk, Pathar Sahib, Magnetic Hill, and Sangam.
Day 3: Drive to Nubra via Khardung La; visit Diskit Monastery and Hunder dunes.
Day 4: Scenic Shayok route to Pangong Tso; lakeside camp/cottage stay.
Day 5: Pangong sunrise and drive to Leh via Chang La; Thiksey and Rancho's School.
Day 6: Breakfast and airport transfer.$$,
  array['Airport and sightseeing transport','5 nights accommodation','Breakfast and dinner','Inner Line Permits','Oxygen and trip assistance'],
  array['Flights','Personal lunches','Optional activities','Personal tips','Extra weather-related expenses'],
  array['Warm jacket and thermals','Good-grip shoes','UV sunglasses and sunscreen','Personal medicines','Original Government Photo ID']
),
(
  'leh-to-leh-luxury-summer-expedition',
  'Leh to Leh Luxury Summer Expedition with Turtuk & Hanle (Premium - Innova Crysta / Force Urbania)',
  'Travel Ladakh in unhurried comfort on an 8-day premium road expedition to Turtuk, Pangong Tso, and Hanle Dark Sky Reserve.',
  'Leh, Nubra, Turtuk, Pangong Tso & Hanle, Ladakh',
  'ladakh', 'roadtrip', array['roadtrip','adventure'],
  8, 7, 39999,
  'https://images.unsplash.com/photo-1695954590927-465895cb6672?auto=format&fit=crop&w=1200&q=80',
  array[
    'Premium Innova Crysta or Urbania travel',
    'Turtuk heritage village',
    'Pangong premium lake stay',
    'Hanle Dark Sky stargazing',
    'Small group of 6 to 15 travellers'
  ],
  true, true, false, 'moderate',
  'May to September',
  'Leh Kushok Bakula Rimpochee Airport (IXL)',
  'Weekly Saturday departures (May to September)',
  '₹39,999 twin sharing by Urbania/Tempo Traveller | ₹42,999 twin sharing by Innova Crysta',
  $$Day 1: Leh boutique acclimatization.
Day 2: Sham Valley and Alchi heritage trail.
Day 3: Leh to Nubra via Khardung La.
Day 4: Turtuk excursion and return to Nubra.
Day 5: Nubra to Pangong via Shayok.
Day 6: Pangong to Hanle via Chushul and Tsaga La.
Day 7: Hanle to Leh via Nyoma and Mahe.
Day 8: Leisurely breakfast and airport transfer.$$,
  array['Premium vehicle','7 nights accommodation','Breakfast and dinner','Permits','Experienced local support'],
  array['Airfare','Lunches','Optional rides','Entry fees','Personal tips'],
  array['Insulated down jacket','Thermals','Warm gloves and beanie','Camera and tripod','Government Photo ID']
),
(
  'leh-to-leh-classic-summer-bike-expedition',
  'Leh to Leh Classic Summer Bike Expedition (Budget - RE Himalayan + Support Seat Option)',
  'Conquer Ladakh on two wheels on a 7-day Royal Enfield Himalayan ride with full backup support and an optional Tempo Traveller seat.',
  'Leh, Nubra Valley & Pangong Tso, Ladakh',
  'ladakh', 'adventure', array['adventure','roadtrip'],
  7, 6, 25999,
  'https://images.unsplash.com/photo-1653117164028-1abcb3a77893?auto=format&fit=crop&w=1200&q=80',
  array[
    'Royal Enfield Himalayan ride',
    'Khardung La and Chang La',
    'Nubra and Pangong overnight stays',
    'Mechanic and luggage backup',
    'Small group of 6 to 15 riders'
  ],
  true, false, false, 'moderate',
  'May to September',
  'Leh Kushok Bakula Rimpochee Airport (IXL)',
  'Weekly Saturday departures (May to September)',
  '₹25,999 solo rider | ₹21,999 pillion/dual rider | ₹22,999 support Tempo Traveller seat',
  $$Day 1: Arrival, acclimatization, bike briefing.
Day 2: Sham Valley test ride.
Day 3: Leh to Nubra via Khardung La.
Day 4: Nubra to Pangong via Shayok.
Day 5: Pangong to Leh via Chang La.
Day 6: Thiksey and Hemis monastery ride.
Day 7: Airport departure.$$,
  array['Royal Enfield and fuel','Helmet and basic guards','Mechanic and backup vehicle','6 nights accommodation','Meals and permits'],
  array['₹10,000 refundable bike deposit','Flights','Lunches','Personal riding gear','Damage costs'],
  array['MCWG driving licence','Riding boots and gloves','Thermal layers','Hydration pack','Government Photo ID']
),
(
  'leh-to-leh-ultimate-bike-expedition',
  'Leh to Leh Ultimate Bike Expedition with Umling La & Hanle (Premium - RE Himalayan + Tempo Support Option)',
  'A bucket-list 8-day premium motorcycle ride to Umling La, paired with Turtuk, Pangong Tso, Hanle Dark Sky, luxury stays, and full backup.',
  'Leh, Nubra, Turtuk, Pangong, Hanle & Umling La, Ladakh',
  'ladakh', 'adventure', array['adventure','roadtrip'],
  8, 7, 44999,
  'https://images.unsplash.com/photo-1659245123387-0ef44b7d55b6?auto=format&fit=crop&w=1200&q=80',
  array[
    'Umling La at 19,024 ft',
    'Hanle Dark Sky Reserve',
    'Turtuk border village',
    'Premium stays and full backup',
    'Small group of 6 to 15 explorers'
  ],
  true, true, false, 'advanced',
  'June to September',
  'Leh Kushok Bakula Rimpochee Airport (IXL)',
  'Weekly Saturday departures (June to September)',
  '₹44,999 solo rider | ₹37,999 pillion/dual rider | ₹39,999 support Tempo Traveller seat',
  $$Day 1: Arrival and boutique acclimatization.
Day 2: Leh to Nubra via Khardung La.
Day 3: Turtuk ride and return.
Day 4: Nubra to Pangong via Shayok.
Day 5: Pangong to Hanle via Chushul and Tsaga La.
Day 6: Umling La summit ride and return to Hanle.
Day 7: Hanle to Leh via Nyoma and Mahe.
Day 8: Leisurely breakfast and airport transfer.$$,
  array['Royal Enfield and fuel','7 nights accommodation','Meals','Permits','Full backup and mechanic'],
  array['₹10,000 refundable bike deposit','Flights','Lunches','Personal riding gear','Damage and evacuation costs'],
  array['MCWG driving licence','Armoured riding jacket','Heavy thermals','Waterproof boots','Government Photo ID']
)
on conflict (slug) do update set
  title_en = excluded.title_en,
  description_en = excluded.description_en,
  destination = excluded.destination,
  region = excluded.region,
  category = excluded.category,
  categories = excluded.categories,
  duration_days = excluded.duration_days,
  duration_nights = excluded.duration_nights,
  price = excluded.price,
  start_date = null,
  end_date = null,
  batches = '[]'::jsonb,
  image_url = excluded.image_url,
  highlights = excluded.highlights,
  is_active = excluded.is_active,
  is_featured = excluded.is_featured,
  is_sold_out = excluded.is_sold_out,
  difficulty = excluded.difficulty,
  best_months = excluded.best_months,
  pickup_points = excluded.pickup_points,
  departure_note = excluded.departure_note,
  price_note = excluded.price_note,
  itinerary = excluded.itinerary,
  includes = excluded.includes,
  excludes = excluded.excludes,
  things_to_carry = excluded.things_to_carry;
