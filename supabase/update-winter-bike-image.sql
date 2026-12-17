-- Khardung La photograph by Husain Aziz, Unsplash License:
-- https://unsplash.com/photos/eq7nKnGEHYo
-- Only replace the previous stock image; preserve any custom upload.
update public.trips
set image_url = 'https://images.unsplash.com/photo-1701599346813-86e5897b4bc2?auto=format&fit=crop&w=1200&q=80'
where slug = 'leh-to-leh-frozen-valley-winter-bike-expedition'
  and image_url = 'https://images.unsplash.com/photo-1631908582876-04486d06c0a9?auto=format&fit=crop&w=1200&q=80';
