-- Explore: the 34 provinces and centrally run cities (2025 administrative map) and places worth
-- visiting in each, in English and Vietnamese. Requires seed 003 (and 001 or 004 for Ho Chi Minh City)
-- and migration 019. Safe to re-run.

UPDATE destinations SET admin_level = 'city', region = 'Northern Vietnam', merged_from = NULL,
  summary = 'The capital: the Old Quarter, lakes, French-era streets and some of the best street food in the country.',
  summary_vi = 'Thủ đô ngàn năm văn hiến: phố cổ, hồ nước, những con phố Pháp cổ và ẩm thực đường phố trứ danh.',
  latitude = COALESCE(latitude, 21.02851), longitude = COALESCE(longitude, 105.8542), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Hanoi' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'city', region = 'Northern Vietnam', merged_from = 'Hải Dương, Hải Phòng',
  summary = 'A port city of flame trees and crab noodle soup, gateway to Cat Ba and Lan Ha Bay.',
  summary_vi = 'Thành phố hoa phượng đỏ với bánh đa cua, cửa ngõ ra đảo Cát Bà và vịnh Lan Hạ.',
  latitude = COALESCE(latitude, 20.84491), longitude = COALESCE(longitude, 106.68808), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Hai Phong' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'city', region = 'Central Vietnam', merged_from = NULL,
  summary = 'The former imperial capital on the Perfume River, with citadel, royal tombs and refined cuisine.',
  summary_vi = 'Cố đô bên dòng Hương: Đại Nội, lăng tẩm triều Nguyễn và ẩm thực cung đình tinh tế.',
  latitude = COALESCE(latitude, 16.46371), longitude = COALESCE(longitude, 107.59086), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Hue' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'city', region = 'Central Vietnam', merged_from = 'Quảng Nam, Đà Nẵng',
  summary = 'A beach city with bridges and mountains, now including Hoi An old town and My Son sanctuary.',
  summary_vi = 'Thành phố biển đáng sống, nay gồm cả phố cổ Hội An và thánh địa Mỹ Sơn.',
  latitude = COALESCE(latitude, 16.05441), longitude = COALESCE(longitude, 108.20217), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Da Nang' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'city', region = 'Southern Vietnam', merged_from = 'Sóc Trăng, Hậu Giang, Cần Thơ',
  summary = 'Capital of the Mekong Delta: floating markets, orchards and Khmer pagodas.',
  summary_vi = 'Thủ phủ miền Tây: chợ nổi, vườn trái cây và những ngôi chùa Khmer.',
  latitude = COALESCE(latitude, 10.04516), longitude = COALESCE(longitude, 105.74685), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Can Tho' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'city', region = 'Southern Vietnam', merged_from = 'Bình Dương, TP. Hồ Chí Minh, Bà Rịa – Vũng Tàu',
  summary = 'The largest city: markets, museums, rooftop bars, plus the beaches of Vung Tau and Con Dao.',
  summary_vi = 'Thành phố năng động nhất cả nước, nay có thêm biển Vũng Tàu và Côn Đảo.',
  latitude = COALESCE(latitude, 10.7769), longitude = COALESCE(longitude, 106.7009), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Ho Chi Minh City' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Northern Vietnam', merged_from = 'Hà Giang, Tuyên Quang',
  summary = 'Now includes Ha Giang: the Dong Van karst plateau, Ma Pi Leng Pass and the famous loop.',
  summary_vi = 'Nay gồm cả Hà Giang: cao nguyên đá Đồng Văn, đèo Mã Pí Lèng và cung đường “loop” huyền thoại.',
  latitude = COALESCE(latitude, 22.82333), longitude = COALESCE(longitude, 104.98357), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Tuyen Quang' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Northern Vietnam', merged_from = NULL,
  summary = 'Remote borderland of waterfalls, caves and the historic Pac Bo site.',
  summary_vi = 'Vùng biên viễn với thác Bản Giốc, hang động kỳ vĩ và di tích Pác Bó.',
  latitude = COALESCE(latitude, 22.6657), longitude = COALESCE(longitude, 106.2577), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Cao Bang' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Northern Vietnam', merged_from = NULL,
  summary = 'High mountains of the northwest, with O Quy Ho Pass, tea hills and Lu villages.',
  summary_vi = 'Núi cao Tây Bắc với đèo Ô Quy Hồ, đồi chè và những bản làng yên bình.',
  latitude = COALESCE(latitude, 22.3964), longitude = COALESCE(longitude, 103.4582), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Lai Chau' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Northern Vietnam', merged_from = 'Lào Cai, Yên Bái',
  summary = 'Sa Pa, Fansipan and Bac Ha market, now with the rice terraces of Mu Cang Chai.',
  summary_vi = 'Sa Pa, Fansipan, chợ Bắc Hà và nay có thêm ruộng bậc thang Mù Cang Chải.',
  latitude = COALESCE(latitude, 22.3364), longitude = COALESCE(longitude, 103.8438), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Lao Cai' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Northern Vietnam', merged_from = 'Bắc Kạn, Thái Nguyên',
  summary = 'Tea country around Tan Cuong, now including Ba Be Lake in the mountains.',
  summary_vi = 'Đất chè Tân Cương, nay có thêm hồ Ba Bể giữa núi rừng.',
  latitude = COALESCE(latitude, 21.5942), longitude = COALESCE(longitude, 105.8482), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Thai Nguyen' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Northern Vietnam', merged_from = NULL,
  summary = 'Site of the 1954 Dien Bien Phu victory, in a wide valley of rice fields.',
  summary_vi = 'Nơi làm nên chiến thắng Điện Biên Phủ 1954, giữa cánh đồng Mường Thanh rộng lớn.',
  latitude = COALESCE(latitude, 21.386), longitude = COALESCE(longitude, 103.023), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Dien Bien' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Northern Vietnam', merged_from = NULL,
  summary = 'Border province of caves, Mau Son mountain and roast duck.',
  summary_vi = 'Xứ Lạng với hang động, núi Mẫu Sơn và vịt quay mắc mật.',
  latitude = COALESCE(latitude, 21.8537), longitude = COALESCE(longitude, 106.7615), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Lang Son' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Northern Vietnam', merged_from = NULL,
  summary = 'Moc Chau plateau of tea and plum blossoms, and wild northwest mountains.',
  summary_vi = 'Cao nguyên Mộc Châu với đồi chè, mùa hoa mận trắng và núi rừng Tây Bắc.',
  latitude = COALESCE(latitude, 21.3256), longitude = COALESCE(longitude, 103.9188), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Son La' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Northern Vietnam', merged_from = 'Hòa Bình, Vĩnh Phúc, Phú Thọ',
  summary = 'Land of the Hung Kings, now including Mai Chau valley and Tam Dao hill station.',
  summary_vi = 'Đất Tổ Hùng Vương, nay có thêm thung lũng Mai Châu và Tam Đảo.',
  latitude = COALESCE(latitude, 21.3227), longitude = COALESCE(longitude, 105.4019), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Phu Tho' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Northern Vietnam', merged_from = 'Bắc Giang, Bắc Ninh',
  summary = 'Home of quan ho folk singing and old pagodas, now with Bac Giang and West Yen Tu.',
  summary_vi = 'Quê hương quan họ với chùa cổ, nay có thêm Bắc Giang và Tây Yên Tử.',
  latitude = COALESCE(latitude, 21.1861), longitude = COALESCE(longitude, 106.0763), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Bac Ninh' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Northern Vietnam', merged_from = NULL,
  summary = 'Ha Long Bay, Yen Tu mountain and quiet islands like Co To.',
  summary_vi = 'Vịnh Hạ Long, non thiêng Yên Tử và những đảo hoang sơ như Cô Tô.',
  latitude = COALESCE(latitude, 20.9712), longitude = COALESCE(longitude, 107.0448), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Quang Ninh' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Northern Vietnam', merged_from = 'Thái Bình, Hưng Yên',
  summary = 'Old Pho Hien trading town and longan orchards, now with Thai Binh’s temples and coast.',
  summary_vi = 'Phố Hiến xưa và vườn nhãn lồng, nay có thêm đền chùa và biển Thái Bình.',
  latitude = COALESCE(latitude, 20.6464), longitude = COALESCE(longitude, 106.0511), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Hung Yen' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Northern Vietnam', merged_from = 'Hà Nam, Nam Định, Ninh Bình',
  summary = 'Karst rivers of Trang An and Tam Coc, now with Tam Chuc pagoda and Nam Dinh’s churches.',
  summary_vi = 'Sông núi Tràng An, Tam Cốc, nay có thêm chùa Tam Chúc và nhà thờ Nam Định.',
  latitude = COALESCE(latitude, 20.2506), longitude = COALESCE(longitude, 105.9745), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Ninh Binh' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Central Vietnam', merged_from = NULL,
  summary = 'Long beaches like Sam Son, the Ho Dynasty Citadel and Pu Luong’s green valleys.',
  summary_vi = 'Biển Sầm Sơn, Thành nhà Hồ và thung lũng xanh Pù Luông.',
  latitude = COALESCE(latitude, 19.8067), longitude = COALESCE(longitude, 105.7852), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Thanh Hoa' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Central Vietnam', merged_from = NULL,
  summary = 'Ho Chi Minh’s home village, Cua Lo beach and forests in the west.',
  summary_vi = 'Quê Bác ở Kim Liên, biển Cửa Lò và núi rừng miền Tây xứ Nghệ.',
  latitude = COALESCE(latitude, 18.6796), longitude = COALESCE(longitude, 105.6813), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Nghe An' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Central Vietnam', merged_from = NULL,
  summary = 'Quiet beaches and historic sites, including Dong Loc and Nguyen Du’s home.',
  summary_vi = 'Biển vắng và di tích lịch sử như Ngã ba Đồng Lộc, khu lưu niệm Nguyễn Du.',
  latitude = COALESCE(latitude, 18.3428), longitude = COALESCE(longitude, 105.9057), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Ha Tinh' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Central Vietnam', merged_from = 'Quảng Bình, Quảng Trị',
  summary = 'Phong Nha’s great caves and Nhat Le beach, plus the wartime sites of the old DMZ.',
  summary_vi = 'Hang động Phong Nha, biển Nhật Lệ và các di tích chiến tranh vùng giới tuyến.',
  latitude = COALESCE(latitude, 17.4689), longitude = COALESCE(longitude, 106.6223), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Quang Tri' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Central Vietnam', merged_from = 'Kon Tum, Quảng Ngãi',
  summary = 'Ly Son volcanic island and the coast, now with Kon Tum’s highlands and Mang Den.',
  summary_vi = 'Đảo Lý Sơn và biển miền Trung, nay có thêm cao nguyên Kon Tum và Măng Đen.',
  latitude = COALESCE(latitude, 15.1205), longitude = COALESCE(longitude, 108.7923), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Quang Ngai' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Central Vietnam', merged_from = 'Bình Định, Gia Lai',
  summary = 'Central Highlands volcanoes and tea, now reaching the sea at Quy Nhon.',
  summary_vi = 'Núi lửa, đồi chè Tây Nguyên, nay vươn ra biển Quy Nhơn.',
  latitude = COALESCE(latitude, 13.782), longitude = COALESCE(longitude, 109.2197), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Gia Lai' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Central Vietnam', merged_from = 'Phú Yên, Đắk Lắk',
  summary = 'Coffee capital of the highlands, now with Phu Yen’s cliffs and beaches.',
  summary_vi = 'Thủ phủ cà phê Tây Nguyên, nay có thêm ghềnh đá, bãi biển Phú Yên.',
  latitude = COALESCE(latitude, 12.6667), longitude = COALESCE(longitude, 108.0378), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Dak Lak' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Central Vietnam', merged_from = 'Ninh Thuận, Khánh Hòa',
  summary = 'Nha Trang’s islands and beaches, now with Ninh Thuan’s dunes and Vinh Hy Bay.',
  summary_vi = 'Biển đảo Nha Trang, nay có thêm đồi cát và vịnh Vĩnh Hy của Ninh Thuận.',
  latitude = COALESCE(latitude, 12.2388), longitude = COALESCE(longitude, 109.1967), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Khanh Hoa' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Central Vietnam', merged_from = 'Đắk Nông, Bình Thuận, Lâm Đồng',
  summary = 'Da Lat’s pine hills and lakes, now with Mui Ne’s dunes and Dak Nong’s waterfalls.',
  summary_vi = 'Đà Lạt mộng mơ, nay có thêm đồi cát Mũi Né và thác nước Đắk Nông.',
  latitude = COALESCE(latitude, 11.94046), longitude = COALESCE(longitude, 108.4583), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Lam Dong' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Southern Vietnam', merged_from = 'Bình Phước, Đồng Nai',
  summary = 'Cat Tien forest and Tri An Lake, close to Ho Chi Minh City.',
  summary_vi = 'Rừng Cát Tiên và hồ Trị An, gần TP. Hồ Chí Minh.',
  latitude = COALESCE(latitude, 10.9574), longitude = COALESCE(longitude, 106.8427), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Dong Nai' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Southern Vietnam', merged_from = 'Long An, Tây Ninh',
  summary = 'Ba Den Mountain and the Cao Dai Holy See, now with Long An’s wetlands.',
  summary_vi = 'Núi Bà Đen, Toà Thánh Cao Đài, nay có thêm vùng ngập nước Long An.',
  latitude = COALESCE(latitude, 11.31), longitude = COALESCE(longitude, 106.0983), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Tay Ninh' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Southern Vietnam', merged_from = 'Bến Tre, Trà Vinh, Vĩnh Long',
  summary = 'River islands and orchards, coconut land of Ben Tre and Khmer pagodas of Tra Vinh.',
  summary_vi = 'Cù lao, vườn trái cây, xứ dừa Bến Tre và chùa Khmer Trà Vinh.',
  latitude = COALESCE(latitude, 10.2537), longitude = COALESCE(longitude, 105.9722), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Vinh Long' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Southern Vietnam', merged_from = 'Tiền Giang, Đồng Tháp',
  summary = 'Lotus fields and Tram Chim storks, now with My Tho and the Cai Be floating market.',
  summary_vi = 'Đồng sen và Tràm Chim, nay có thêm Mỹ Tho và chợ nổi Cái Bè.',
  latitude = COALESCE(latitude, 10.46), longitude = COALESCE(longitude, 105.6329), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Dong Thap' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Southern Vietnam', merged_from = 'Kiên Giang, An Giang',
  summary = 'Sam Mountain and Tra Su forest, now with Phu Quoc, Nam Du and Ha Tien.',
  summary_vi = 'Núi Sam, rừng tràm Trà Sư, nay có thêm Phú Quốc, Nam Du và Hà Tiên.',
  latitude = COALESCE(latitude, 10.3864), longitude = COALESCE(longitude, 105.4352), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'An Giang' AND country = 'Vietnam' AND custom_trip_id IS NULL;
UPDATE destinations SET admin_level = 'province', region = 'Southern Vietnam', merged_from = 'Bạc Liêu, Cà Mau',
  summary = 'The southern tip of Vietnam with mangroves, now with Bac Lieu’s wind farms.',
  summary_vi = 'Mũi đất cực Nam với rừng đước, nay có thêm cánh đồng điện gió Bạc Liêu.',
  latitude = COALESCE(latitude, 9.1769), longitude = COALESCE(longitude, 105.1524), time_zone = COALESCE(time_zone, 'Asia/Ho_Chi_Minh')
WHERE name = 'Ca Mau' AND country = 'Vietnam' AND custom_trip_id IS NULL;

-- The demo seed used an English name for this market; keep one row in Vietnamese.
UPDATE places SET name = 'Chợ Bến Thành' WHERE name = 'Ben Thanh Market';

INSERT INTO places (destination_id, name, category, address, summary, summary_vi, map_query)
SELECT d.id, p.name, p.category, p.address, p.summary, p.summary_vi, p.map_query
FROM destinations d
JOIN (
  SELECT 'Hanoi' AS destination_name, 'Hồ Hoàn Kiếm và đền Ngọc Sơn' AS name, 'Culture' AS category, 'Quận Hoàn Kiếm' AS address, 'The heart of Hanoi, with the red Huc Bridge leading to Ngoc Son Temple.' AS summary, 'Trái tim của Hà Nội, cầu Thê Húc đỏ dẫn vào đền Ngọc Sơn.' AS summary_vi, 'Hồ Hoàn Kiếm và đền Ngọc Sơn, Quận Hoàn Kiếm, Việt Nam' AS map_query
  UNION ALL SELECT 'Hanoi' AS destination_name, 'Phố cổ Hà Nội' AS name, 'Sightseeing' AS category, 'Quận Hoàn Kiếm' AS address, 'Old trade streets, tube houses and endless small food stalls.' AS summary, '36 phố phường với nhà ống, hàng quán và nhịp sống rất riêng.' AS summary_vi, 'Phố cổ Hà Nội, Quận Hoàn Kiếm, Việt Nam' AS map_query
  UNION ALL SELECT 'Hanoi' AS destination_name, 'Văn Miếu – Quốc Tử Giám' AS name, 'Culture' AS category, 'Quận Đống Đa' AS address, 'Vietnam’s first university, with stone steles of doctoral laureates.' AS summary, 'Trường đại học đầu tiên của Việt Nam, nơi lưu giữ bia tiến sĩ.' AS summary_vi, 'Văn Miếu – Quốc Tử Giám, Quận Đống Đa, Việt Nam' AS map_query
  UNION ALL SELECT 'Hanoi' AS destination_name, 'Lăng Chủ tịch Hồ Chí Minh' AS name, 'Culture' AS category, 'Quận Ba Đình' AS address, 'Ba Dinh Square, the mausoleum, One Pillar Pagoda and the Presidential Palace area.' AS summary, 'Quảng trường Ba Đình, lăng Bác, chùa Một Cột và khu Phủ Chủ tịch.' AS summary_vi, 'Lăng Chủ tịch Hồ Chí Minh, Quận Ba Đình, Việt Nam' AS map_query
  UNION ALL SELECT 'Hanoi' AS destination_name, 'Bảo tàng Dân tộc học Việt Nam' AS name, 'Culture' AS category, 'Quận Cầu Giấy' AS address, 'Life of the 54 ethnic groups, with full-size traditional houses outside.' AS summary, 'Đời sống 54 dân tộc, có cả khu nhà truyền thống ngoài trời.' AS summary_vi, 'Bảo tàng Dân tộc học Việt Nam, Quận Cầu Giấy, Việt Nam' AS map_query
  UNION ALL SELECT 'Hanoi' AS destination_name, 'Hồ Tây' AS name, 'Nature' AS category, 'Quận Tây Hồ' AS address, 'The largest lake in Hanoi, best at sunset by Tran Quoc Pagoda.' AS summary, 'Hồ lớn nhất Hà Nội, đẹp nhất lúc hoàng hôn bên chùa Trấn Quốc.' AS summary_vi, 'Hồ Tây, Quận Tây Hồ, Việt Nam' AS map_query
  UNION ALL SELECT 'Hanoi' AS destination_name, 'Phố Tạ Hiện' AS name, 'Food' AS category, 'Quận Hoàn Kiếm' AS address, 'Lively evening street for beer, snacks and people-watching.' AS summary, 'Phố bia, đồ nhắm và không khí sôi động về đêm.' AS summary_vi, 'Phố Tạ Hiện, Quận Hoàn Kiếm, Việt Nam' AS map_query
  UNION ALL SELECT 'Hai Phong' AS destination_name, 'Đảo Cát Bà' AS name, 'Nature' AS category, 'Huyện Cát Hải' AS address, 'Island with a national park, beaches and boat trips.' AS summary, 'Đảo lớn có vườn quốc gia, bãi tắm và tour thuyền.' AS summary_vi, 'Đảo Cát Bà, Huyện Cát Hải, Việt Nam' AS map_query
  UNION ALL SELECT 'Hai Phong' AS destination_name, 'Vịnh Lan Hạ' AS name, 'Nature' AS category, 'Huyện Cát Hải' AS address, 'Quiet limestone bay for kayaking and swimming.' AS summary, 'Vịnh đá vôi yên tĩnh, hợp chèo kayak và tắm biển.' AS summary_vi, 'Vịnh Lan Hạ, Huyện Cát Hải, Việt Nam' AS map_query
  UNION ALL SELECT 'Hai Phong' AS destination_name, 'Bãi biển Đồ Sơn' AS name, 'Beach' AS category, 'Quận Đồ Sơn' AS address, 'Classic seaside resort close to the city.' AS summary, 'Khu nghỉ biển lâu đời, gần trung tâm thành phố.' AS summary_vi, 'Bãi biển Đồ Sơn, Quận Đồ Sơn, Việt Nam' AS map_query
  UNION ALL SELECT 'Hai Phong' AS destination_name, 'Nhà hát Lớn Hải Phòng' AS name, 'Sightseeing' AS category, 'Quận Hồng Bàng' AS address, 'French-era opera house in the city centre.' AS summary, 'Nhà hát kiến trúc Pháp giữa trung tâm thành phố.' AS summary_vi, 'Nhà hát Lớn Hải Phòng, Quận Hồng Bàng, Việt Nam' AS map_query
  UNION ALL SELECT 'Hai Phong' AS destination_name, 'Khu di tích Côn Sơn – Kiếp Bạc' AS name, 'Culture' AS category, 'Chí Linh' AS address, 'Historic pagoda and temple complex linked to Nguyen Trai and Tran Hung Dao.' AS summary, 'Quần thể di tích gắn với Nguyễn Trãi và Hưng Đạo Đại Vương.' AS summary_vi, 'Khu di tích Côn Sơn – Kiếp Bạc, Chí Linh, Việt Nam' AS map_query
  UNION ALL SELECT 'Hai Phong' AS destination_name, 'Bánh đa cua Hải Phòng' AS name, 'Food' AS category, 'Hải Phòng' AS address, 'The city’s signature red noodle soup with field crab.' AS summary, 'Món bánh đa đỏ nấu riêu cua đồng, đặc sản số một của đất Cảng.' AS summary_vi, 'Bánh đa cua Hải Phòng, Hải Phòng, Việt Nam' AS map_query
  UNION ALL SELECT 'Hue' AS destination_name, 'Đại Nội Huế' AS name, 'Culture' AS category, 'TP. Huế' AS address, 'The Nguyen dynasty citadel and Forbidden City.' AS summary, 'Hoàng thành triều Nguyễn, di sản văn hoá thế giới.' AS summary_vi, 'Đại Nội Huế, TP. Huế, Việt Nam' AS map_query
  UNION ALL SELECT 'Hue' AS destination_name, 'Chùa Thiên Mụ' AS name, 'Culture' AS category, 'TP. Huế' AS address, 'Seven-storey pagoda tower above the Perfume River.' AS summary, 'Ngôi chùa cổ với tháp Phước Duyên bên bờ sông Hương.' AS summary_vi, 'Chùa Thiên Mụ, TP. Huế, Việt Nam' AS map_query
  UNION ALL SELECT 'Hue' AS destination_name, 'Lăng Khải Định' AS name, 'Culture' AS category, 'TP. Huế' AS address, 'Ornate royal tomb decorated with glass and porcelain mosaic.' AS summary, 'Lăng tẩm cầu kỳ, khảm sành sứ và thuỷ tinh rất công phu.' AS summary_vi, 'Lăng Khải Định, TP. Huế, Việt Nam' AS map_query
  UNION ALL SELECT 'Hue' AS destination_name, 'Lăng Tự Đức' AS name, 'Culture' AS category, 'TP. Huế' AS address, 'Peaceful tomb park with lakes and pavilions.' AS summary, 'Khu lăng thơ mộng với hồ sen và đình tạ.' AS summary_vi, 'Lăng Tự Đức, TP. Huế, Việt Nam' AS map_query
  UNION ALL SELECT 'Hue' AS destination_name, 'Sông Hương và cầu Trường Tiền' AS name, 'Sightseeing' AS category, 'TP. Huế' AS address, 'Evening dragon-boat rides with Hue folk songs.' AS summary, 'Đi thuyền rồng nghe ca Huế về đêm.' AS summary_vi, 'Sông Hương và cầu Trường Tiền, TP. Huế, Việt Nam' AS map_query
  UNION ALL SELECT 'Hue' AS destination_name, 'Biển Lăng Cô' AS name, 'Beach' AS category, 'Phú Lộc' AS address, 'Curved beach and lagoon at the foot of Hai Van Pass.' AS summary, 'Vịnh biển đẹp dưới chân đèo Hải Vân.' AS summary_vi, 'Biển Lăng Cô, Phú Lộc, Việt Nam' AS map_query
  UNION ALL SELECT 'Hue' AS destination_name, 'Chợ Đông Ba' AS name, 'Shopping' AS category, 'TP. Huế' AS address, 'Main market for Hue snacks, conical hats and sesame candy.' AS summary, 'Chợ lớn nhất Huế: món ăn vặt, nón lá, mè xửng.' AS summary_vi, 'Chợ Đông Ba, TP. Huế, Việt Nam' AS map_query
  UNION ALL SELECT 'Da Nang' AS destination_name, 'Cầu Rồng' AS name, 'Sightseeing' AS category, 'Quận Hải Châu' AS address, 'Dragon-shaped bridge that breathes fire on weekend nights.' AS summary, 'Cây cầu hình rồng phun lửa, phun nước tối cuối tuần.' AS summary_vi, 'Cầu Rồng, Quận Hải Châu, Việt Nam' AS map_query
  UNION ALL SELECT 'Da Nang' AS destination_name, 'Bà Nà Hills' AS name, 'Sightseeing' AS category, 'Huyện Hòa Vang' AS address, 'Cable car, French village and the Golden Bridge in the clouds.' AS summary, 'Cáp treo, làng Pháp và Cầu Vàng giữa mây.' AS summary_vi, 'Bà Nà Hills, Huyện Hòa Vang, Việt Nam' AS map_query
  UNION ALL SELECT 'Da Nang' AS destination_name, 'Bán đảo Sơn Trà' AS name, 'Nature' AS category, 'Quận Sơn Trà' AS address, 'Forest peninsula with Linh Ung Pagoda and sea views.' AS summary, 'Bán đảo rừng xanh, chùa Linh Ứng và view biển tuyệt đẹp.' AS summary_vi, 'Bán đảo Sơn Trà, Quận Sơn Trà, Việt Nam' AS map_query
  UNION ALL SELECT 'Da Nang' AS destination_name, 'Ngũ Hành Sơn' AS name, 'Nature' AS category, 'Quận Ngũ Hành Sơn' AS address, 'Marble mountains with caves and pagodas.' AS summary, 'Năm ngọn núi đá vôi với hang động và chùa chiền.' AS summary_vi, 'Ngũ Hành Sơn, Quận Ngũ Hành Sơn, Việt Nam' AS map_query
  UNION ALL SELECT 'Da Nang' AS destination_name, 'Biển Mỹ Khê' AS name, 'Beach' AS category, 'Quận Sơn Trà' AS address, 'Long sandy city beach for a morning swim.' AS summary, 'Bãi biển dài, cát mịn ngay trong thành phố.' AS summary_vi, 'Biển Mỹ Khê, Quận Sơn Trà, Việt Nam' AS map_query
  UNION ALL SELECT 'Da Nang' AS destination_name, 'Phố cổ Hội An' AS name, 'Culture' AS category, 'Hội An' AS address, 'Yellow houses, lanterns and the Japanese Covered Bridge.' AS summary, 'Phố đèn lồng, nhà vàng và chùa Cầu, di sản thế giới.' AS summary_vi, 'Phố cổ Hội An, Hội An, Việt Nam' AS map_query
  UNION ALL SELECT 'Da Nang' AS destination_name, 'Thánh địa Mỹ Sơn' AS name, 'Culture' AS category, 'Duy Xuyên' AS address, 'Ruined Cham temple towers in a jungle valley.' AS summary, 'Quần thể đền tháp Chăm Pa giữa thung lũng xanh.' AS summary_vi, 'Thánh địa Mỹ Sơn, Duy Xuyên, Việt Nam' AS map_query
  UNION ALL SELECT 'Da Nang' AS destination_name, 'Cù Lao Chàm' AS name, 'Beach' AS category, 'Hội An' AS address, 'Island day trip for snorkelling and seafood.' AS summary, 'Đảo hoang sơ, lặn ngắm san hô và ăn hải sản.' AS summary_vi, 'Cù Lao Chàm, Hội An, Việt Nam' AS map_query
  UNION ALL SELECT 'Can Tho' AS destination_name, 'Chợ nổi Cái Răng' AS name, 'Sightseeing' AS category, 'Quận Cái Răng' AS address, 'Busy floating market best visited at sunrise.' AS summary, 'Chợ trên sông, đi lúc bình minh là đông vui nhất.' AS summary_vi, 'Chợ nổi Cái Răng, Quận Cái Răng, Việt Nam' AS map_query
  UNION ALL SELECT 'Can Tho' AS destination_name, 'Bến Ninh Kiều' AS name, 'Sightseeing' AS category, 'Quận Ninh Kiều' AS address, 'Riverside promenade and night market.' AS summary, 'Bến sông thơ mộng và chợ đêm ven sông Hậu.' AS summary_vi, 'Bến Ninh Kiều, Quận Ninh Kiều, Việt Nam' AS map_query
  UNION ALL SELECT 'Can Tho' AS destination_name, 'Nhà cổ Bình Thủy' AS name, 'Culture' AS category, 'Quận Bình Thủy' AS address, 'A 19th-century house mixing Vietnamese and French styles.' AS summary, 'Ngôi nhà cổ thế kỷ 19 pha trộn kiến trúc Việt – Pháp.' AS summary_vi, 'Nhà cổ Bình Thủy, Quận Bình Thủy, Việt Nam' AS map_query
  UNION ALL SELECT 'Can Tho' AS destination_name, 'Thiền viện Trúc Lâm Phương Nam' AS name, 'Culture' AS category, 'Quận Phong Điền' AS address, 'Large, peaceful Zen monastery.' AS summary, 'Thiền viện lớn, yên tĩnh nhất miền Tây.' AS summary_vi, 'Thiền viện Trúc Lâm Phương Nam, Quận Phong Điền, Việt Nam' AS map_query
  UNION ALL SELECT 'Can Tho' AS destination_name, 'Chùa Dơi' AS name, 'Culture' AS category, 'Sóc Trăng' AS address, 'Khmer pagoda famous for its colony of fruit bats.' AS summary, 'Chùa Khmer nổi tiếng với đàn dơi quạ.' AS summary_vi, 'Chùa Dơi, Sóc Trăng, Việt Nam' AS map_query
  UNION ALL SELECT 'Can Tho' AS destination_name, 'Chùa Chén Kiểu' AS name, 'Culture' AS category, 'Sóc Trăng' AS address, 'Khmer pagoda decorated with broken porcelain.' AS summary, 'Chùa Khmer trang trí bằng mảnh chén đĩa.' AS summary_vi, 'Chùa Chén Kiểu, Sóc Trăng, Việt Nam' AS map_query
  UNION ALL SELECT 'Can Tho' AS destination_name, 'Chợ nổi Ngã Bảy' AS name, 'Sightseeing' AS category, 'Hậu Giang' AS address, 'Floating market where seven waterways meet.' AS summary, 'Chợ nổi nơi bảy ngả sông gặp nhau.' AS summary_vi, 'Chợ nổi Ngã Bảy, Hậu Giang, Việt Nam' AS map_query
  UNION ALL SELECT 'Ho Chi Minh City' AS destination_name, 'Chợ Bến Thành' AS name, 'Shopping' AS category, 'Quận 1' AS address, 'Historic central market for street food and souvenirs.' AS summary, 'Ngôi chợ biểu tượng của Sài Gòn, ăn vặt và mua quà.' AS summary_vi, 'Chợ Bến Thành, Quận 1, Việt Nam' AS map_query
  UNION ALL SELECT 'Ho Chi Minh City' AS destination_name, 'Nhà thờ Đức Bà và Bưu điện Thành phố' AS name, 'Culture' AS category, 'Quận 1' AS address, 'Red-brick cathedral beside the French colonial post office.' AS summary, 'Nhà thờ gạch đỏ và bưu điện kiến trúc Pháp.' AS summary_vi, 'Nhà thờ Đức Bà và Bưu điện Thành phố, Quận 1, Việt Nam' AS map_query
  UNION ALL SELECT 'Ho Chi Minh City' AS destination_name, 'Dinh Độc Lập' AS name, 'Culture' AS category, 'Quận 1' AS address, 'The former presidential palace, where the war ended in 1975.' AS summary, 'Nơi đánh dấu ngày thống nhất đất nước 30/4/1975.' AS summary_vi, 'Dinh Độc Lập, Quận 1, Việt Nam' AS map_query
  UNION ALL SELECT 'Ho Chi Minh City' AS destination_name, 'Bảo tàng Chứng tích Chiến tranh' AS name, 'Culture' AS category, 'Quận 3' AS address, 'Powerful museum on the Vietnam War.' AS summary, 'Bảo tàng về chiến tranh, rất đáng để đến một lần.' AS summary_vi, 'Bảo tàng Chứng tích Chiến tranh, Quận 3, Việt Nam' AS map_query
  UNION ALL SELECT 'Ho Chi Minh City' AS destination_name, 'Phố đi bộ Nguyễn Huệ' AS name, 'Sightseeing' AS category, 'Quận 1' AS address, 'Pedestrian boulevard that comes alive at night.' AS summary, 'Phố đi bộ sôi động về đêm, gần bờ sông Sài Gòn.' AS summary_vi, 'Phố đi bộ Nguyễn Huệ, Quận 1, Việt Nam' AS map_query
  UNION ALL SELECT 'Ho Chi Minh City' AS destination_name, 'Địa đạo Củ Chi' AS name, 'Culture' AS category, 'Củ Chi' AS address, 'Wartime tunnel network you can crawl through.' AS summary, 'Hệ thống địa đạo thời chiến, có thể chui thử.' AS summary_vi, 'Địa đạo Củ Chi, Củ Chi, Việt Nam' AS map_query
  UNION ALL SELECT 'Ho Chi Minh City' AS destination_name, 'Bãi Sau Vũng Tàu' AS name, 'Beach' AS category, 'Vũng Tàu' AS address, 'Long beach two hours from the city.' AS summary, 'Bãi biển dài, cách trung tâm khoảng hai giờ.' AS summary_vi, 'Bãi Sau Vũng Tàu, Vũng Tàu, Việt Nam' AS map_query
  UNION ALL SELECT 'Ho Chi Minh City' AS destination_name, 'Côn Đảo' AS name, 'Beach' AS category, 'Côn Đảo' AS address, 'Clear water, sea turtles and historic prison sites.' AS summary, 'Biển trong xanh, rùa biển và di tích nhà tù.' AS summary_vi, 'Côn Đảo, Côn Đảo, Việt Nam' AS map_query
  UNION ALL SELECT 'Tuyen Quang' AS destination_name, 'Cột cờ Lũng Cú' AS name, 'Sightseeing' AS category, 'Đồng Văn (Hà Giang cũ)' AS address, 'Flag tower at the northernmost tip of Vietnam.' AS summary, 'Cột cờ nơi địa đầu cực Bắc Tổ quốc.' AS summary_vi, 'Cột cờ Lũng Cú, Đồng Văn (Hà Giang cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Tuyen Quang' AS destination_name, 'Đèo Mã Pí Lèng và sông Nho Quế' AS name, 'Nature' AS category, 'Mèo Vạc (Hà Giang cũ)' AS address, 'Dramatic pass above the emerald Nho Que River.' AS summary, 'Đèo hùng vĩ nhìn xuống dòng Nho Quế xanh ngọc.' AS summary_vi, 'Đèo Mã Pí Lèng và sông Nho Quế, Mèo Vạc (Hà Giang cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Tuyen Quang' AS destination_name, 'Cao nguyên đá Đồng Văn' AS name, 'Nature' AS category, 'Đồng Văn (Hà Giang cũ)' AS address, 'UNESCO geopark of grey karst mountains.' AS summary, 'Công viên địa chất toàn cầu với núi đá tai mèo.' AS summary_vi, 'Cao nguyên đá Đồng Văn, Đồng Văn (Hà Giang cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Tuyen Quang' AS destination_name, 'Phố cổ Đồng Văn' AS name, 'Culture' AS category, 'Đồng Văn (Hà Giang cũ)' AS address, 'Old market town with stone houses and a Sunday market.' AS summary, 'Phố cổ nhà trình tường, chợ phiên sáng Chủ nhật.' AS summary_vi, 'Phố cổ Đồng Văn, Đồng Văn (Hà Giang cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Tuyen Quang' AS destination_name, 'Dinh thự họ Vương' AS name, 'Culture' AS category, 'Đồng Văn (Hà Giang cũ)' AS address, 'Hmong king’s palace in Sa Phin valley.' AS summary, 'Dinh thự vua Mèo ở thung lũng Sà Phìn.' AS summary_vi, 'Dinh thự họ Vương, Đồng Văn (Hà Giang cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Tuyen Quang' AS destination_name, 'Khu di tích Tân Trào' AS name, 'Culture' AS category, 'Sơn Dương' AS address, 'Revolutionary base with Tan Trao communal house and Lan Lua hut.' AS summary, 'Thủ đô kháng chiến với đình Tân Trào, lán Nà Lừa.' AS summary_vi, 'Khu di tích Tân Trào, Sơn Dương, Việt Nam' AS map_query
  UNION ALL SELECT 'Tuyen Quang' AS destination_name, 'Hồ Na Hang' AS name, 'Nature' AS category, 'Na Hang' AS address, 'Mountain lake for boat trips among limestone peaks.' AS summary, 'Hồ thuỷ điện giữa núi đá, đi thuyền rất đẹp.' AS summary_vi, 'Hồ Na Hang, Na Hang, Việt Nam' AS map_query
  UNION ALL SELECT 'Cao Bang' AS destination_name, 'Thác Bản Giốc' AS name, 'Nature' AS category, 'Trùng Khánh' AS address, 'Huge multi-tier waterfall on the border.' AS summary, 'Thác nước hùng vĩ bậc nhất Đông Nam Á.' AS summary_vi, 'Thác Bản Giốc, Trùng Khánh, Việt Nam' AS map_query
  UNION ALL SELECT 'Cao Bang' AS destination_name, 'Động Ngườm Ngao' AS name, 'Nature' AS category, 'Trùng Khánh' AS address, 'Limestone cave near Ban Gioc.' AS summary, 'Hang động thạch nhũ gần thác Bản Giốc.' AS summary_vi, 'Động Ngườm Ngao, Trùng Khánh, Việt Nam' AS map_query
  UNION ALL SELECT 'Cao Bang' AS destination_name, 'Khu di tích Pác Bó' AS name, 'Culture' AS category, 'Hà Quảng' AS address, 'Cave and Lenin Stream where Ho Chi Minh lived in 1941.' AS summary, 'Hang Cốc Bó, suối Lê-nin nơi Bác Hồ về nước năm 1941.' AS summary_vi, 'Khu di tích Pác Bó, Hà Quảng, Việt Nam' AS map_query
  UNION ALL SELECT 'Cao Bang' AS destination_name, 'Hồ Thang Hen' AS name, 'Nature' AS category, 'Trà Lĩnh' AS address, 'Chain of mountain lakes.' AS summary, 'Chuỗi hồ trên núi, nước xanh biếc.' AS summary_vi, 'Hồ Thang Hen, Trà Lĩnh, Việt Nam' AS map_query
  UNION ALL SELECT 'Cao Bang' AS destination_name, 'Chùa Phật Tích Trúc Lâm Bản Giốc' AS name, 'Culture' AS category, 'Trùng Khánh' AS address, 'Hillside pagoda overlooking the waterfall.' AS summary, 'Ngôi chùa trên đồi nhìn xuống thác Bản Giốc.' AS summary_vi, 'Chùa Phật Tích Trúc Lâm Bản Giốc, Trùng Khánh, Việt Nam' AS map_query
  UNION ALL SELECT 'Cao Bang' AS destination_name, 'Đèo Mã Phục' AS name, 'Nature' AS category, 'Trà Lĩnh' AS address, 'Winding pass with views over the valley.' AS summary, 'Đèo uốn lượn, ngắm toàn cảnh thung lũng.' AS summary_vi, 'Đèo Mã Phục, Trà Lĩnh, Việt Nam' AS map_query
  UNION ALL SELECT 'Lai Chau' AS destination_name, 'Đèo Ô Quy Hồ' AS name, 'Nature' AS category, 'Tam Đường' AS address, 'One of the four great passes, often above the clouds.' AS summary, 'Một trong “tứ đại đỉnh đèo”, nhiều hôm ở trên mây.' AS summary_vi, 'Đèo Ô Quy Hồ, Tam Đường, Việt Nam' AS map_query
  UNION ALL SELECT 'Lai Chau' AS destination_name, 'Cầu kính Rồng Mây' AS name, 'Sightseeing' AS category, 'Tam Đường' AS address, 'Glass skywalk high above the pass.' AS summary, 'Cầu kính trên đỉnh đèo, ngắm núi rừng Tây Bắc.' AS summary_vi, 'Cầu kính Rồng Mây, Tam Đường, Việt Nam' AS map_query
  UNION ALL SELECT 'Lai Chau' AS destination_name, 'Bản Sin Suối Hồ' AS name, 'Culture' AS category, 'Phong Thổ' AS address, 'Hmong village with community homestays.' AS summary, 'Bản người Mông làm du lịch cộng đồng.' AS summary_vi, 'Bản Sin Suối Hồ, Phong Thổ, Việt Nam' AS map_query
  UNION ALL SELECT 'Lai Chau' AS destination_name, 'Thác Tác Tình' AS name, 'Nature' AS category, 'Tam Đường' AS address, 'Waterfall in the forest near Lai Chau town.' AS summary, 'Thác nước giữa rừng, gần trung tâm tỉnh.' AS summary_vi, 'Thác Tác Tình, Tam Đường, Việt Nam' AS map_query
  UNION ALL SELECT 'Lai Chau' AS destination_name, 'Cao nguyên Sìn Hồ' AS name, 'Nature' AS category, 'Sìn Hồ' AS address, 'Misty plateau with terraced fields.' AS summary, 'Cao nguyên mờ sương, ruộng bậc thang.' AS summary_vi, 'Cao nguyên Sìn Hồ, Sìn Hồ, Việt Nam' AS map_query
  UNION ALL SELECT 'Lai Chau' AS destination_name, 'Đồi chè Tam Đường' AS name, 'Nature' AS category, 'Tam Đường' AS address, 'Rolling tea hills at the foot of the mountains.' AS summary, 'Đồi chè xanh mướt dưới chân núi.' AS summary_vi, 'Đồi chè Tam Đường, Tam Đường, Việt Nam' AS map_query
  UNION ALL SELECT 'Lao Cai' AS destination_name, 'Thị xã Sa Pa' AS name, 'Sightseeing' AS category, 'Sa Pa' AS address, 'Cool mountain town for trekking through terraced valleys.' AS summary, 'Thị trấn mờ sương, trekking qua thung lũng ruộng bậc thang.' AS summary_vi, 'Thị xã Sa Pa, Sa Pa, Việt Nam' AS map_query
  UNION ALL SELECT 'Lao Cai' AS destination_name, 'Đỉnh Fansipan' AS name, 'Nature' AS category, 'Sa Pa' AS address, '“Roof of Indochina”, by cable car or a two-day hike.' AS summary, '“Nóc nhà Đông Dương”, đi cáp treo hoặc leo bộ.' AS summary_vi, 'Đỉnh Fansipan, Sa Pa, Việt Nam' AS map_query
  UNION ALL SELECT 'Lao Cai' AS destination_name, 'Bản Cát Cát' AS name, 'Culture' AS category, 'Sa Pa' AS address, 'Hmong village with a waterfall, a short walk from town.' AS summary, 'Bản người Mông có thác nước, đi bộ từ trung tâm.' AS summary_vi, 'Bản Cát Cát, Sa Pa, Việt Nam' AS map_query
  UNION ALL SELECT 'Lao Cai' AS destination_name, 'Chợ phiên Bắc Hà' AS name, 'Shopping' AS category, 'Bắc Hà' AS address, 'Colourful Sunday market of the Flower Hmong.' AS summary, 'Chợ phiên Chủ nhật rực rỡ sắc màu của người Mông Hoa.' AS summary_vi, 'Chợ phiên Bắc Hà, Bắc Hà, Việt Nam' AS map_query
  UNION ALL SELECT 'Lao Cai' AS destination_name, 'Ruộng bậc thang Mù Cang Chải' AS name, 'Nature' AS category, 'Mù Cang Chải (Yên Bái cũ)' AS address, 'Famous terraces, golden in September.' AS summary, 'Ruộng bậc thang vàng óng mùa lúa chín tháng 9.' AS summary_vi, 'Ruộng bậc thang Mù Cang Chải, Mù Cang Chải (Yên Bái cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Lao Cai' AS destination_name, 'Đèo Khau Phạ' AS name, 'Nature' AS category, 'Mù Cang Chải (Yên Bái cũ)' AS address, 'High pass known for paragliding.' AS summary, 'Đèo cao, nổi tiếng với dù lượn mùa lúa chín.' AS summary_vi, 'Đèo Khau Phạ, Mù Cang Chải (Yên Bái cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Lao Cai' AS destination_name, 'Hồ Thác Bà' AS name, 'Nature' AS category, 'Yên Bình (Yên Bái cũ)' AS address, 'Large lake with hundreds of islands.' AS summary, 'Hồ lớn với hàng trăm đảo nhỏ.' AS summary_vi, 'Hồ Thác Bà, Yên Bình (Yên Bái cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Thai Nguyen' AS destination_name, 'Hồ Núi Cốc' AS name, 'Nature' AS category, 'Đại Từ' AS address, 'Lake with a well-known love legend.' AS summary, 'Hồ nước gắn với truyền thuyết chàng Cốc, nàng Công.' AS summary_vi, 'Hồ Núi Cốc, Đại Từ, Việt Nam' AS map_query
  UNION ALL SELECT 'Thai Nguyen' AS destination_name, 'Đồi chè Tân Cương' AS name, 'Nature' AS category, 'TP. Thái Nguyên' AS address, 'Tea hills producing Vietnam’s most famous green tea.' AS summary, 'Vùng chè ngon nổi tiếng cả nước.' AS summary_vi, 'Đồi chè Tân Cương, TP. Thái Nguyên, Việt Nam' AS map_query
  UNION ALL SELECT 'Thai Nguyen' AS destination_name, 'Bảo tàng Văn hóa các dân tộc Việt Nam' AS name, 'Culture' AS category, 'TP. Thái Nguyên' AS address, 'Large museum of ethnic cultures.' AS summary, 'Bảo tàng lớn về văn hoá các dân tộc.' AS summary_vi, 'Bảo tàng Văn hóa các dân tộc Việt Nam, TP. Thái Nguyên, Việt Nam' AS map_query
  UNION ALL SELECT 'Thai Nguyen' AS destination_name, 'ATK Định Hóa' AS name, 'Culture' AS category, 'Định Hóa' AS address, 'Wartime revolutionary base in the forest.' AS summary, 'Căn cứ địa cách mạng thời kháng chiến.' AS summary_vi, 'ATK Định Hóa, Định Hóa, Việt Nam' AS map_query
  UNION ALL SELECT 'Thai Nguyen' AS destination_name, 'Hồ Ba Bể' AS name, 'Nature' AS category, 'Ba Bể (Bắc Kạn cũ)' AS address, 'Natural mountain lake for boat trips and homestays.' AS summary, 'Hồ tự nhiên trên núi, đi thuyền và ở homestay.' AS summary_vi, 'Hồ Ba Bể, Ba Bể (Bắc Kạn cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Thai Nguyen' AS destination_name, 'Động Puông' AS name, 'Nature' AS category, 'Ba Bể (Bắc Kạn cũ)' AS address, 'River cave you pass through by boat.' AS summary, 'Hang động đi thuyền xuyên qua núi.' AS summary_vi, 'Động Puông, Ba Bể (Bắc Kạn cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Dien Bien' AS destination_name, 'Đồi A1' AS name, 'Culture' AS category, 'TP. Điện Biên Phủ' AS address, 'Hill fortress from the 1954 battle.' AS summary, 'Cứ điểm then chốt trong chiến dịch 1954.' AS summary_vi, 'Đồi A1, TP. Điện Biên Phủ, Việt Nam' AS map_query
  UNION ALL SELECT 'Dien Bien' AS destination_name, 'Hầm Đờ Cát' AS name, 'Culture' AS category, 'TP. Điện Biên Phủ' AS address, 'Bunker of the French commander.' AS summary, 'Hầm chỉ huy của tướng De Castries.' AS summary_vi, 'Hầm Đờ Cát, TP. Điện Biên Phủ, Việt Nam' AS map_query
  UNION ALL SELECT 'Dien Bien' AS destination_name, 'Bảo tàng Chiến thắng lịch sử Điện Biên Phủ' AS name, 'Culture' AS category, 'TP. Điện Biên Phủ' AS address, 'Museum and panorama of the battle.' AS summary, 'Bảo tàng và tranh panorama về chiến dịch.' AS summary_vi, 'Bảo tàng Chiến thắng lịch sử Điện Biên Phủ, TP. Điện Biên Phủ, Việt Nam' AS map_query
  UNION ALL SELECT 'Dien Bien' AS destination_name, 'Tượng đài Chiến thắng Điện Biên Phủ' AS name, 'Culture' AS category, 'TP. Điện Biên Phủ' AS address, 'Large monument on D1 hill.' AS summary, 'Tượng đài lớn trên đồi D1.' AS summary_vi, 'Tượng đài Chiến thắng Điện Biên Phủ, TP. Điện Biên Phủ, Việt Nam' AS map_query
  UNION ALL SELECT 'Dien Bien' AS destination_name, 'Cánh đồng Mường Thanh' AS name, 'Nature' AS category, 'Điện Biên' AS address, 'Wide rice valley around the city.' AS summary, 'Cánh đồng lớn nhất Tây Bắc.' AS summary_vi, 'Cánh đồng Mường Thanh, Điện Biên, Việt Nam' AS map_query
  UNION ALL SELECT 'Dien Bien' AS destination_name, 'Đèo Pha Đin' AS name, 'Nature' AS category, 'Tuần Giáo' AS address, 'Historic mountain pass.' AS summary, 'Một trong “tứ đại đỉnh đèo” Tây Bắc.' AS summary_vi, 'Đèo Pha Đin, Tuần Giáo, Việt Nam' AS map_query
  UNION ALL SELECT 'Lang Son' AS destination_name, 'Động Tam Thanh' AS name, 'Nature' AS category, 'TP. Lạng Sơn' AS address, 'Cave pagoda in the city.' AS summary, 'Hang động có chùa, ngay trong thành phố.' AS summary_vi, 'Động Tam Thanh, TP. Lạng Sơn, Việt Nam' AS map_query
  UNION ALL SELECT 'Lang Son' AS destination_name, 'Núi Mẫu Sơn' AS name, 'Nature' AS category, 'Lộc Bình' AS address, 'Cool mountain, sometimes with frost in winter.' AS summary, 'Núi cao mát mẻ, mùa đông có khi có băng tuyết.' AS summary_vi, 'Núi Mẫu Sơn, Lộc Bình, Việt Nam' AS map_query
  UNION ALL SELECT 'Lang Son' AS destination_name, 'Chợ Đông Kinh' AS name, 'Shopping' AS category, 'TP. Lạng Sơn' AS address, 'Border market for goods and local food.' AS summary, 'Chợ biên giới sầm uất.' AS summary_vi, 'Chợ Đông Kinh, TP. Lạng Sơn, Việt Nam' AS map_query
  UNION ALL SELECT 'Lang Son' AS destination_name, 'Ải Chi Lăng' AS name, 'Culture' AS category, 'Chi Lăng' AS address, 'Historic pass of famous battles.' AS summary, 'Cửa ải gắn với nhiều trận đánh lịch sử.' AS summary_vi, 'Ải Chi Lăng, Chi Lăng, Việt Nam' AS map_query
  UNION ALL SELECT 'Lang Son' AS destination_name, 'Thung lũng Bắc Sơn' AS name, 'Nature' AS category, 'Bắc Sơn' AS address, 'Valley of golden rice seen from Na Lay peak.' AS summary, 'Thung lũng lúa vàng nhìn từ đỉnh Nà Lay.' AS summary_vi, 'Thung lũng Bắc Sơn, Bắc Sơn, Việt Nam' AS map_query
  UNION ALL SELECT 'Lang Son' AS destination_name, 'Vịt quay Lạng Sơn' AS name, 'Food' AS category, 'Lạng Sơn' AS address, 'Roast duck with mac mat leaves.' AS summary, 'Vịt quay lá mắc mật, đặc sản xứ Lạng.' AS summary_vi, 'Vịt quay Lạng Sơn, Lạng Sơn, Việt Nam' AS map_query
  UNION ALL SELECT 'Son La' AS destination_name, 'Cao nguyên Mộc Châu' AS name, 'Nature' AS category, 'Mộc Châu' AS address, 'Plateau of farms, flowers and cool air.' AS summary, 'Cao nguyên mát mẻ, mùa nào cũng có hoa.' AS summary_vi, 'Cao nguyên Mộc Châu, Mộc Châu, Việt Nam' AS map_query
  UNION ALL SELECT 'Son La' AS destination_name, 'Đồi chè trái tim' AS name, 'Nature' AS category, 'Mộc Châu' AS address, 'Heart-shaped tea hill.' AS summary, 'Đồi chè hình trái tim nổi tiếng.' AS summary_vi, 'Đồi chè trái tim, Mộc Châu, Việt Nam' AS map_query
  UNION ALL SELECT 'Son La' AS destination_name, 'Thác Dải Yếm' AS name, 'Nature' AS category, 'Mộc Châu' AS address, 'Wide waterfall in the forest.' AS summary, 'Thác nước mềm mại như dải yếm.' AS summary_vi, 'Thác Dải Yếm, Mộc Châu, Việt Nam' AS map_query
  UNION ALL SELECT 'Son La' AS destination_name, 'Rừng thông Bản Áng' AS name, 'Nature' AS category, 'Mộc Châu' AS address, 'Pine forest by a lake.' AS summary, 'Rừng thông bên hồ, hợp cắm trại.' AS summary_vi, 'Rừng thông Bản Áng, Mộc Châu, Việt Nam' AS map_query
  UNION ALL SELECT 'Son La' AS destination_name, 'Sống lưng khủng long Tà Xùa' AS name, 'Nature' AS category, 'Bắc Yên' AS address, 'Ridge above a sea of clouds.' AS summary, 'Sống núi trên biển mây Tà Xùa.' AS summary_vi, 'Sống lưng khủng long Tà Xùa, Bắc Yên, Việt Nam' AS map_query
  UNION ALL SELECT 'Son La' AS destination_name, 'Nhà tù Sơn La' AS name, 'Culture' AS category, 'TP. Sơn La' AS address, 'French colonial prison museum.' AS summary, 'Di tích nhà tù thời Pháp.' AS summary_vi, 'Nhà tù Sơn La, TP. Sơn La, Việt Nam' AS map_query
  UNION ALL SELECT 'Phu Tho' AS destination_name, 'Đền Hùng' AS name, 'Culture' AS category, 'Việt Trì' AS address, 'Temples of the founding Hung Kings.' AS summary, 'Nơi thờ các Vua Hùng, cội nguồn dân tộc.' AS summary_vi, 'Đền Hùng, Việt Trì, Việt Nam' AS map_query
  UNION ALL SELECT 'Phu Tho' AS destination_name, 'Thung lũng Mai Châu' AS name, 'Nature' AS category, 'Mai Châu (Hòa Bình cũ)' AS address, 'Thai stilt-house villages among rice fields.' AS summary, 'Bản người Thái với nhà sàn giữa đồng lúa.' AS summary_vi, 'Thung lũng Mai Châu, Mai Châu (Hòa Bình cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Phu Tho' AS destination_name, 'Hồ Hòa Bình' AS name, 'Nature' AS category, 'Hòa Bình (Hòa Bình cũ)' AS address, 'Reservoir among mountains, with boat trips.' AS summary, 'Hồ thuỷ điện giữa núi, đi thuyền ngắm cảnh.' AS summary_vi, 'Hồ Hòa Bình, Hòa Bình (Hòa Bình cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Phu Tho' AS destination_name, 'Thị trấn Tam Đảo' AS name, 'Sightseeing' AS category, 'Tam Đảo (Vĩnh Phúc cũ)' AS address, 'Misty hill station close to Hanoi.' AS summary, 'Thị trấn mờ sương, gần Hà Nội.' AS summary_vi, 'Thị trấn Tam Đảo, Tam Đảo (Vĩnh Phúc cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Phu Tho' AS destination_name, 'Thiền viện Trúc Lâm Tây Thiên' AS name, 'Culture' AS category, 'Tam Đảo (Vĩnh Phúc cũ)' AS address, 'Zen monastery on the mountainside.' AS summary, 'Thiền viện trên sườn núi Tam Đảo.' AS summary_vi, 'Thiền viện Trúc Lâm Tây Thiên, Tam Đảo (Vĩnh Phúc cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Phu Tho' AS destination_name, 'Vườn quốc gia Xuân Sơn' AS name, 'Nature' AS category, 'Tân Sơn' AS address, 'Forest with caves and waterfalls.' AS summary, 'Rừng nguyên sinh, hang động và thác nước.' AS summary_vi, 'Vườn quốc gia Xuân Sơn, Tân Sơn, Việt Nam' AS map_query
  UNION ALL SELECT 'Bac Ninh' AS destination_name, 'Chùa Dâu' AS name, 'Culture' AS category, 'Thuận Thành' AS address, 'One of Vietnam’s oldest Buddhist centres.' AS summary, 'Một trong những trung tâm Phật giáo cổ nhất Việt Nam.' AS summary_vi, 'Chùa Dâu, Thuận Thành, Việt Nam' AS map_query
  UNION ALL SELECT 'Bac Ninh' AS destination_name, 'Chùa Bút Tháp' AS name, 'Culture' AS category, 'Thuận Thành' AS address, 'Pagoda with remarkable wooden carvings.' AS summary, 'Chùa cổ với tượng Phật nghìn mắt nghìn tay.' AS summary_vi, 'Chùa Bút Tháp, Thuận Thành, Việt Nam' AS map_query
  UNION ALL SELECT 'Bac Ninh' AS destination_name, 'Đền Đô' AS name, 'Culture' AS category, 'Từ Sơn' AS address, 'Temple of the eight Ly kings.' AS summary, 'Nơi thờ tám vị vua nhà Lý.' AS summary_vi, 'Đền Đô, Từ Sơn, Việt Nam' AS map_query
  UNION ALL SELECT 'Bac Ninh' AS destination_name, 'Làng tranh Đông Hồ' AS name, 'Culture' AS category, 'Thuận Thành' AS address, 'Village of traditional woodblock prints.' AS summary, 'Làng nghề tranh dân gian Đông Hồ.' AS summary_vi, 'Làng tranh Đông Hồ, Thuận Thành, Việt Nam' AS map_query
  UNION ALL SELECT 'Bac Ninh' AS destination_name, 'Chùa Vĩnh Nghiêm' AS name, 'Culture' AS category, 'Yên Dũng (Bắc Giang cũ)' AS address, 'Pagoda keeping Buddhist woodblocks.' AS summary, 'Chùa lưu giữ mộc bản kinh Phật.' AS summary_vi, 'Chùa Vĩnh Nghiêm, Yên Dũng (Bắc Giang cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Bac Ninh' AS destination_name, 'Tây Yên Tử' AS name, 'Culture' AS category, 'Sơn Động (Bắc Giang cũ)' AS address, 'Pilgrimage site on the western side of Yen Tu.' AS summary, 'Khu tâm linh phía tây dãy Yên Tử.' AS summary_vi, 'Tây Yên Tử, Sơn Động (Bắc Giang cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Quang Ninh' AS destination_name, 'Vịnh Hạ Long' AS name, 'Nature' AS category, 'TP. Hạ Long' AS address, 'World-famous bay of limestone islands.' AS summary, 'Kỳ quan thiên nhiên với hàng nghìn đảo đá.' AS summary_vi, 'Vịnh Hạ Long, TP. Hạ Long, Việt Nam' AS map_query
  UNION ALL SELECT 'Quang Ninh' AS destination_name, 'Hang Sửng Sốt' AS name, 'Nature' AS category, 'Vịnh Hạ Long' AS address, 'Large cave inside the bay.' AS summary, 'Hang động lớn và đẹp nhất vịnh Hạ Long.' AS summary_vi, 'Hang Sửng Sốt, Vịnh Hạ Long, Việt Nam' AS map_query
  UNION ALL SELECT 'Quang Ninh' AS destination_name, 'Khu di tích Yên Tử' AS name, 'Culture' AS category, 'Uông Bí' AS address, 'Sacred mountain of Truc Lam Zen.' AS summary, 'Non thiêng của thiền phái Trúc Lâm.' AS summary_vi, 'Khu di tích Yên Tử, Uông Bí, Việt Nam' AS map_query
  UNION ALL SELECT 'Quang Ninh' AS destination_name, 'Đảo Cô Tô' AS name, 'Beach' AS category, 'Cô Tô' AS address, 'Island with clear water and quiet beaches.' AS summary, 'Đảo xa với biển trong và bãi cát vắng.' AS summary_vi, 'Đảo Cô Tô, Cô Tô, Việt Nam' AS map_query
  UNION ALL SELECT 'Quang Ninh' AS destination_name, 'Đảo Quan Lạn' AS name, 'Beach' AS category, 'Vân Đồn' AS address, 'Long white beaches in Bai Tu Long Bay.' AS summary, 'Bãi cát trắng dài trong vịnh Bái Tử Long.' AS summary_vi, 'Đảo Quan Lạn, Vân Đồn, Việt Nam' AS map_query
  UNION ALL SELECT 'Quang Ninh' AS destination_name, 'Bãi Cháy' AS name, 'Sightseeing' AS category, 'TP. Hạ Long' AS address, 'Resort area with the cable car and night market.' AS summary, 'Khu du lịch có cáp treo, vòng quay và chợ đêm.' AS summary_vi, 'Bãi Cháy, TP. Hạ Long, Việt Nam' AS map_query
  UNION ALL SELECT 'Hung Yen' AS destination_name, 'Phố Hiến' AS name, 'Culture' AS category, 'TP. Hưng Yên' AS address, 'Old trading port with temples and assembly halls.' AS summary, 'Thương cảng xưa với đền, chùa, hội quán.' AS summary_vi, 'Phố Hiến, TP. Hưng Yên, Việt Nam' AS map_query
  UNION ALL SELECT 'Hung Yen' AS destination_name, 'Đền Chử Đồng Tử' AS name, 'Culture' AS category, 'Khoái Châu' AS address, 'Temple of a beloved folk legend.' AS summary, 'Đền thờ Chử Đồng Tử – Tiên Dung.' AS summary_vi, 'Đền Chử Đồng Tử, Khoái Châu, Việt Nam' AS map_query
  UNION ALL SELECT 'Hung Yen' AS destination_name, 'Văn miếu Xích Đằng' AS name, 'Culture' AS category, 'TP. Hưng Yên' AS address, 'Old Confucian temple.' AS summary, 'Văn miếu cổ của trấn Sơn Nam.' AS summary_vi, 'Văn miếu Xích Đằng, TP. Hưng Yên, Việt Nam' AS map_query
  UNION ALL SELECT 'Hung Yen' AS destination_name, 'Chùa Keo' AS name, 'Culture' AS category, 'Vũ Thư (Thái Bình cũ)' AS address, 'Wooden pagoda with a famous bell tower.' AS summary, 'Chùa gỗ cổ với gác chuông nổi tiếng.' AS summary_vi, 'Chùa Keo, Vũ Thư (Thái Bình cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Hung Yen' AS destination_name, 'Đền Trần Thái Bình' AS name, 'Culture' AS category, 'Hưng Hà (Thái Bình cũ)' AS address, 'Homeland temple of the Tran kings.' AS summary, 'Nơi phát tích vương triều Trần.' AS summary_vi, 'Đền Trần Thái Bình, Hưng Hà (Thái Bình cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Hung Yen' AS destination_name, 'Biển Đồng Châu' AS name, 'Beach' AS category, 'Tiền Hải (Thái Bình cũ)' AS address, 'Quiet beach with pine trees.' AS summary, 'Bãi biển yên bình với rừng phi lao.' AS summary_vi, 'Biển Đồng Châu, Tiền Hải (Thái Bình cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Ninh Binh' AS destination_name, 'Tràng An' AS name, 'Nature' AS category, 'Hoa Lư' AS address, 'Boat trip through caves and limestone peaks.' AS summary, 'Đi thuyền xuyên hang giữa núi đá, di sản thế giới.' AS summary_vi, 'Tràng An, Hoa Lư, Việt Nam' AS map_query
  UNION ALL SELECT 'Ninh Binh' AS destination_name, 'Tam Cốc – Bích Động' AS name, 'Nature' AS category, 'Hoa Lư' AS address, 'Rice fields and river between karst peaks.' AS summary, 'Sông nước, đồng lúa giữa núi đá vôi.' AS summary_vi, 'Tam Cốc – Bích Động, Hoa Lư, Việt Nam' AS map_query
  UNION ALL SELECT 'Ninh Binh' AS destination_name, 'Hang Múa' AS name, 'Nature' AS category, 'Hoa Lư' AS address, 'Stair climb to a view over Tam Coc.' AS summary, 'Leo bậc đá ngắm toàn cảnh Tam Cốc.' AS summary_vi, 'Hang Múa, Hoa Lư, Việt Nam' AS map_query
  UNION ALL SELECT 'Ninh Binh' AS destination_name, 'Cố đô Hoa Lư' AS name, 'Culture' AS category, 'Hoa Lư' AS address, 'First capital of independent Dai Viet.' AS summary, 'Kinh đô đầu tiên của nhà nước Đại Cồ Việt.' AS summary_vi, 'Cố đô Hoa Lư, Hoa Lư, Việt Nam' AS map_query
  UNION ALL SELECT 'Ninh Binh' AS destination_name, 'Chùa Bái Đính' AS name, 'Culture' AS category, 'Gia Viễn' AS address, 'Huge temple complex on a hillside.' AS summary, 'Quần thể chùa lớn trên sườn núi.' AS summary_vi, 'Chùa Bái Đính, Gia Viễn, Việt Nam' AS map_query
  UNION ALL SELECT 'Ninh Binh' AS destination_name, 'Nhà thờ đá Phát Diệm' AS name, 'Culture' AS category, 'Kim Sơn' AS address, 'Stone cathedral in Vietnamese style.' AS summary, 'Nhà thờ đá mang kiến trúc đình chùa Việt.' AS summary_vi, 'Nhà thờ đá Phát Diệm, Kim Sơn, Việt Nam' AS map_query
  UNION ALL SELECT 'Ninh Binh' AS destination_name, 'Chùa Tam Chúc' AS name, 'Culture' AS category, 'Kim Bảng (Hà Nam cũ)' AS address, 'Lakeside pagoda complex among karst hills.' AS summary, 'Quần thể chùa bên hồ, giữa núi đá.' AS summary_vi, 'Chùa Tam Chúc, Kim Bảng (Hà Nam cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Ninh Binh' AS destination_name, 'Nhà thờ đổ Hải Lý' AS name, 'Sightseeing' AS category, 'Hải Hậu (Nam Định cũ)' AS address, 'Ruined church standing in the sea.' AS summary, 'Nhà thờ đổ nát hướng ra biển.' AS summary_vi, 'Nhà thờ đổ Hải Lý, Hải Hậu (Nam Định cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Thanh Hoa' AS destination_name, 'Biển Sầm Sơn' AS name, 'Beach' AS category, 'Sầm Sơn' AS address, 'Busy summer beach with seafood.' AS summary, 'Bãi biển đông vui mùa hè, nhiều hải sản.' AS summary_vi, 'Biển Sầm Sơn, Sầm Sơn, Việt Nam' AS map_query
  UNION ALL SELECT 'Thanh Hoa' AS destination_name, 'Thành nhà Hồ' AS name, 'Culture' AS category, 'Vĩnh Lộc' AS address, 'Stone citadel, a World Heritage site.' AS summary, 'Toà thành đá, di sản văn hoá thế giới.' AS summary_vi, 'Thành nhà Hồ, Vĩnh Lộc, Việt Nam' AS map_query
  UNION ALL SELECT 'Thanh Hoa' AS destination_name, 'Pù Luông' AS name, 'Nature' AS category, 'Bá Thước' AS address, 'Rice terraces and stilt-house homestays.' AS summary, 'Ruộng bậc thang và homestay nhà sàn.' AS summary_vi, 'Pù Luông, Bá Thước, Việt Nam' AS map_query
  UNION ALL SELECT 'Thanh Hoa' AS destination_name, 'Suối cá thần Cẩm Lương' AS name, 'Nature' AS category, 'Cẩm Thủy' AS address, 'Stream of sacred fish.' AS summary, 'Dòng suối với đàn cá thần.' AS summary_vi, 'Suối cá thần Cẩm Lương, Cẩm Thủy, Việt Nam' AS map_query
  UNION ALL SELECT 'Thanh Hoa' AS destination_name, 'Vườn quốc gia Bến En' AS name, 'Nature' AS category, 'Như Thanh' AS address, 'Lake and forest park.' AS summary, 'Hồ nước và rừng nguyên sinh.' AS summary_vi, 'Vườn quốc gia Bến En, Như Thanh, Việt Nam' AS map_query
  UNION ALL SELECT 'Thanh Hoa' AS destination_name, 'Biển Hải Tiến' AS name, 'Beach' AS category, 'Hoằng Hóa' AS address, 'Quieter beach north of Sam Son.' AS summary, 'Bãi biển yên tĩnh hơn Sầm Sơn.' AS summary_vi, 'Biển Hải Tiến, Hoằng Hóa, Việt Nam' AS map_query
  UNION ALL SELECT 'Nghe An' AS destination_name, 'Làng Sen – Kim Liên' AS name, 'Culture' AS category, 'Nam Đàn' AS address, 'Ho Chi Minh’s home village.' AS summary, 'Quê nội của Chủ tịch Hồ Chí Minh.' AS summary_vi, 'Làng Sen – Kim Liên, Nam Đàn, Việt Nam' AS map_query
  UNION ALL SELECT 'Nghe An' AS destination_name, 'Biển Cửa Lò' AS name, 'Beach' AS category, 'Cửa Lò' AS address, 'Popular beach near Vinh city.' AS summary, 'Bãi biển nổi tiếng gần TP. Vinh.' AS summary_vi, 'Biển Cửa Lò, Cửa Lò, Việt Nam' AS map_query
  UNION ALL SELECT 'Nghe An' AS destination_name, 'Đảo chè Thanh Chương' AS name, 'Nature' AS category, 'Thanh Chương' AS address, 'Tea hills on islands in a lake.' AS summary, 'Những đồi chè giữa lòng hồ.' AS summary_vi, 'Đảo chè Thanh Chương, Thanh Chương, Việt Nam' AS map_query
  UNION ALL SELECT 'Nghe An' AS destination_name, 'Vườn quốc gia Pù Mát' AS name, 'Nature' AS category, 'Con Cuông' AS address, 'Forest with streams and waterfalls.' AS summary, 'Rừng nguyên sinh, suối và thác nước.' AS summary_vi, 'Vườn quốc gia Pù Mát, Con Cuông, Việt Nam' AS map_query
  UNION ALL SELECT 'Nghe An' AS destination_name, 'Đền Cuông' AS name, 'Culture' AS category, 'Diễn Châu' AS address, 'Temple linked to the An Duong Vuong legend.' AS summary, 'Đền gắn với truyền thuyết An Dương Vương.' AS summary_vi, 'Đền Cuông, Diễn Châu, Việt Nam' AS map_query
  UNION ALL SELECT 'Nghe An' AS destination_name, 'Bãi Lữ' AS name, 'Beach' AS category, 'Nghi Lộc' AS address, 'Beach between rocky hills.' AS summary, 'Bãi biển nằm giữa đồi núi.' AS summary_vi, 'Bãi Lữ, Nghi Lộc, Việt Nam' AS map_query
  UNION ALL SELECT 'Ha Tinh' AS destination_name, 'Biển Thiên Cầm' AS name, 'Beach' AS category, 'Cẩm Xuyên' AS address, 'Gentle beach below Thien Cam mountain.' AS summary, 'Bãi biển hiền hoà dưới chân núi Thiên Cầm.' AS summary_vi, 'Biển Thiên Cầm, Cẩm Xuyên, Việt Nam' AS map_query
  UNION ALL SELECT 'Ha Tinh' AS destination_name, 'Ngã ba Đồng Lộc' AS name, 'Culture' AS category, 'Can Lộc' AS address, 'Memorial to ten young volunteers.' AS summary, 'Nơi tưởng niệm mười cô gái thanh niên xung phong.' AS summary_vi, 'Ngã ba Đồng Lộc, Can Lộc, Việt Nam' AS map_query
  UNION ALL SELECT 'Ha Tinh' AS destination_name, 'Khu lưu niệm Nguyễn Du' AS name, 'Culture' AS category, 'Nghi Xuân' AS address, 'Home of the author of The Tale of Kieu.' AS summary, 'Quê hương đại thi hào Nguyễn Du.' AS summary_vi, 'Khu lưu niệm Nguyễn Du, Nghi Xuân, Việt Nam' AS map_query
  UNION ALL SELECT 'Ha Tinh' AS destination_name, 'Chùa Hương Tích' AS name, 'Culture' AS category, 'Can Lộc' AS address, 'Mountain pagoda reached by cable car.' AS summary, 'Chùa trên núi Hồng Lĩnh, đi cáp treo.' AS summary_vi, 'Chùa Hương Tích, Can Lộc, Việt Nam' AS map_query
  UNION ALL SELECT 'Ha Tinh' AS destination_name, 'Hồ Kẻ Gỗ' AS name, 'Nature' AS category, 'Cẩm Xuyên' AS address, 'Large lake among forest.' AS summary, 'Hồ lớn giữa rừng xanh.' AS summary_vi, 'Hồ Kẻ Gỗ, Cẩm Xuyên, Việt Nam' AS map_query
  UNION ALL SELECT 'Ha Tinh' AS destination_name, 'Biển Xuân Thành' AS name, 'Beach' AS category, 'Nghi Xuân' AS address, 'Clear water and white sand.' AS summary, 'Nước trong, cát trắng.' AS summary_vi, 'Biển Xuân Thành, Nghi Xuân, Việt Nam' AS map_query
  UNION ALL SELECT 'Quang Tri' AS destination_name, 'Động Phong Nha' AS name, 'Nature' AS category, 'Bố Trạch (Quảng Bình cũ)' AS address, 'River cave reached by boat.' AS summary, 'Hang động đi thuyền vào, di sản thế giới.' AS summary_vi, 'Động Phong Nha, Bố Trạch (Quảng Bình cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Quang Tri' AS destination_name, 'Động Thiên Đường' AS name, 'Nature' AS category, 'Bố Trạch (Quảng Bình cũ)' AS address, 'Long dry cave with huge formations.' AS summary, 'Hang khô dài với thạch nhũ khổng lồ.' AS summary_vi, 'Động Thiên Đường, Bố Trạch (Quảng Bình cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Quang Tri' AS destination_name, 'Hang Sơn Đoòng' AS name, 'Nature' AS category, 'Bố Trạch (Quảng Bình cũ)' AS address, 'World’s largest cave, on multi-day expeditions only.' AS summary, 'Hang động lớn nhất thế giới, chỉ đi theo tour thám hiểm.' AS summary_vi, 'Hang Sơn Đoòng, Bố Trạch (Quảng Bình cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Quang Tri' AS destination_name, 'Biển Nhật Lệ' AS name, 'Beach' AS category, 'Đồng Hới' AS address, 'Town beach at the river mouth.' AS summary, 'Bãi biển ngay TP. Đồng Hới.' AS summary_vi, 'Biển Nhật Lệ, Đồng Hới, Việt Nam' AS map_query
  UNION ALL SELECT 'Quang Tri' AS destination_name, 'Thành cổ Quảng Trị' AS name, 'Culture' AS category, 'Quảng Trị' AS address, 'Memorial of the 81-day battle of 1972.' AS summary, 'Di tích 81 ngày đêm năm 1972.' AS summary_vi, 'Thành cổ Quảng Trị, Quảng Trị, Việt Nam' AS map_query
  UNION ALL SELECT 'Quang Tri' AS destination_name, 'Địa đạo Vịnh Mốc' AS name, 'Culture' AS category, 'Vĩnh Linh' AS address, 'Tunnel village by the sea.' AS summary, 'Làng hầm trong lòng đất thời chiến.' AS summary_vi, 'Địa đạo Vịnh Mốc, Vĩnh Linh, Việt Nam' AS map_query
  UNION ALL SELECT 'Quang Tri' AS destination_name, 'Cầu Hiền Lương – sông Bến Hải' AS name, 'Culture' AS category, 'Vĩnh Linh' AS address, 'Bridge on the old dividing line.' AS summary, 'Cây cầu trên vĩ tuyến 17.' AS summary_vi, 'Cầu Hiền Lương – sông Bến Hải, Vĩnh Linh, Việt Nam' AS map_query
  UNION ALL SELECT 'Quang Ngai' AS destination_name, 'Đảo Lý Sơn' AS name, 'Beach' AS category, 'Lý Sơn' AS address, 'Volcanic island of garlic fields and clear water.' AS summary, 'Đảo núi lửa với ruộng tỏi và biển xanh.' AS summary_vi, 'Đảo Lý Sơn, Lý Sơn, Việt Nam' AS map_query
  UNION ALL SELECT 'Quang Ngai' AS destination_name, 'Biển Mỹ Khê Quảng Ngãi' AS name, 'Beach' AS category, 'Sơn Tịnh' AS address, 'Long beach with pine trees.' AS summary, 'Bãi biển dài với hàng phi lao.' AS summary_vi, 'Biển Mỹ Khê Quảng Ngãi, Sơn Tịnh, Việt Nam' AS map_query
  UNION ALL SELECT 'Quang Ngai' AS destination_name, 'Khu chứng tích Sơn Mỹ' AS name, 'Culture' AS category, 'Sơn Tịnh' AS address, 'Memorial of the 1968 massacre.' AS summary, 'Khu chứng tích vụ thảm sát năm 1968.' AS summary_vi, 'Khu chứng tích Sơn Mỹ, Sơn Tịnh, Việt Nam' AS map_query
  UNION ALL SELECT 'Quang Ngai' AS destination_name, 'Nhà thờ gỗ Kon Tum' AS name, 'Culture' AS category, 'Kon Tum (Kon Tum cũ)' AS address, 'Wooden church in Ba Na style.' AS summary, 'Nhà thờ gỗ kết hợp kiến trúc Ba Na.' AS summary_vi, 'Nhà thờ gỗ Kon Tum, Kon Tum (Kon Tum cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Quang Ngai' AS destination_name, 'Cầu treo Kon Klor' AS name, 'Sightseeing' AS category, 'Kon Tum (Kon Tum cũ)' AS address, 'Suspension bridge near Ba Na villages.' AS summary, 'Cầu treo gần làng người Ba Na.' AS summary_vi, 'Cầu treo Kon Klor, Kon Tum (Kon Tum cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Quang Ngai' AS destination_name, 'Măng Đen' AS name, 'Nature' AS category, 'Kon Plông (Kon Tum cũ)' AS address, 'Cool pine plateau with lakes.' AS summary, 'Cao nguyên thông xanh, mát mẻ quanh năm.' AS summary_vi, 'Măng Đen, Kon Plông (Kon Tum cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Gia Lai' AS destination_name, 'Kỳ Co' AS name, 'Beach' AS category, 'Quy Nhơn (Bình Định cũ)' AS address, 'Turquoise bay reached by boat.' AS summary, 'Bãi biển xanh ngọc, đi cano ra.' AS summary_vi, 'Kỳ Co, Quy Nhơn (Bình Định cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Gia Lai' AS destination_name, 'Eo Gió' AS name, 'Nature' AS category, 'Quy Nhơn (Bình Định cũ)' AS address, 'Windy cove with a cliff walk.' AS summary, 'Eo biển lộng gió với đường đi bộ ven núi.' AS summary_vi, 'Eo Gió, Quy Nhơn (Bình Định cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Gia Lai' AS destination_name, 'Ghềnh Ráng Tiên Sa' AS name, 'Nature' AS category, 'Quy Nhơn (Bình Định cũ)' AS address, 'Rocky coast and Han Mac Tu’s grave.' AS summary, 'Ghềnh đá và mộ thi sĩ Hàn Mặc Tử.' AS summary_vi, 'Ghềnh Ráng Tiên Sa, Quy Nhơn (Bình Định cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Gia Lai' AS destination_name, 'Tháp Đôi' AS name, 'Culture' AS category, 'Quy Nhơn (Bình Định cũ)' AS address, 'Pair of Cham towers in the city.' AS summary, 'Cặp tháp Chăm cổ giữa thành phố.' AS summary_vi, 'Tháp Đôi, Quy Nhơn (Bình Định cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Gia Lai' AS destination_name, 'Bảo tàng Quang Trung' AS name, 'Culture' AS category, 'Tây Sơn (Bình Định cũ)' AS address, 'Home of the Tay Son brothers and martial arts shows.' AS summary, 'Quê nhà Tây Sơn, có biểu diễn võ cổ truyền.' AS summary_vi, 'Bảo tàng Quang Trung, Tây Sơn (Bình Định cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Gia Lai' AS destination_name, 'Biển Hồ Pleiku' AS name, 'Nature' AS category, 'Pleiku' AS address, 'Volcanic crater lake.' AS summary, 'Hồ trên miệng núi lửa cổ.' AS summary_vi, 'Biển Hồ Pleiku, Pleiku, Việt Nam' AS map_query
  UNION ALL SELECT 'Gia Lai' AS destination_name, 'Chùa Minh Thành' AS name, 'Culture' AS category, 'Pleiku' AS address, 'Pagoda in Japanese-inspired style.' AS summary, 'Ngôi chùa kiến trúc Nhật đẹp ở Pleiku.' AS summary_vi, 'Chùa Minh Thành, Pleiku, Việt Nam' AS map_query
  UNION ALL SELECT 'Dak Lak' AS destination_name, 'Bảo tàng Thế giới Cà phê' AS name, 'Culture' AS category, 'Buôn Ma Thuột' AS address, 'Modern museum about coffee.' AS summary, 'Bảo tàng hiện đại về cà phê.' AS summary_vi, 'Bảo tàng Thế giới Cà phê, Buôn Ma Thuột, Việt Nam' AS map_query
  UNION ALL SELECT 'Dak Lak' AS destination_name, 'Thác Dray Nur' AS name, 'Nature' AS category, 'Krông Ana' AS address, 'Wide waterfall on the Serepok River.' AS summary, 'Thác nước hùng vĩ trên sông Sêrêpôk.' AS summary_vi, 'Thác Dray Nur, Krông Ana, Việt Nam' AS map_query
  UNION ALL SELECT 'Dak Lak' AS destination_name, 'Buôn Đôn' AS name, 'Culture' AS category, 'Buôn Đôn' AS address, 'Village with long houses and bamboo bridges.' AS summary, 'Buôn làng nhà dài, cầu treo bằng tre.' AS summary_vi, 'Buôn Đôn, Buôn Đôn, Việt Nam' AS map_query
  UNION ALL SELECT 'Dak Lak' AS destination_name, 'Hồ Lắk' AS name, 'Nature' AS category, 'Lắk' AS address, 'Lake with M’nong villages.' AS summary, 'Hồ nước lớn bên buôn làng người M’nông.' AS summary_vi, 'Hồ Lắk, Lắk, Việt Nam' AS map_query
  UNION ALL SELECT 'Dak Lak' AS destination_name, 'Gành Đá Đĩa' AS name, 'Nature' AS category, 'Tuy An (Phú Yên cũ)' AS address, 'Basalt columns on the shore.' AS summary, 'Bãi đá bazan xếp như chồng đĩa.' AS summary_vi, 'Gành Đá Đĩa, Tuy An (Phú Yên cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Dak Lak' AS destination_name, 'Mũi Điện' AS name, 'Nature' AS category, 'Đông Hòa (Phú Yên cũ)' AS address, 'Easternmost point and lighthouse.' AS summary, 'Cực Đông với ngọn hải đăng cổ.' AS summary_vi, 'Mũi Điện, Đông Hòa (Phú Yên cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Dak Lak' AS destination_name, 'Bãi Xép' AS name, 'Beach' AS category, 'Tuy An (Phú Yên cũ)' AS address, 'Small beach from a famous film.' AS summary, 'Bãi biển nhỏ trong phim “Tôi thấy hoa vàng trên cỏ xanh”.' AS summary_vi, 'Bãi Xép, Tuy An (Phú Yên cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Khanh Hoa' AS destination_name, 'Biển Trần Phú' AS name, 'Beach' AS category, 'Nha Trang' AS address, 'City beach along the main boulevard.' AS summary, 'Bãi biển ngay trung tâm Nha Trang.' AS summary_vi, 'Biển Trần Phú, Nha Trang, Việt Nam' AS map_query
  UNION ALL SELECT 'Khanh Hoa' AS destination_name, 'Tháp Bà Ponagar' AS name, 'Culture' AS category, 'Nha Trang' AS address, 'Cham temple towers on a hill.' AS summary, 'Tháp Chăm cổ trên đồi.' AS summary_vi, 'Tháp Bà Ponagar, Nha Trang, Việt Nam' AS map_query
  UNION ALL SELECT 'Khanh Hoa' AS destination_name, 'Đảo Bình Ba' AS name, 'Beach' AS category, 'Cam Ranh' AS address, 'Lobster island with quiet beaches.' AS summary, 'Đảo tôm hùm, bãi tắm hoang sơ.' AS summary_vi, 'Đảo Bình Ba, Cam Ranh, Việt Nam' AS map_query
  UNION ALL SELECT 'Khanh Hoa' AS destination_name, 'Vịnh Vĩnh Hy' AS name, 'Nature' AS category, 'Ninh Hải (Ninh Thuận cũ)' AS address, 'Bay with glass-bottom boats.' AS summary, 'Vịnh biển đi tàu đáy kính ngắm san hô.' AS summary_vi, 'Vịnh Vĩnh Hy, Ninh Hải (Ninh Thuận cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Khanh Hoa' AS destination_name, 'Hang Rái' AS name, 'Nature' AS category, 'Ninh Hải (Ninh Thuận cũ)' AS address, 'Coral rocks and moss at sunrise.' AS summary, 'Bãi đá san hô phủ rêu, đẹp lúc bình minh.' AS summary_vi, 'Hang Rái, Ninh Hải (Ninh Thuận cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Khanh Hoa' AS destination_name, 'Tháp Po Klong Garai' AS name, 'Culture' AS category, 'Phan Rang (Ninh Thuận cũ)' AS address, 'Well-kept Cham towers.' AS summary, 'Cụm tháp Chăm còn nguyên vẹn.' AS summary_vi, 'Tháp Po Klong Garai, Phan Rang (Ninh Thuận cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Khanh Hoa' AS destination_name, 'Đồi cát Nam Cương' AS name, 'Nature' AS category, 'Ninh Phước (Ninh Thuận cũ)' AS address, 'Sand dunes near Cham villages.' AS summary, 'Đồi cát gần làng Chăm.' AS summary_vi, 'Đồi cát Nam Cương, Ninh Phước (Ninh Thuận cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Lam Dong' AS destination_name, 'Hồ Xuân Hương' AS name, 'Nature' AS category, 'Đà Lạt' AS address, 'Lake in the middle of Da Lat.' AS summary, 'Hồ nước giữa lòng Đà Lạt.' AS summary_vi, 'Hồ Xuân Hương, Đà Lạt, Việt Nam' AS map_query
  UNION ALL SELECT 'Lam Dong' AS destination_name, 'Quảng trường Lâm Viên' AS name, 'Sightseeing' AS category, 'Đà Lạt' AS address, 'Square with the giant artichoke flower.' AS summary, 'Quảng trường với nụ hoa atiso khổng lồ.' AS summary_vi, 'Quảng trường Lâm Viên, Đà Lạt, Việt Nam' AS map_query
  UNION ALL SELECT 'Lam Dong' AS destination_name, 'Thiền viện Trúc Lâm Đà Lạt' AS name, 'Culture' AS category, 'Đà Lạt' AS address, 'Zen monastery above Tuyen Lam Lake.' AS summary, 'Thiền viện trên đồi nhìn xuống hồ Tuyền Lâm.' AS summary_vi, 'Thiền viện Trúc Lâm Đà Lạt, Đà Lạt, Việt Nam' AS map_query
  UNION ALL SELECT 'Lam Dong' AS destination_name, 'Chợ Đà Lạt' AS name, 'Shopping' AS category, 'Đà Lạt' AS address, 'Market and night street food.' AS summary, 'Chợ và khu ăn vặt về đêm.' AS summary_vi, 'Chợ Đà Lạt, Đà Lạt, Việt Nam' AS map_query
  UNION ALL SELECT 'Lam Dong' AS destination_name, 'Đồi cát bay Mũi Né' AS name, 'Nature' AS category, 'Mũi Né (Bình Thuận cũ)' AS address, 'Red and white sand dunes.' AS summary, 'Đồi cát đỏ, cát trắng giữa nắng gió.' AS summary_vi, 'Đồi cát bay Mũi Né, Mũi Né (Bình Thuận cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Lam Dong' AS destination_name, 'Hải đăng Kê Gà' AS name, 'Sightseeing' AS category, 'Hàm Thuận Nam (Bình Thuận cũ)' AS address, 'Old stone lighthouse on a rocky cape.' AS summary, 'Ngọn hải đăng đá cổ trên mũi Kê Gà.' AS summary_vi, 'Hải đăng Kê Gà, Hàm Thuận Nam (Bình Thuận cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Lam Dong' AS destination_name, 'Thác Đray Sáp – Gia Long' AS name, 'Nature' AS category, 'Krông Nô (Đắk Nông cũ)' AS address, 'Twin waterfalls in the forest.' AS summary, 'Cụm thác hùng vĩ giữa rừng.' AS summary_vi, 'Thác Đray Sáp – Gia Long, Krông Nô (Đắk Nông cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Dong Nai' AS destination_name, 'Vườn quốc gia Cát Tiên' AS name, 'Nature' AS category, 'Tân Phú' AS address, 'Lowland forest with wildlife and Crocodile Lake.' AS summary, 'Rừng nhiệt đới với động vật hoang dã, Bàu Sấu.' AS summary_vi, 'Vườn quốc gia Cát Tiên, Tân Phú, Việt Nam' AS map_query
  UNION ALL SELECT 'Dong Nai' AS destination_name, 'Hồ Trị An' AS name, 'Nature' AS category, 'Vĩnh Cửu' AS address, 'Large lake for camping and fish.' AS summary, 'Hồ lớn, cắm trại và ăn cá.' AS summary_vi, 'Hồ Trị An, Vĩnh Cửu, Việt Nam' AS map_query
  UNION ALL SELECT 'Dong Nai' AS destination_name, 'Văn miếu Trấn Biên' AS name, 'Culture' AS category, 'Biên Hòa' AS address, 'First Confucian temple of the south.' AS summary, 'Văn miếu đầu tiên ở Nam Bộ.' AS summary_vi, 'Văn miếu Trấn Biên, Biên Hòa, Việt Nam' AS map_query
  UNION ALL SELECT 'Dong Nai' AS destination_name, 'Khu du lịch Bửu Long' AS name, 'Nature' AS category, 'Biên Hòa' AS address, 'Lake and hills near Bien Hoa.' AS summary, 'Hồ nước, núi đá gần Biên Hoà.' AS summary_vi, 'Khu du lịch Bửu Long, Biên Hòa, Việt Nam' AS map_query
  UNION ALL SELECT 'Dong Nai' AS destination_name, 'Thác Giang Điền' AS name, 'Nature' AS category, 'Trảng Bom' AS address, 'Waterfall park for a day out.' AS summary, 'Khu thác nước vui chơi cuối tuần.' AS summary_vi, 'Thác Giang Điền, Trảng Bom, Việt Nam' AS map_query
  UNION ALL SELECT 'Dong Nai' AS destination_name, 'Trảng cỏ Bù Lạch' AS name, 'Nature' AS category, 'Bù Đăng (Bình Phước cũ)' AS address, 'Grassland with lakes.' AS summary, 'Đồng cỏ rộng xen hồ nước.' AS summary_vi, 'Trảng cỏ Bù Lạch, Bù Đăng (Bình Phước cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Tay Ninh' AS destination_name, 'Núi Bà Đen' AS name, 'Nature' AS category, 'TP. Tây Ninh' AS address, 'Highest mountain in the south, by cable car.' AS summary, 'Nóc nhà Nam Bộ, đi cáp treo lên đỉnh.' AS summary_vi, 'Núi Bà Đen, TP. Tây Ninh, Việt Nam' AS map_query
  UNION ALL SELECT 'Tay Ninh' AS destination_name, 'Tòa Thánh Tây Ninh' AS name, 'Culture' AS category, 'Hòa Thành' AS address, 'Main temple of the Cao Dai faith.' AS summary, 'Thánh thất trung ương của đạo Cao Đài.' AS summary_vi, 'Tòa Thánh Tây Ninh, Hòa Thành, Việt Nam' AS map_query
  UNION ALL SELECT 'Tay Ninh' AS destination_name, 'Hồ Dầu Tiếng' AS name, 'Nature' AS category, 'Dương Minh Châu' AS address, 'Large reservoir at sunset.' AS summary, 'Hồ nước lớn, đẹp lúc hoàng hôn.' AS summary_vi, 'Hồ Dầu Tiếng, Dương Minh Châu, Việt Nam' AS map_query
  UNION ALL SELECT 'Tay Ninh' AS destination_name, 'Chùa Gò Kén' AS name, 'Culture' AS category, 'Hòa Thành' AS address, 'Old pagoda in Tay Ninh.' AS summary, 'Ngôi chùa cổ ở Tây Ninh.' AS summary_vi, 'Chùa Gò Kén, Hòa Thành, Việt Nam' AS map_query
  UNION ALL SELECT 'Tay Ninh' AS destination_name, 'Căn cứ Trung ương Cục miền Nam' AS name, 'Culture' AS category, 'Tân Biên' AS address, 'Wartime forest headquarters.' AS summary, 'Di tích căn cứ trong rừng thời kháng chiến.' AS summary_vi, 'Căn cứ Trung ương Cục miền Nam, Tân Biên, Việt Nam' AS map_query
  UNION ALL SELECT 'Tay Ninh' AS destination_name, 'Làng nổi Tân Lập' AS name, 'Nature' AS category, 'Mộc Hóa (Long An cũ)' AS address, 'Cajuput forest walk by boat and bridge.' AS summary, 'Rừng tràm, đi xuồng và cầu gỗ.' AS summary_vi, 'Làng nổi Tân Lập, Mộc Hóa (Long An cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Vinh Long' AS destination_name, 'Cù lao An Bình' AS name, 'Nature' AS category, 'Long Hồ' AS address, 'Orchard island with homestays.' AS summary, 'Cù lao vườn trái cây và homestay.' AS summary_vi, 'Cù lao An Bình, Long Hồ, Việt Nam' AS map_query
  UNION ALL SELECT 'Vinh Long' AS destination_name, 'Văn Thánh Miếu Vĩnh Long' AS name, 'Culture' AS category, 'TP. Vĩnh Long' AS address, 'Old Confucian temple.' AS summary, 'Văn miếu cổ ở miền Tây.' AS summary_vi, 'Văn Thánh Miếu Vĩnh Long, TP. Vĩnh Long, Việt Nam' AS map_query
  UNION ALL SELECT 'Vinh Long' AS destination_name, 'Làng gạch gốm Mang Thít' AS name, 'Culture' AS category, 'Mang Thít' AS address, 'Brick kilns along the canals.' AS summary, 'Lò gạch gốm đỏ dọc kênh rạch.' AS summary_vi, 'Làng gạch gốm Mang Thít, Mang Thít, Việt Nam' AS map_query
  UNION ALL SELECT 'Vinh Long' AS destination_name, 'Cồn Phụng' AS name, 'Nature' AS category, 'Châu Thành (Bến Tre cũ)' AS address, 'Island for coconut candy and boat rides.' AS summary, 'Cồn xứ dừa, làm kẹo dừa và đi xuồng.' AS summary_vi, 'Cồn Phụng, Châu Thành (Bến Tre cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Vinh Long' AS destination_name, 'Kẹo dừa Bến Tre' AS name, 'Food' AS category, 'Bến Tre' AS address, 'The famous local coconut candy.' AS summary, 'Kẹo dừa đặc sản xứ dừa.' AS summary_vi, 'Kẹo dừa Bến Tre, Bến Tre, Việt Nam' AS map_query
  UNION ALL SELECT 'Vinh Long' AS destination_name, 'Ao Bà Om' AS name, 'Culture' AS category, 'TP. Trà Vinh' AS address, 'Square pond with old trees.' AS summary, 'Ao nước vuông với rặng cây cổ thụ.' AS summary_vi, 'Ao Bà Om, TP. Trà Vinh, Việt Nam' AS map_query
  UNION ALL SELECT 'Vinh Long' AS destination_name, 'Chùa Âng' AS name, 'Culture' AS category, 'TP. Trà Vinh' AS address, 'Old Khmer pagoda.' AS summary, 'Ngôi chùa Khmer cổ nhất Trà Vinh.' AS summary_vi, 'Chùa Âng, TP. Trà Vinh, Việt Nam' AS map_query
  UNION ALL SELECT 'Dong Thap' AS destination_name, 'Vườn quốc gia Tràm Chim' AS name, 'Nature' AS category, 'Tam Nông' AS address, 'Wetland of birds and red-crowned cranes.' AS summary, 'Vùng ngập nước với chim, sếu đầu đỏ.' AS summary_vi, 'Vườn quốc gia Tràm Chim, Tam Nông, Việt Nam' AS map_query
  UNION ALL SELECT 'Dong Thap' AS destination_name, 'Làng hoa Sa Đéc' AS name, 'Nature' AS category, 'Sa Đéc' AS address, 'Flower village busiest before Tet.' AS summary, 'Làng hoa rực rỡ nhất dịp Tết.' AS summary_vi, 'Làng hoa Sa Đéc, Sa Đéc, Việt Nam' AS map_query
  UNION ALL SELECT 'Dong Thap' AS destination_name, 'Khu di tích Gò Tháp' AS name, 'Culture' AS category, 'Tháp Mười' AS address, 'Ancient Oc Eo site among lotus fields.' AS summary, 'Di tích Óc Eo giữa đồng sen.' AS summary_vi, 'Khu di tích Gò Tháp, Tháp Mười, Việt Nam' AS map_query
  UNION ALL SELECT 'Dong Thap' AS destination_name, 'Nhà cổ Huỳnh Thủy Lê' AS name, 'Culture' AS category, 'Sa Đéc' AS address, 'House from the novel The Lover.' AS summary, 'Ngôi nhà gắn với tiểu thuyết “Người tình”.' AS summary_vi, 'Nhà cổ Huỳnh Thủy Lê, Sa Đéc, Việt Nam' AS map_query
  UNION ALL SELECT 'Dong Thap' AS destination_name, 'Chùa Vĩnh Tràng' AS name, 'Culture' AS category, 'Mỹ Tho (Tiền Giang cũ)' AS address, 'Large pagoda mixing styles.' AS summary, 'Ngôi chùa lớn kết hợp nhiều kiến trúc.' AS summary_vi, 'Chùa Vĩnh Tràng, Mỹ Tho (Tiền Giang cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Dong Thap' AS destination_name, 'Cù lao Thới Sơn' AS name, 'Nature' AS category, 'Mỹ Tho (Tiền Giang cũ)' AS address, 'Island with canals and folk music.' AS summary, 'Cù lao rạch dừa, nghe đờn ca tài tử.' AS summary_vi, 'Cù lao Thới Sơn, Mỹ Tho (Tiền Giang cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Dong Thap' AS destination_name, 'Chợ nổi Cái Bè' AS name, 'Sightseeing' AS category, 'Cái Bè (Tiền Giang cũ)' AS address, 'Floating market on the Tien River.' AS summary, 'Chợ nổi trên sông Tiền.' AS summary_vi, 'Chợ nổi Cái Bè, Cái Bè (Tiền Giang cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'An Giang' AS destination_name, 'Miếu Bà Chúa Xứ Núi Sam' AS name, 'Culture' AS category, 'Châu Đốc' AS address, 'Major pilgrimage temple.' AS summary, 'Ngôi miếu linh thiêng, khách hành hương đông.' AS summary_vi, 'Miếu Bà Chúa Xứ Núi Sam, Châu Đốc, Việt Nam' AS map_query
  UNION ALL SELECT 'An Giang' AS destination_name, 'Rừng tràm Trà Sư' AS name, 'Nature' AS category, 'Tịnh Biên' AS address, 'Green cajuput forest by boat.' AS summary, 'Rừng tràm phủ bèo xanh, đi xuồng.' AS summary_vi, 'Rừng tràm Trà Sư, Tịnh Biên, Việt Nam' AS map_query
  UNION ALL SELECT 'An Giang' AS destination_name, 'Núi Cấm' AS name, 'Nature' AS category, 'Tịnh Biên' AS address, 'Highest mountain in the delta.' AS summary, 'Nóc nhà miền Tây, có cáp treo.' AS summary_vi, 'Núi Cấm, Tịnh Biên, Việt Nam' AS map_query
  UNION ALL SELECT 'An Giang' AS destination_name, 'Chợ nổi Long Xuyên' AS name, 'Sightseeing' AS category, 'Long Xuyên' AS address, 'Floating market at dawn.' AS summary, 'Chợ nổi buổi sớm.' AS summary_vi, 'Chợ nổi Long Xuyên, Long Xuyên, Việt Nam' AS map_query
  UNION ALL SELECT 'An Giang' AS destination_name, 'Đảo Phú Quốc' AS name, 'Beach' AS category, 'Phú Quốc (Kiên Giang cũ)' AS address, 'Large island of beaches and sunsets.' AS summary, 'Đảo ngọc với biển xanh và hoàng hôn.' AS summary_vi, 'Đảo Phú Quốc, Phú Quốc (Kiên Giang cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'An Giang' AS destination_name, 'Quần đảo Nam Du' AS name, 'Beach' AS category, 'Kiên Hải (Kiên Giang cũ)' AS address, 'Remote islands with clear water.' AS summary, 'Quần đảo hoang sơ, nước trong vắt.' AS summary_vi, 'Quần đảo Nam Du, Kiên Hải (Kiên Giang cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'An Giang' AS destination_name, 'Thạch Động Hà Tiên' AS name, 'Nature' AS category, 'Hà Tiên (Kiên Giang cũ)' AS address, 'Cave pagoda in a limestone hill.' AS summary, 'Hang động có chùa trong núi đá.' AS summary_vi, 'Thạch Động Hà Tiên, Hà Tiên (Kiên Giang cũ), Việt Nam' AS map_query
  UNION ALL SELECT 'Ca Mau' AS destination_name, 'Mũi Cà Mau' AS name, 'Nature' AS category, 'Ngọc Hiển' AS address, 'Southernmost point and mangrove park.' AS summary, 'Điểm cực Nam Tổ quốc, rừng đước bạt ngàn.' AS summary_vi, 'Mũi Cà Mau, Ngọc Hiển, Việt Nam' AS map_query
  UNION ALL SELECT 'Ca Mau' AS destination_name, 'Vườn quốc gia U Minh Hạ' AS name, 'Nature' AS category, 'U Minh' AS address, 'Peat swamp forest of cajuput.' AS summary, 'Rừng tràm ngập nước U Minh.' AS summary_vi, 'Vườn quốc gia U Minh Hạ, U Minh, Việt Nam' AS map_query
  UNION ALL SELECT 'Ca Mau' AS destination_name, 'Hòn Đá Bạc' AS name, 'Nature' AS category, 'Trần Văn Thời' AS address, 'Rocky islet off the coast.' AS summary, 'Cụm đảo đá ven biển Cà Mau.' AS summary_vi, 'Hòn Đá Bạc, Trần Văn Thời, Việt Nam' AS map_query
  UNION ALL SELECT 'Ca Mau' AS destination_name, 'Nhà Công tử Bạc Liêu' AS name, 'Culture' AS category, 'Bạc Liêu' AS address, 'Mansion of the famous rich young man.' AS summary, 'Dinh thự của “Công tử Bạc Liêu”.' AS summary_vi, 'Nhà Công tử Bạc Liêu, Bạc Liêu, Việt Nam' AS map_query
  UNION ALL SELECT 'Ca Mau' AS destination_name, 'Cánh đồng điện gió Bạc Liêu' AS name, 'Sightseeing' AS category, 'Bạc Liêu' AS address, 'Wind turbines standing in the sea.' AS summary, 'Hàng cột điện gió giữa biển.' AS summary_vi, 'Cánh đồng điện gió Bạc Liêu, Bạc Liêu, Việt Nam' AS map_query
  UNION ALL SELECT 'Ca Mau' AS destination_name, 'Khu lưu niệm Cao Văn Lầu' AS name, 'Culture' AS category, 'Bạc Liêu' AS address, 'Memorial to the composer of Da Co Hoai Lang.' AS summary, 'Nơi lưu niệm tác giả “Dạ cổ hoài lang”.' AS summary_vi, 'Khu lưu niệm Cao Văn Lầu, Bạc Liêu, Việt Nam' AS map_query
) p ON d.name = p.destination_name AND d.country = 'Vietnam' AND d.custom_trip_id IS NULL
ON DUPLICATE KEY UPDATE category = VALUES(category), address = VALUES(address), summary = VALUES(summary),
  summary_vi = VALUES(summary_vi), map_query = VALUES(map_query);

-- Older seeds used a shorter name for this museum. Keep the bilingual record and move any
-- story links before removing the alias. Both statements are safe to re-run.
START TRANSACTION;

UPDATE posts AS post
JOIN places AS legacy ON legacy.id = post.place_id
JOIN destinations AS province ON province.id = legacy.destination_id
JOIN places AS museum ON museum.destination_id = province.id
  AND museum.name = 'Bảo tàng Chiến thắng lịch sử Điện Biên Phủ'
SET post.place_id = museum.id
WHERE province.name = 'Dien Bien' AND province.country = 'Vietnam'
  AND province.custom_trip_id IS NULL
  AND legacy.name = 'Bảo tàng Chiến thắng Điện Biên Phủ';

DELETE legacy FROM places AS legacy
JOIN destinations AS province ON province.id = legacy.destination_id
JOIN places AS museum ON museum.destination_id = province.id
  AND museum.name = 'Bảo tàng Chiến thắng lịch sử Điện Biên Phủ'
WHERE province.name = 'Dien Bien' AND province.country = 'Vietnam'
  AND province.custom_trip_id IS NULL
  AND legacy.name = 'Bảo tàng Chiến thắng Điện Biên Phủ';

COMMIT;
