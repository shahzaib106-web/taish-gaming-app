// Bundled local data for Taish Gaming v1 (offline-first).
// Pulled 2026-12-08 from taishgaming.com's readable pages into
// data-import/*.json (REPORT.md there). No GTA facts are invented here:
// fields the site does not give are left null / 'Not listed on site'.
// Vehicles: 34 entries from the site's guides (the site stats list 30;
// its guides name more, and cite 277 in-game models). Weapons: 48 of
// the site's 56 (the rest live only in the site's JavaScript-rendered
// database lists). Characters 8/8, tools 31/31, news 99 as listed.
class Vehicle {
  final String name, cls, drive, source;
  final int? price;
  final int seats;
  final bool example;
  const Vehicle(this.name, this.cls, this.price, this.drive, this.seats,
      this.source,
      {this.example = false});
  String get priceLabel =>
      price == null ? 'Price unknown' : '\$${_fmt(price!)}';
  static String _fmt(int v) {
    final s = v.toString();
    final b = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) b.write(',');
      b.write(s[i]);
    }
    return b.toString();
  }
}

const vehicleClasses = [
  'Sports Cars',
  'Super Cars',
  'Muscle Cars',
  'Motorcycles',
  'Off-Road & Trucks',
  'Boats & Watercraft',
  'Aircraft',
  'Emergency & Service',
  'Cycles & Oddities',
];

class Weapon {
  final String name, type, status;
  final bool example;
  const Weapon(this.name, this.type, this.status, {this.example = false});
}

const weaponTypes = [
  'Pistols',
  'SMGs',
  'Rifles',
  'Shotguns',
  'Melee',
  'Heavy & Explosives',
  'Throwables',
];

const vehicles = <Vehicle>[
  Vehicle('Karin Contender', 'Pickup', 29150, 'Not listed on site', 6, 'Taish pickup guide'),
  Vehicle('Vapid Riata', 'Pickup', 11250, 'Not listed on site', 0, 'Taish pickup guide'),
  Vehicle('Declasse Yosemite 1500', 'Pickup', 5750, 'Not listed on site', 0, 'Taish pickup guide'),
  Vehicle('Bravado Bison', 'Pickup', 9000, 'Not listed on site', 0, 'Taish pickup guide'),
  Vehicle('\'84 Declasse Bobcat XL', 'Pickup', 7250, 'Not listed on site', 0, 'Taish pickup guide'),
  Vehicle('Vapid Caracara 4x4', 'Pickup', 18500, 'Not listed on site', 0, 'Taish pickup guide'),
  Vehicle('\'95 Bravado Bison 900', 'Pickup', 7400, 'Not listed on site', 0, 'Taish pickup guide'),
  Vehicle('Bravado Bison 1800', 'Pickup', 8250, 'Not listed on site', 0, 'Taish pickup guide'),
  Vehicle('Vapid Reclaimer', 'Pickup', 10750, 'Not listed on site', 0, 'Taish pickup guide'),
  Vehicle('\'84 Karin Rebel', 'Pickup', 6750, 'Not listed on site', 0, 'Taish pickup guide'),
  Vehicle('Declasse \'81 Walton', 'Pickup', 3400, 'Not listed on site', 0, 'Taish pickup guide'),
  Vehicle('Vapid Montagne Pickup', 'Pickup', 5400, 'Not listed on site', 0, 'Taish pickup guide'),
  Vehicle('Vapid Sandking XL', 'Pickup', 14750, 'Not listed on site', 0, 'Taish pickup guide'),
  Vehicle('Vapid Sandking XT', 'Pickup', 21000, 'Not listed on site', 0, 'Taish pickup guide'),
  Vehicle('Bravado Bison 3800', 'Pickup', 13500, 'Not listed on site', 0, 'Taish pickup guide'),
  Vehicle('Declasse \'86 Rancher', 'Pickup', 4750, 'Not listed on site', 0, 'Taish pickup guide'),
  Vehicle('\'70 Vapid Reclaimer', 'Pickup', 7500, 'Not listed on site', 0, 'Taish pickup guide'),
  Vehicle('Vapid \'70 Ganado', 'Muscle', null, 'Not listed on site', 0, 'Taish early-cars guide'),
  Vehicle('Imponte Turbo Ruiner', 'Vehicle', 6000, 'Not listed on site', 0, 'Taish early-cars guide'),
  Vehicle('Maibatsu \'97 Penumbra FF', 'Sports', null, 'Not listed on site', 0, 'Taish early-cars guide'),
  Vehicle('Annis Elegy \'90', 'Vehicle', null, 'Not listed on site', 0, 'Taish early-cars guide'),
  Vehicle('Pegassi Tempesta', 'Super', null, 'Not listed on site', 0, 'Taish early-cars guide'),
  Vehicle('Progen Royal Ruby Emerus', 'Super', 29000, 'Not listed on site', 0, 'Taish early-cars guide'),
  Vehicle('Pfister Comet S2', 'Vehicle', null, 'Not listed on site', 0, 'Taish early-cars guide'),
  Vehicle('Truffade Thrax', 'Super', null, 'Not listed on site', 0, 'Taish early-cars guide'),
  Vehicle('Progen Purple Drank Emerus', 'Super', 29900, 'Not listed on site', 2, 'Taish vehicle page'),
  Vehicle('Western Nightblade', 'Motorcycle', null, 'Not listed on site', 2, 'taishgaming.com'),
  Vehicle('Mammoth Dodo', 'Seaplane', null, 'Not listed on site', 0, 'taishgaming.com'),
  Vehicle('Cheshire Rebel', 'Pickup', null, 'Not listed on site', 0, 'Taish pickup guide'),
  Vehicle('Smuggler Caracara', 'Pickup', null, 'Not listed on site', 0, 'Taish pickup guide'),
  Vehicle('Truth & Justice Caracara', 'Pickup', null, 'Not listed on site', 0, 'Taish pickup guide'),
  Vehicle('Cultivator Sandking', 'Pickup', null, 'Not listed on site', 0, 'Taish pickup guide'),
  Vehicle('Beer Nuts Yosemite', 'Pickup', null, 'Not listed on site', 0, 'Taish pickup guide'),
  Vehicle('Pegassi Gold Rush Tempesta', 'Sports', null, 'Not listed on site', 0, 'Taish unique-weapons guide'),
];

const weapons = <Weapon>[
  Weapon('Girardi ES9', 'Pistol', 'Officially named by Rockstar', example: false),
  Weapon('Klose K17', 'Pistol', 'Officially named by Rockstar', example: false),
  Weapon('Hawk & Little Morgan Revolvers', 'Revolver', 'Officially named by Rockstar', example: false),
  Weapon('Duke 556', 'Assault rifle', 'Name shown in official gameplay', example: false),
  Weapon('Moreland 850', 'Shotgun', 'Name shown/reported from official gameplay', example: false),
  Weapon('Mustang .357', 'Revolver', 'Name visible in official imagery', example: false),
  Weapon('Nipper .38', 'Compact handgun', 'Name identified from official artwork', example: false),
  Weapon('Capo-branded pistol', 'Handgun', 'Weapon shown, full model name unclear', example: false),
  Weapon('MP5-style SMG', 'Submachine gun', 'Shown, community/press identification', example: false),
  Weapon('AK-style rifle', 'Assault rifle', 'Shown, exact name unconfirmed', example: false),
  Weapon('AR-pattern carbines', 'Rifle/carbine', 'Shown, exact models unconfirmed', example: false),
  Weapon('Double-barrel shotgun', 'Shotgun', 'Shown', example: false),
  Weapon('Tactical semi-auto shotgun', 'Shotgun', 'Shown, model name unconfirmed', example: false),
  Weapon('Bolt-action rifle', 'Rifle', 'Shown, exact model unconfirmed', example: false),
  Weapon('Grenade launcher', 'Heavy weapon', 'Clearly shown', example: false),
  Weapon('Light machine gun', 'Machine gun', 'Shown, exact name unconfirmed', example: false),
  Weapon('Molotov cocktail', 'Throwable', 'Shown in gameplay', example: false),
  Weapon('Baseball bat', 'Melee', 'Listed on taishgaming.com', example: false),
  Weapon('Hammer', 'Melee', 'Listed on taishgaming.com', example: false),
  Weapon('Pool cue', 'Melee', 'Listed on taishgaming.com', example: false),
  Weapon('Minigolf club', 'Melee', 'Listed on taishgaming.com', example: false),
  Weapon('Switchblade', 'Melee', 'Listed on taishgaming.com', example: false),
  Weapon('Hauners H-AT rocket launcher', 'Launcher', 'Free unique weapon — Balsero bunker, SW of Griffin Shooting Range', example: false),
  Weapon('Conspiracist Type 9 SMG', 'SMG', 'Free unique weapon — Balsero bunker', example: false),
  Weapon('Swamp Bait Akulus revolver', 'Revolver', 'Free unique weapon — Hunter\'s Cabin, Pelican Valley', example: false),
  Weapon('Cruel Huntsman\'s SM-69', 'Sniper rifle', 'Free unique weapon — Hunter\'s Cabin, Pelican Valley (back porch)', example: false),
  Weapon('Crabshack VF5 SMG', 'SMG', 'Free unique weapon — Pelican Valley Outpost', example: false),
  Weapon('Donnie\'s H&L .38 revolver', 'Revolver', 'Free unique weapon — Don Gone mission, Donnie\'s car trunk', example: false),
  Weapon('Hunter\'s Laird 350 sniper', 'Sniper rifle', 'Free unique weapon — Roadside encounter south of Hamlet', example: false),
  Weapon('Marabunta Grande Hobo shotgun', 'Shotgun', 'Free unique weapon — Storage facility, Hamlet Pawn Shop', example: false),
  Weapon('Kingfishers W-22 rifle', 'Rifle', 'Free unique weapon — Wetman Bay fishing shack', example: false),
  Weapon('Assassin Nipper .38 pistol', 'Pistol', 'Free unique weapon — Derelict spy vessel, Permit Keys', example: false),
  Weapon('Smuggler Gorse 425 shotgun', 'Shotgun', 'Free unique weapon — Smuggler boat, Permit Keys', example: false),
  Weapon('Drug Mule KZ-59 rifle', 'Rifle', 'Free unique weapon — Sunken speedboat, Riquezas Keys', example: false),
  Weapon('Unpacked Comshot 12 shotgun', 'Shotgun', 'Free unique weapon — House, northwest Key Lento coast', example: false),
  Weapon('Turnt Nipper .38 pistol', 'Pistol', 'Free unique weapon — Crashed paramotor, Bobcat Bight', example: false),
  Weapon('Killtelligence SM-69 sniper', 'Sniper rifle', 'Free unique weapon — Bret Vogel\'s hunt, Mount Kalaga', example: false),
  Weapon('San4San K17 pistol', 'Pistol', 'Free unique weapon — Sound4Sound Studio, Stockyard, Vice City', example: false),
  Weapon('Little Friend W-10 SMG', 'SMG', 'Free unique weapon — Sunlite Motel, Ocean Beach', example: false),
  Weapon('Low Point Nipper .38 pistol', 'Pistol', 'Free unique weapon — Rooftop, payday loans store, Little Cuba, Vice City', example: false),
  Weapon('Internal Affairs FF-SR sniper', 'Sniper rifle', 'Free unique weapon — Crimson Palms Condominiums, Washington Beach', example: false),
  Weapon('FIB SM-69 sniper', 'Sniper rifle', 'Free unique weapon — Wash Haus roof, Washington Beach', example: false),
  Weapon('IAA SMS-01 sniper', 'Sniper rifle', 'Free unique weapon — Aichi Condominiums roof, Washington Beach', example: false),
  Weapon('Russo\'s 1922 pistol', 'Pistol', 'Free unique weapon — President Russo\'s secret bunkers (Project Rumba quest chain)', example: false),
  Weapon('Cold War 556 rifle', 'Rifle', 'Free unique weapon — President Russo\'s secret bunkers (Project Rumba quest chain)', example: false),
  Weapon('Fortune & Son Gorse 425', 'Stubby Shotgun', 'Listed on taishgaming.com', example: false),
  Weapon('Kolt & Associates Vatra', 'SMG', 'Listed on taishgaming.com', example: false),
  Weapon('The Silver 1922', 'Pistol', 'Listed on taishgaming.com', example: false),
];

class GameCharacter {
  final String name, role, desc;
  const GameCharacter(this.name, this.role, this.desc);
}

const characters = <GameCharacter>[
  GameCharacter('Lucia Caminos', 'Protagonist', 'One of GTA VI\'s two central characters; enters the story after time in prison, determined to take control of her prospects. Her signature pistol is the Klose K17.'),
  GameCharacter('Jason Duval', 'Protagonist', 'One of GTA VI\'s two central characters; grew up around grifters, served in the military and became involved with drug runners in the Keys. His signature pistol is the Girardi ES9.'),
  GameCharacter('Cal Hampton', 'Supporting', 'Jason\'s friend in the Keys and an associate of Brian Heder; wary of surveillance, prefers staying home monitoring communications chatter.'),
  GameCharacter('Brian Heder', 'Supporting', 'Old-school smuggler with deep roots and local influence in the Keys; Jason\'s arrangement with him links Jason to the Keys\' criminal work.'),
  GameCharacter('Raul Bautista', 'Supporting', 'Experienced bank robber chasing bigger rewards; seeks people prepared for serious risks. Not confirmed as the main villain.'),
  GameCharacter('Boobie Ike', 'Supporting', 'Vice City businessman with interests in real estate and entertainment, including a strip club and recording studio; supports Dre\'Quan Priest.'),
  GameCharacter('Dre\'Quan Priest', 'Supporting', 'Music businessman developing Only Raw Records with Boobie Ike\'s support; signed Real Dimez.'),
  GameCharacter('Real Dimez', 'Supporting (rap duo - one site profile, two people: Bae-Luxe and Roxy)', 'Rap duo who have known each other since high school, signed to Dre\'Quan Priest\'s Only Raw Records.'),
];

const regions = [
  'Vice City',
  'Leonida Keys',
  'Grassrivers',
  'Port Gellhorn',
  'Ambrosia',
  'Mount Kalaga',
];

class Article {
  final String title, date, read, cat, body;
  const Article(this.title, this.date, this.read, this.cat, this.body);
}

const articles = <Article>[
  Article(
      'GTA 6 Panini Trading Cards: Price, Release Date and What\'s in a Box',
      'Dec 8, 2026',
      '7 min read',
      'News',
      'Featured story; 7 min read; Panini 70-card set, 16-card hobby boxes, retailers list 18 December at \$245-\$300 (no price/date confirmed)'),
  Article(
      'GTA 6 Tops PS Store November Download Charts',
      'Dec 8, 2026',
      'See taishgaming.com/news',
      'News',
      'GTA 6 led the PlayStation Store\'s November PS5 download charts in the US and EU, Sony confirmed on 7 December'),
  Article(
      'GTA 6 Chapter 4 Completion: Only 1 in 10 Tracked Players Has Finished It',
      'Dec 7, 2026',
      'See taishgaming.com/news',
      'News',
      'Only 10.01% of tracked PS5 players had finished Chapter 4 by 3 December 2026'),
  Article(
      'GTA 6 Gift Box Giveaway: How to Enter and What You Win',
      'Dec 6, 2026',
      'See taishgaming.com/news',
      'News',
      'Rockstar supplied ten official GTA 6 gift boxes for an r/GTA6 giveaway running 5-10 December 2026'),
  Article(
      'Does It Snow in GTA 6? What We Know',
      'Dec 6, 2026',
      'See taishgaming.com/news',
      'News',
      'No snow as sold, but files contain an unused snow shader'),
  Article(
      'GTA 6 Passes \$5 Billion in Revenue — and PS5 Did Most of the Heavy Lifting',
      'Dec 5, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'Can You Save Nicole in GTA 6?',
      'Dec 5, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Enters France\'s National Library',
      'Dec 5, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Cellerica Missions: The Storyline Rockstar Almost Cut',
      'Dec 4, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Vice City Dreamin\' Album Coming in March 2027',
      'Dec 4, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 NPCs: More Than 33,000 in Leonida',
      'Dec 3, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'New GTA 6 Merch at the Rockstar Store',
      'Dec 3, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'Turtle Beach Palm Hunt: Win \$25,000 for a GTA 6 Palm Tree',
      'Dec 3, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Third Protagonist: What Rockstar Considered Before Jason and Lucia',
      'Dec 3, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Hyperlapse: A Filmmaker Shot Vice City With the In-Game Phone Camera',
      'Dec 2, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Is 2026\'s Best-Selling Physical Game in the US — With No Disc in the Box',
      'Dec 2, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Thanksgiving Radio Ad Appears With No Patch Note',
      'Dec 2, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Cost Steam Its First November Revenue Drop',
      'Dec 2, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'TIME Names GTA 6 the Best Game of 2026',
      'Dec 2, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Phone Numbers Hide Real Secrets',
      'Dec 2, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'Can You Beat GTA 6 Without Killing Anyone? One Player Just Did',
      'Dec 2, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 PC Port DMCA Takedown: Take-Two Removes 7,800 GitHub Repos',
      'Dec 2, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Crime Calls Drop After Launch, Greensboro Police Say',
      'Dec 1, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Ironman: Player Completes Full Triathlon in 12 Hours 40 Minutes',
      'Dec 1, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Took Over 40% of All PS5 and Xbox Playtime in Its Launch Week',
      'Dec 1, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Players\' Voice: Final Five',
      'Dec 1, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Update 1.003.000: Full Patch Notes & Download Size',
      'Nov 30, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA+ in GTA 6: Benefits, Price & Free Month',
      'Nov 30, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Album Stays No. 1 on the Billboard 200',
      'Nov 29, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 DLC: Rockstar Plans \'Sideways Expansion\' to Add Content Faster',
      'Nov 29, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Graphics Downgrade? Digital Foundry Says the Final Game Looks Better',
      'Nov 28, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 \$100K Golden Bill Is Fake',
      'Nov 28, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Fountain of Youth Location: Where to Find the Stat-Boosting Fountain',
      'Nov 28, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'When Do You See Niko Bellic in GTA 6?',
      'Nov 27, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Unofficial PS5 Frame-Rate Patch Averaged About 45 FPS on Pro',
      'Nov 26, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Jason and Lucia\'s Son: The Twist Rockstar Kept Secret for Years',
      'Nov 26, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Developer Notes: How Rockstar Built Leonida',
      'Nov 26, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Vehicle Physics: How Rockstar Rebuilt Driving From Scratch',
      'Nov 26, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Sound Design: How Rockstar Built a New Audio System for Leonida',
      'Nov 26, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Random Events: Over 1,000 Encounters Explained',
      'Nov 26, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Ghost Ship Easter Egg: How to Get the Cursed Knife',
      'Nov 26, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 PS5 Pro Console: 100 Limited Editions You Can\'t Buy',
      'Nov 26, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'How Many Buildings Can You Enter in GTA 6?',
      'Nov 26, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Cut Features: What Rockstar Removed Before Launch',
      'Nov 25, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 QR Code: What Happens When You Scan It',
      'Nov 25, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 UFO Abduction: How to Find the Aliens and Rescue One From the Secret Lab',
      'Nov 25, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'Steal a Tesla in GTA 6 and the Car Fights Back',
      'Nov 25, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 PS Plus Premium Cloud Streaming: Play on PS5 and PS Portal',
      'Nov 24, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'How to Fight Satan in GTA 6 and Get the Hellspawn Comshot 12',
      'Nov 24, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Missables: What You Can Lose for Good in Chapters 1–4',
      'Nov 24, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Backyard Wrestling: Beat the Gentrifier and Get the Luchador Mask',
      'Nov 24, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Missing Tourists: How to Find the Serial Killer in Port Gellhorn',
      'Nov 24, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Update 1.002.002: Size & Patch Notes',
      'Nov 23, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 PSN Ban: Player Reports 30-Day Suspension for Sharing a Nudist Colony Photo',
      'Nov 23, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'Is GTA 6 Banned in Jordan?',
      'Nov 22, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Plagiarism Accusation: The Custom SMG Decal Explained',
      'Nov 22, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Drug Supply Chain: The Hidden Network Rockstar Mapped',
      'Nov 22, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'Florida Joker Is in GTA 6 — Lawrence Sullivan Is in the Credits',
      'Nov 21, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Sales Hit \$3.79 Billion on Day One',
      'Nov 20, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Red Hulk: The Giant Strawberry Quest Explained',
      'Nov 20, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Japan Version Censored: Nudity and Blood Cut',
      'Nov 20, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 First-Person Mode: The Garage Glitch After Patch 1.003',
      'Nov 20, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Launch Bugs: Prologue Crashes, Lucia Softlock and What to Do',
      'Nov 19, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Festival in Miami: Set Times, Lineup and Tickets for 21 November',
      'Nov 19, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Broke the Internet: How the 212 GB Download Set Records Around the World',
      'Nov 19, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Prostitutes Removed — Rockstar Explains Why',
      'Nov 19, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Soundtrack: The Album Is Out Now',
      'Nov 19, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 FPS and Performance on PS5, PS5 Pro and Xbox',
      'Nov 19, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'PSN Went Down Three Times Around GTA 6\'s Launch',
      'Nov 18, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Is Live in New Zealand as the Global Rollout Begins',
      'Nov 18, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'Sam Houser Breaks His Silence as GTA 6 Launches',
      'Nov 18, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Cheat Codes: 61 Codes, But You Must Finish the Story First',
      'Nov 18, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Breaks the Game-Launch Streaming Record',
      'Nov 18, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 PS5 Update: Install Firmware 14.23 First',
      'Nov 18, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Review Scores: 99 on Metacritic',
      'Nov 18, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 New Zealand Trick: How to Play Early on Xbox and PS5 (Reported)',
      'Nov 18, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'Is GTA 6 Online at Launch? Here\'s What Rockstar Has Confirmed',
      'Nov 16, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Launch Checklist: 5 Things to Do Before November 19',
      'Nov 16, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Macca & Friends: Everything We Know About the In-Game TV Show',
      'Nov 13, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'Is GTA 6 Crossplay?',
      'Nov 10, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Preload Times by Country: PS5 and Xbox Worldwide (2026)',
      'Nov 9, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'How to Preload GTA 6 on PS5 and Xbox: Start Times and Step-by-Step Guide',
      'Nov 7, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Download Size and Storage on PS5 and Xbox',
      'Oct 29, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'Port Gellhorn in GTA 6: Map Location and Chapter 2 Landmarks',
      'Oct 26, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'Who Is Cal Hampton in GTA 6? Everything Rockstar Has Confirmed',
      'Oct 22, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 vs GTA 5: Every Major Difference Confirmed So Far',
      'Oct 22, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Launch Trailer Breakdown',
      'Oct 17, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Weapons: Every Confirmed Gun, Melee Weapon & Gunplay Change',
      'Oct 15, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Radio Stations: Full List, Hosts & How to Listen',
      'Oct 13, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Seaplane Location: Where to Find the Mammoth Dodo',
      'Oct 13, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'Brian Heder: The Smuggler Landlord Keeping Jason Duval on a Short Leash',
      'Oct 13, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Characters Guide: Lucia, Jason & Full Cast',
      'Oct 12, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Leonida Map: Official Download, Regions and Map Size',
      'Oct 12, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Netflix Extended Look: 27 Minutes of Gameplay Breakdown',
      'Oct 12, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Release Date, Platforms and Editions',
      'Oct 12, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Trailer 1 Breakdown: Every Detail, Easter Egg & Hidden Clue',
      'Oct 12, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'Trailer 2 Breakdown: 9 Hidden Details Analyzed',
      'Oct 8, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Map Size in km²: Why There Is No Official Number Yet',
      'Oct 8, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
  Article(
      'GTA 6 Wildlife Guide: Animals in Grassrivers, the Keys and Mount Kalaga',
      'Oct 8, 2026',
      'See taishgaming.com/news',
      'News',
      'As listed on taishgaming.com/news — open the full article on the site for the complete text.'),
];

class Guide {
  final String title, sub;
  final List<String> steps;
  const Guide(this.title, this.sub, this.steps);
}

const guides = <Guide>[
  Guide('GTA 6 Characters Explained: Jason, Lucia and Everyone Revealed', 'Characters • 5 min read', ['Full guide on taishgaming.com — see the site for the complete steps.']),
  Guide('GTA 6 Story and Map: A Spoiler-Free Introduction', 'Getting Started • 2 min read', ['Full guide on taishgaming.com — see the site for the complete steps.']),
  Guide('GTA 6 Map Guide: How to Navigate Vice City and Leonida', 'Locations • 2 min read', ['Full guide on taishgaming.com — see the site for the complete steps.']),
  Guide('GTA 6 Heists and Robberies: Story Jobs, Safes and Vaults', 'Story & Missions', ['Full guide on taishgaming.com — see the site for the complete steps.']),
  Guide('How to Make Money in GTA 6: Economy Guide', 'Money & Economy', ['Full guide on taishgaming.com — see the site for the complete steps.']),
  Guide('GTA 6 Weapons Guide: Where to Start', 'Weapons', ['Full guide on taishgaming.com — see the site for the complete steps.']),
  Guide('Best Pickup Trucks in GTA 6', 'Vehicles', ['Full guide on taishgaming.com — see the site for the complete steps.']),
  Guide('GTA 6 Best Early Cars to Steal and Keep', 'Vehicles', ['Full guide on taishgaming.com — see the site for the complete steps.']),
  Guide('GTA 6 Free Unique Weapons: Early Guide', 'Weapons', ['Full guide on taishgaming.com — see the site for the complete steps.']),
  Guide('GTA 6 first-session guide', 'Getting Started', ['Check your installation and get through your first drive and opening story.']),
  Guide('GTA 6 controls for PS5 and Xbox', 'Controls', ['Look up the default controls for moving, driving and using the in-game phone.']),
  Guide('GTA 6 map guide (homepage guide listing)', 'Locations', ['Find your bearings across Leonida and learn which map to use for your next waypoint.']),
];

// Site Tools page groups, as listed on taishgaming.com/tools (31 tools).
const toolGroups = <String, List<String>>{
  'Maps & Exploration': ['Interactive Satellite Map', '100% Completion Guide', 'Collectibles Finder', 'Location Finder & POIs', 'Map Distance Calculator', 'Day/Night Time Converter', 'Achievements & Trophies Tracker', 'Activities & Hobbies'],
  'Databases & Compare': ['Vehicle Database', 'Vehicle Comparison Duel', 'Mission Database & Finder', 'Weapon Database & Armory', 'Weapon Comparison Duel', 'Properties & Real Estate', 'Vehicle Upgrade Calculator', 'Garage Planner', 'Easter Eggs & Hidden Details'],
  'Financial & Business': ['Money & Goal Calculator', 'Business Profit Calculator', 'Money-Making Method Finder', 'Business Income Calculator', 'Heist Payout Splitter', 'Businesses Database'],
  'Combat & Loadouts': ['Tactical Loadout Builder', 'Weapon DPS Calculator'],
  'AI & Assistance': ['Which GTA 6 Character Are You?', 'Countdown Embed Widget'],
  'Guides & Reference': ['Money Guide', 'Settings Guide', 'Controls Reference', 'Download Time Calculator'],
};

const checklistItems = <String>[
  'Prologue — Vice City (sample)',
  'Meet Jason (sample)',
  'The Set-Up (sample)',
  'First Major Job (sample)',
  'The Fallout (sample)',
  'Strangers & Freaks — Leonida Keys (sample)',
  'Port Gellhorn Deliveries (sample)',
  'Hidden Package — Vice City Beach (sample)',
  'Stunt Jump — Grassrivers (sample)',
  'Easter Egg — Mount Kalaga (sample)',
];

class AppNotification {
  final String title, body, when;
  const AppNotification(this.title, this.body, this.when);
}

const appNotifications = <AppNotification>[
  AppNotification('New vehicle added',
      'A new entry has been added to the vehicle database.', '2h ago'),
  AppNotification('News update',
      'GTA 6 Passes \$5 Billion in Revenue — and PS5 Did Most of the Heavy Lifting',
      '3h ago'),
  AppNotification('Map update',
      'New locations added to the Leonida map.', '5h ago'),
  AppNotification('New guide published',
      "GTA VI Beginner's Guide — a complete start to Leonida.", 'Yesterday'),
];

const disclaimer =
    'Unofficial GTA VI fan companion. Not affiliated with Rockstar Games or Take-Two Interactive.';
const siteDisclaimer =
    'Unofficial GTA VI fan site. Not affiliated with Rockstar Games or Take-Two Interactive.';
