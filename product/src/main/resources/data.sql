CREATE TABLE IF NOT EXISTS categories (
                                          id UUID PRIMARY KEY,
                                          name VARCHAR(255) NOT NULL,
    parent_id UUID REFERENCES categories(id)
    );

CREATE TABLE IF NOT EXISTS products (
                                        id UUID PRIMARY KEY,
                                        name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(19, 2) NOT NULL,
    sku VARCHAR(255) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    category_id UUID REFERENCES categories(id),
    created_at TIMESTAMP,
    updated_at TIMESTAMP
    );

-- ====================================================================
-- 1. POPULATE CATEGORIES (Hierarchical: Parent -> Child -> Sub-child)
-- ====================================================================

-- ROOT LEVEL CATEGORIES (parent_id IS NULL)
INSERT INTO categories (id, name, parent_id) VALUES
                                                 ('a0000000-0000-0000-0000-000000000001', 'Electronics', NULL),
                                                 ('a0000000-0000-0000-0000-000000000002', 'Apparel & Fashion', NULL),
                                                 ('a0000000-0000-0000-0000-000000000003', 'Home & Living', NULL),
                                                 ('a0000000-0000-0000-0000-000000000004', 'Sports & Outdoors', NULL)
    ON CONFLICT (id) DO NOTHING;

-- LEVEL 1 SUBCATEGORIES (Referencing Roots)
INSERT INTO categories (id, name, parent_id) VALUES
                                                 -- Under Electronics (a0000000-0000-0000-0000-000000000001)
                                                 ('b0000000-0000-0000-0000-000000000001', 'Laptops & Computers',  'a0000000-0000-0000-0000-000000000001'),
                                                 ('b0000000-0000-0000-0000-000000000002', 'Audio & Headphones',   'a0000000-0000-0000-0000-000000000001'),
                                                 ('b0000000-0000-0000-0000-000000000003', 'Smartphones',          'a0000000-0000-0000-0000-000000000001'),
                                                 -- Under Apparel (a0000000-0000-0000-0000-000000000002)
                                                 ('b0000000-0000-0000-0000-000000000004', 'Footwear',             'a0000000-0000-0000-0000-000000000002'),
                                                 ('b0000000-0000-0000-0000-000000000005', 'Outerwear',            'a0000000-0000-0000-0000-000000000002'),
                                                 -- Under Home & Living (a0000000-0000-0000-0000-000000000003)
                                                 ('b0000000-0000-0000-0000-000000000006', 'Kitchen Appliances',   'a0000000-0000-0000-0000-000000000003'),
                                                 ('b0000000-0000-0000-0000-000000000007', 'Office Furniture',     'a0000000-0000-0000-0000-000000000003'),
                                                 -- Under Sports & Outdoors (a0000000-0000-0000-0000-000000000004)
                                                 ('b0000000-0000-0000-0000-000000000008', 'Cardio Equipment',     'a0000000-0000-0000-0000-000000000004'),
                                                 ('b0000000-0000-0000-0000-000000000009', 'Camping & Hiking',     'a0000000-0000-0000-0000-000000000004')
    ON CONFLICT (id) DO NOTHING;

-- LEVEL 2 SUBCATEGORIES (Nesting deeper)
INSERT INTO categories (id, name, parent_id) VALUES
                                                 -- Under Laptops -> Accessories (b0000000-0000-0000-0000-000000000001)
                                                 ('c0000000-0000-0000-0000-000000000001', 'Laptop Accessories',   'b0000000-0000-0000-0000-000000000001'),
                                                 -- Under Footwear -> Running Shoes (b0000000-0000-0000-0000-000000000004)
                                                 ('c0000000-0000-0000-0000-000000000002', 'Running Shoes',        'b0000000-0000-0000-0000-000000000004')
    ON CONFLICT (id) DO NOTHING;


-- ====================================================================
-- 2. POPULATE PRODUCTS (Structured by Category)
-- ====================================================================

INSERT INTO products (id, name, description, price, sku, is_active, category_id, created_at, updated_at) VALUES
                                                                                                             -- --- LAPTOPS & COMPUTERS (b0000000-0000-0000-0000-000000000001) ---
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000001', 'Developer Workstation Pro X',
                                                                                                                 'Flagship 16-inch laptop with 32GB Unified Memory, 1TB SSD, and next-gen silicon processor.',
                                                                                                                 2499.99, 'EL-LAP-DEV-01', true, 'b0000000-0000-0000-0000-000000000001', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000002', 'UltraBook Lite 13',
                                                                                                                 'Featherlight productivity laptop with amazing 18-hour battery life and crisp display.',
                                                                                                                 949.50, 'EL-LAP-LTE-02', true, 'b0000000-0000-0000-0000-000000000001', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000003', 'Apex Gaming Rig G15',
                                                                                                                 'Beastly gaming machine with dedicated graphics, RGB keyboard, and ultra-high refresh rate screen.',
                                                                                                                 1799.00, 'EL-LAP-GAM-03', true, 'b0000000-0000-0000-0000-000000000001', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000004', 'CloudBook Student Edition',
                                                                                                                 'Affordable, durable, and perfect for schoolwork, web browsing, and writing.',
                                                                                                                 329.99, 'EL-LAP-STU-04', true, 'b0000000-0000-0000-0000-000000000001', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             -- --- LAPTOP ACCESSORIES (c0000000-0000-0000-0000-000000000001) ---
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000005', 'Thunderbolt 4 Docking Station',
                                                                                                                 'Expand your setup with 12 ports, dual 4K display support, and 90W power delivery.',
                                                                                                                 229.00, 'EL-ACC-TB4-05', true, 'c0000000-0000-0000-0000-000000000001', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000006', 'Ergonomic Vertical Mouse',
                                                                                                                 'Reduce wrist strain during long coding sessions with this wireless vertical tracking mouse.',
                                                                                                                 79.95, 'EL-ACC-VM-06', true, 'c0000000-0000-0000-0000-000000000001', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000007', 'Mechanical Hot-swappable Keyboard',
                                                                                                                 'Compact 75% mechanical keyboard with tactile switches and customizable keycaps.',
                                                                                                                 110.00, 'EL-ACC-MECH-07', true, 'c0000000-0000-0000-0000-000000000001', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             -- --- AUDIO & HEADPHONES (b0000000-0000-0000-0000-000000000002) ---
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000008', 'AcousticShield ANC Headphones',
                                                                                                                 'Premium over-ear wireless headphones with world-class active noise canceling and spatial audio.',
                                                                                                                 349.99, 'EL-AUD-ANC-08', true, 'b0000000-0000-0000-0000-000000000002', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000009', 'SonicBuds Pro',
                                                                                                                 'Water-resistant true wireless earbuds with snappy companion app and customizable EQ.',
                                                                                                                 129.99, 'EL-AUD-SND-09', true, 'b0000000-0000-0000-0000-000000000002', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000010', 'Studio Monitor Desktop Speakers',
                                                                                                                 'True reference monitor speakers for budding producers, podcasters, and audiophiles.',
                                                                                                                 199.00, 'EL-AUD-SPK-10', true, 'b0000000-0000-0000-0000-000000000002', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000011', 'USB Podcast Microphone',
                                                                                                                 'Studio-quality cardioid condenser microphone with plug-and-play USB connection.',
                                                                                                                 89.00, 'EL-AUD-MIC-11', true, 'b0000000-0000-0000-0000-000000000002', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             -- --- SMARTPHONES (b0000000-0000-0000-0000-000000000003) ---
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000012', 'Horizon 10 Pro',
                                                                                                                 'Cutting-edge smartphone with a dynamic camera system and adaptive 120Hz display.',
                                                                                                                 1099.00, 'EL-MOB-H10P-12', true, 'b0000000-0000-0000-0000-000000000003', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000013', 'Aero SE',
                                                                                                                 'Value-packed mid-ranger offering stellar battery life and snappy everyday performance.',
                                                                                                                 449.99, 'EL-MOB-ASE-13', true, 'b0000000-0000-0000-0000-000000000003', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             -- --- RUNNING SHOES (c0000000-0000-0000-0000-000000000002) ---
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000014', 'Stratus Zoom Runners',
                                                                                                                 'Nitrogen-infused foam provides unrivaled energy return and bouncy road cushion.',
                                                                                                                 140.00, 'AP-SHO-STR-14', true, 'c0000000-0000-0000-0000-000000000002', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000015', 'TerraGrip Trail Cruiser',
                                                                                                                 'Rugged lugged outsole and waterproof upper designed for muddy, mountain terrains.',
                                                                                                                 155.00, 'AP-SHO-TRA-15', true, 'c0000000-0000-0000-0000-000000000002', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000016', 'Apex Track Spikes',
                                                                                                                 'Featherlight, rigid speed spikes built for competitive track sprinting.',
                                                                                                                 110.00, 'AP-SHO-SPK-16', true, 'c0000000-0000-0000-0000-000000000002', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             -- --- FOOTWEAR (b0000000-0000-0000-0000-000000000004) ---
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000017', 'Classic Leather Loafers',
                                                                                                                 'Timeless design hand-stitched with premium full-grain Italian leather.',
                                                                                                                 180.00, 'AP-SHO-LOF-17', true, 'b0000000-0000-0000-0000-000000000004', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000018', 'Urban Canvas High-Tops',
                                                                                                                 'Casual, comfortable everyday street sneakers in vintage off-white.',
                                                                                                                 65.00, 'AP-SHO-CAN-18', true, 'b0000000-0000-0000-0000-000000000004', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             -- --- OUTERWEAR (b0000000-0000-0000-0000-000000000005) ---
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000019', 'Summit Parka III',
                                                                                                                 'Heavyweight down jacket rated for sub-zero climates with windproof shell.',
                                                                                                                 280.00, 'AP-OUT-PRK-19', true, 'b0000000-0000-0000-0000-000000000005', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000020', 'All-Weather Shell Jacket',
                                                                                                                 'Gore-Tex windbreaker offering maximum waterproofing in a packable design.',
                                                                                                                 195.00, 'AP-OUT-GXT-20', true, 'b0000000-0000-0000-0000-000000000005', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000021', 'Heritage Denim Jacket',
                                                                                                                 'Rugged raw denim jacket designed to wear in and develop unique fades.',
                                                                                                                 85.00, 'AP-OUT-DNM-21', true, 'b0000000-0000-0000-0000-000000000005', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             -- --- KITCHEN APPLIANCES (b0000000-0000-0000-0000-000000000006) ---
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000022', 'Barista One Espresso Machine',
                                                                                                                 'Semi-automatic espresso maker with integrated burr grinder and steam wand.',
                                                                                                                 699.99, 'HM-KIT-BAR-22', true, 'b0000000-0000-0000-0000-000000000006', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000023', 'CrispAir Digital Air Fryer',
                                                                                                                 '5.8-quart rapid air circulation fryer featuring 8 preset cooking functions.',
                                                                                                                 119.99, 'HM-KIT-AFR-23', true, 'b0000000-0000-0000-0000-000000000006', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000024', 'Precision Immersion Blender',
                                                                                                                 'Multi-speed hand blender with whisk, chopper, and beaker attachments.',
                                                                                                                 59.95, 'HM-KIT-IMB-24', true, 'b0000000-0000-0000-0000-000000000006', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000025', 'Smart Wi-Fi Kettle',
                                                                                                                 'Rapid boil kettle that allows you to set precise temperatures from your phone.',
                                                                                                                 79.00, 'HM-KIT-WKT-25', true, 'b0000000-0000-0000-0000-000000000006', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             -- --- OFFICE FURNITURE (b0000000-0000-0000-0000-000000000007) ---
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000026', 'ErgoFit Mesh Task Chair',
                                                                                                                 'High-back lumbar support chair with adjustable 3D armrests and tilt-lock.',
                                                                                                                 349.00, 'HM-FUR-CHA-26', true, 'b0000000-0000-0000-0000-000000000007', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000027', 'Solid Walnut Standing Desk',
                                                                                                                 'Premium motorized dual-motor height-adjustable desk with memory presets.',
                                                                                                                 749.00, 'HM-FUR-DSK-27', true, 'b0000000-0000-0000-0000-000000000007', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000028', 'Under-Desk Filing Cabinet',
                                                                                                                 'Lockable 3-drawer storage unit designed to slide cleanly under standard desks.',
                                                                                                                 135.00, 'HM-FUR-CAB-28', true, 'b0000000-0000-0000-0000-000000000007', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             -- --- CARDIO EQUIPMENT (b0000000-0000-0000-0000-000000000008) ---
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000029', 'Velocity Foldable Treadmill',
                                                                                                                 'Space-saving connected smart treadmill with custom coaching and workouts.',
                                                                                                                 1200.00, 'SP-FIT-TRD-29', true, 'b0000000-0000-0000-0000-000000000008', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000030', 'AeroCycle Indoor Spin Bike',
                                                                                                                 'Whisper-quiet magnetic resistance exercise bike with tablet holder.',
                                                                                                                 499.00, 'SP-FIT-CYC-30', true, 'b0000000-0000-0000-0000-000000000008', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000031', 'Heavy Duty Jump Rope',
                                                                                                                 'Weighted speed rope designed to burn fat and build cardiovascular endurance.',
                                                                                                                 19.99, 'SP-FIT-JMP-31', true, 'b0000000-0000-0000-0000-000000000008', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             -- --- CAMPING & HIKING (b0000000-0000-0000-0000-000000000009) ---
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000032', 'Outpost 4-Person Dome Tent',
                                                                                                                 'Easy-pitch, weather-guarded tent featuring a spacious interior and rainfly.',
                                                                                                                 149.00, 'SP-CMP-TNT-32', true, 'b0000000-0000-0000-0000-000000000009', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000033', 'Summit 65L Internal Frame Pack',
                                                                                                                 'Heavy-duty multi-day backpacking pack with adjustable suspension layout.',
                                                                                                                 189.99, 'SP-CMP-BAK-33', true, 'b0000000-0000-0000-0000-000000000009', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000034', 'Ultralight Sleeping Pad',
                                                                                                                 'Insulated R-value 4.2 camping pad that packs down to the size of a water bottle.',
                                                                                                                 85.00, 'SP-CMP-PAD-34', true, 'b0000000-0000-0000-0000-000000000009', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000035', 'Survival Cooking Kit',
                                                                                                                 'Compact anodized aluminum pot and pan set with nesting miniature gas stove.',
                                                                                                                 39.95, 'SP-CMP-STV-35', true, 'b0000000-0000-0000-0000-000000000009', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             -- --- ARCHIVED/INACTIVE PRODUCTS ---
                                                                                                             -- Under Smartphones (b0000000-0000-0000-0000-000000000003)
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000036', 'Legacy Tablet 7-inch',
                                                                                                                 'Discontinued slow-processor tablet. Kept in catalog for historical orders.',
                                                                                                                 49.99, 'EL-TAB-LEG-36', false, 'b0000000-0000-0000-0000-000000000003', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             ),
                                                                                                             -- Under Running Shoes (c0000000-0000-0000-0000-000000000002)
                                                                                                             (
                                                                                                                 'e0000000-0000-0000-0000-000000000037', 'Neon Running Shoes V1',
                                                                                                                 'Replaced by modern models. No longer available for sale.',
                                                                                                                 55.00, 'AP-SHO-NEN-37', false, 'c0000000-0000-0000-0000-000000000002', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
                                                                                                             )
    ON CONFLICT (id) DO NOTHING;