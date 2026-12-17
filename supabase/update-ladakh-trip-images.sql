-- Replace only known stock images/placeholders for trips 39-50.
-- Uploaded or otherwise customized trip images are left unchanged.
-- Unsplash License photographs, identified by their source pages:
-- Pangong: Drashti Bhavsar https://unsplash.com/photos/lBi9eGAg4sA
-- Pangong: Chetan Rana https://unsplash.com/photos/Ldx-idnfIRg
-- Nubra: Saket Munda https://unsplash.com/photos/A9PSC1Q42Wc
-- Leh: Ashish Kumar Senapati https://unsplash.com/photos/KllKb5dtFj8
-- Winter Pangong: Yash Parashar https://unsplash.com/photos/0IYd1NhKWYE
-- Winter Leh: https://unsplash.com/photos/HU_qIm86PcQ
-- Khardung La: Husain Aziz https://unsplash.com/photos/eq7nKnGEHYo
-- Winter Pangong: https://unsplash.com/photos/LqT3VEL1po8
-- Ladakh road: https://unsplash.com/photos/L-BPO-IJqpg
-- Ladakh landscape: https://unsplash.com/photos/KSkZrkf1-TM
-- Leh motorcycles: https://unsplash.com/photos/Lqd9o5G86Fg
-- Hanle motorcycle: https://unsplash.com/photos/Jwsw0cWXpUc
update public.trips as trip
set image_url = images.image_url
from (values
  ('leh-to-leh-classic-summer-road-trip', 'https://images.unsplash.com/photo-1684819063618-ba674679347b?auto=format&fit=crop&w=1200&q=80'),
  ('leh-to-leh-luxury-summer-expedition', 'https://images.unsplash.com/photo-1695954590927-465895cb6672?auto=format&fit=crop&w=1200&q=80'),
  ('leh-to-leh-classic-summer-bike-expedition', 'https://images.unsplash.com/photo-1653117164028-1abcb3a77893?auto=format&fit=crop&w=1200&q=80'),
  ('leh-to-leh-ultimate-bike-expedition', 'https://images.unsplash.com/photo-1659245123387-0ef44b7d55b6?auto=format&fit=crop&w=1200&q=80'),
  ('leh-to-leh-frozen-winter-road-trip', 'https://images.unsplash.com/photo-1667923218472-afd11607d3aa?auto=format&fit=crop&w=1200&q=80'),
  ('leh-to-leh-premium-winter-snow-leopard-expedition', 'https://images.unsplash.com/photo-1629929065470-6f75e8e26913?auto=format&fit=crop&w=1200&q=80'),
  ('leh-to-leh-frozen-valley-winter-bike-expedition', 'https://images.unsplash.com/photo-1701599346813-86e5897b4bc2?auto=format&fit=crop&w=1200&q=80'),
  ('leh-to-leh-supported-winter-bike-expedition', 'https://images.unsplash.com/photo-1732793380032-0bd9322551f7?auto=format&fit=crop&w=1200&q=80'),
  ('manali-to-leh-classic-summer-road-trip', 'https://images.unsplash.com/photo-1732793395675-5f33fd7e296a?auto=format&fit=crop&w=1200&q=80'),
  ('manali-to-leh-signature-expedition-nathan-stay', 'https://images.unsplash.com/photo-1665509977005-ebf099fc59fd?auto=format&fit=crop&w=1200&q=80'),
  ('manali-to-leh-bike-expedition-nathan-stay', 'https://images.unsplash.com/photo-1763296973685-3d0bde1cc3d2?auto=format&fit=crop&w=1200&q=80'),
  ('manali-to-leh-ultimate-bike-expedition-nathan-hanle-umling-la', 'https://images.unsplash.com/photo-1786510075828-fee91be548ec?auto=format&fit=crop&w=1200&q=80')
) as images(slug, image_url)
where trip.slug = images.slug
  and trip.image_url in (
    '/images/placeholder-trip.svg',
    'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=1200&q=80',
    'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?auto=format&fit=crop&w=1200&q=80',
    'https://images.unsplash.com/photo-1558981806-ec527fa84c39?auto=format&fit=crop&w=1200&q=80',
    'https://images.unsplash.com/photo-1526392060635-9d6019884377?auto=format&fit=crop&w=1200&q=80'
  )
  or (
    trip.slug = images.slug
    and (trip.slug, trip.image_url) in (
      ('leh-to-leh-frozen-valley-winter-bike-expedition', 'https://images.unsplash.com/photo-1667923218472-afd11607d3aa?auto=format&fit=crop&w=1200&q=80'),
      ('leh-to-leh-frozen-valley-winter-bike-expedition', 'https://images.unsplash.com/photo-1631908582876-04486d06c0a9?auto=format&fit=crop&w=1200&q=80'),
      ('leh-to-leh-supported-winter-bike-expedition', 'https://images.unsplash.com/photo-1629929065470-6f75e8e26913?auto=format&fit=crop&w=1200&q=80'),
      ('manali-to-leh-classic-summer-road-trip', 'https://images.unsplash.com/photo-1684819063618-ba674679347b?auto=format&fit=crop&w=1200&q=80'),
      ('manali-to-leh-signature-expedition-nathan-stay', 'https://images.unsplash.com/photo-1695954590927-465895cb6672?auto=format&fit=crop&w=1200&q=80'),
      ('manali-to-leh-bike-expedition-nathan-stay', 'https://images.unsplash.com/photo-1653117164028-1abcb3a77893?auto=format&fit=crop&w=1200&q=80'),
      ('manali-to-leh-ultimate-bike-expedition-nathan-hanle-umling-la', 'https://images.unsplash.com/photo-1659245123387-0ef44b7d55b6?auto=format&fit=crop&w=1200&q=80')
    )
  );
