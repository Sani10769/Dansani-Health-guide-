import 'package:flutter/material.dart';

void main() => runApp(const DansaniHealth());

class DansaniHealth extends StatelessWidget {
  const DansaniHealth({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dansani Health',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF087F5B)),
        scaffoldBackgroundColor: const Color(0xFFF5F8F7),
      ),
      home: const HomePage(),
    );
  }
}

class Disease {
  final String group, ha, en, symptomsHa, symptomsEn, causesHa, causesEn;
  final String preventHa, preventEn, careHa, careEn;
  const Disease(this.group, this.ha, this.en, this.symptomsHa, this.symptomsEn,
      this.causesHa, this.causesEn, this.preventHa, this.preventEn,
      this.careHa, this.careEn);
}

const diseases = <Disease>[
  // MATA MASU CIKI (10)
  Disease('Mata Masu Ciki','Zubar jini a lokacin ciki','Bleeding in pregnancy',
    'Jini daga farji, ciwon ciki ko jiri.','Vaginal bleeding, abdominal pain or dizziness.',
    'Zai iya danganta da matsalar ciki, mahaifa ko mahaifar jariri.','May be related to pregnancy or placental complications.',
    'A halarci ANC kuma a guji shan magani ba tare da shawara ba.','Attend antenatal care and avoid self-medication.',
    'A je asibiti nan da nan idan jini ya fito. Kada a jira.','Seek urgent medical assessment for any bleeding.'),
  Disease('Mata Masu Ciki','Hawan jini a ciki','Hypertension in pregnancy',
    'Ciwon kai mai tsanani, gani ya dusashe, kumburi ko wani lokaci babu alama.','Severe headache, blurred vision, swelling; sometimes no symptoms.',
    'Canjin jiki a ciki da wasu abubuwan haɗari.','Pregnancy-related changes and other risk factors.',
    'A duba hawan jini akai-akai a ANC.','Check blood pressure regularly at antenatal visits.',
    'A je asibiti domin auna jini da kulawar ma’aikatan lafiya.','Get prompt clinical assessment and follow the care plan.'),
  Disease('Mata Masu Ciki','Rashin jini','Anaemia in pregnancy',
    'Gajiya, kasala, jiri, bugun zuciya da sauri.','Tiredness, weakness, dizziness and fast heartbeat.',
    'Rashin ƙarfen jini, rashin abinci mai gina jiki ko zubar jini.','Iron deficiency, poor nutrition or blood loss.',
    'Cin abinci mai ƙarfe da shan maganin da aka rubuta a ANC.','Eat iron-rich foods and take prescribed supplements.',
    'A je a gwada jini; a sha magani bisa umarnin likita.','Get a blood test and take prescribed treatment.'),
  Disease('Mata Masu Ciki','Ciwon suga a ciki','Gestational diabetes',
    'Ƙishirwa, yawan fitsari ko babu wata alama.','Thirst, frequent urination or no obvious symptoms.',
    'Canjin sinadaran hormones a lokacin ciki.','Hormonal changes during pregnancy.',
    'Gwajin suga a lokacin da aka tsara, abinci mai kyau da motsa jiki bisa shawara.','Attend screening, eat healthily and exercise as advised.',
    'A bi tsarin abinci, gwaji da magani da ma’aikacin lafiya ya tsara.','Follow the clinician’s diet, monitoring and treatment plan.'),
  Disease('Mata Masu Ciki','Zazzabin cizon sauro','Malaria in pregnancy',
    'Zazzabi, sanyi, ciwon kai, amai da kasala.','Fever, chills, headache, vomiting and weakness.',
    'Cizon sauro mai ɗauke da kwayar malaria.','Bite from an infected mosquito.',
    'Amfani da gidan sauro mai magani da kariyar da ANC ta bayar.','Use insecticide-treated nets and recommended prevention.',
    'A je asibiti domin gwaji da maganin da ya dace da ciki.','Seek testing and pregnancy-safe treatment from a clinician.'),
  Disease('Mata Masu Ciki','Ciwon yoyon fitsari','Urinary tract infection',
    'Zafi yayin fitsari, yawan fitsari ko ciwon ƙasan ciki.','Pain when urinating, frequent urination or lower abdominal pain.',
    'Kwayoyin cuta sun shiga hanyoyin fitsari.','Bacteria entering the urinary tract.',
    'Sha ruwa yadda ya dace kuma kada a riƙe fitsari na dogon lokaci.','Drink adequate water and avoid holding urine for long periods.',
    'A je a yi gwajin fitsari; a sha maganin da aka rubuta.','Get a urine test and take prescribed antibiotics if needed.'),
  Disease('Mata Masu Ciki','Amai mai tsanani','Severe pregnancy vomiting',
    'Amai akai-akai, rashin iya riƙe abinci ko ruwa, fitsari kaɗan.','Repeated vomiting, inability to keep fluids down, reduced urination.',
    'Canjin hormones a farkon ciki; wasu lokuta yana tsananta.','Pregnancy hormone changes; sometimes it becomes severe.',
    'Cin kaɗan-kaɗan akai-akai da bin shawarar ANC.','Eat small frequent meals and follow antenatal advice.',
    'A je asibiti idan ba a iya shan ruwa, akwai jiri ko fitsari ya ragu.','Seek care if unable to drink, dizzy or passing little urine.'),
  Disease('Mata Masu Ciki','Ciwon ƙasan baya','Lower back pain in pregnancy',
    'Ciwo ko taurin baya, musamman bayan tsayuwa.','Back ache or stiffness, often after standing.',
    'Ƙarin nauyi da sauyin yadda jiki yake ɗaukar nauyi.','Extra weight and changes in posture.',
    'A yi motsa jiki mai sauƙi da zama/tsayuwa yadda ya dace.','Gentle activity and good posture may help.',
    'A nemi shawara; a je gaggawa idan akwai zazzabi, rauni ko matsalar fitsari.','Ask a clinician; urgent care for fever, weakness or urinary problems.'),
  Disease('Mata Masu Ciki','Ciwon ƙirji ko numfashi','Chest pain or breathlessness',
    'Ciwon ƙirji, wahalar numfashi ko suma.','Chest pain, difficulty breathing or fainting.',
    'Akwai dalilai da dama, wasu na iya zama masu haɗari.','There are many causes, some potentially serious.',
    'A halarci duba lafiya kuma a sanar da ma’aikacin lafiya duk wata alama.','Attend check-ups and report symptoms.',
    'Wannan gaggawa ce: a nemi taimakon asibiti nan da nan.','This may be an emergency: seek immediate medical help.'),
  Disease('Mata Masu Ciki','Rashin motsin jariri','Reduced fetal movement',
    'Jariri ya rage motsi ko motsinsa ya canza sosai.','Baby moves less than usual or the pattern changes significantly.',
    'Zai iya nuna cewa jariri na buƙatar a duba lafiyarsa.','May indicate the baby needs assessment.',
    'A san yadda jariri ya saba motsi kuma a kai rahoton canji.','Know the baby’s usual movement pattern and report changes.',
    'A je asibiti yanzu domin a duba jariri; kada a jira gobe.','Go to a health facility now; do not wait until tomorrow.'),

  // YARA (10)
  Disease('Yara','Zazzabin cizon sauro','Malaria in children',
    'Zazzabi, sanyi, amai, rashin cin abinci ko kasala.','Fever, chills, vomiting, poor feeding or weakness.',
    'Cizon sauro mai ɗauke da kwayar malaria.','Bite from an infected mosquito.',
    'Gidan sauro mai magani da tsaftace muhalli.','Use treated mosquito nets and keep surroundings clean.',
    'A kai yaro gwaji da wuri; kada a ba shi magani ba tare da shawara ba.','Get prompt testing; avoid giving medicines without advice.'),
  Disease('Yara','Gudawa','Diarrhoea',
    'Yawan bayan gida mai ruwa, wani lokaci amai.','Frequent watery stools, sometimes with vomiting.',
    'Kwayoyin cuta daga ruwa ko abinci marar tsafta.','Germs from unsafe water or contaminated food.',
    'Wanke hannu, tsaftataccen ruwa da abinci mai tsafta.','Handwashing, safe water and hygienic food.',
    'A ba ORS da zinc bisa shawarar ma’aikacin lafiya; gaggawa idan yaro ya kasa sha ko ya rame.','Give ORS and zinc as advised; urgent care if unable to drink or very weak.'),
  Disease('Yara','Ciwon huhu','Pneumonia',
    'Tari, zazzabi, saurin numfashi ko ƙirji na ja ciki.','Cough, fever, fast breathing or chest indrawing.',
    'Kwayoyin cuta kamar bacteria ko virus.','Germs such as bacteria or viruses.',
    'Alluran rigakafi, shayarwa da nisantar hayaƙi.','Vaccination, breastfeeding and avoiding smoke.',
    'A kai yaro asibiti da wuri; wahalar numfashi gaggawa ce.','Seek early care; difficulty breathing is an emergency.'),
  Disease('Yara','Tamowa','Malnutrition',
    'Rashin ƙiba, ramewa, kumburin ƙafa ko rashin kuzari.','Poor growth, wasting, swollen feet or low energy.',
    'Rashin isasshen abinci ko rashin shan/shaƙar sinadaran gina jiki.','Insufficient food or poor nutrient intake/absorption.',
    'Abinci iri-iri, shayarwa zalla watanni shida da ƙarin abinci a kan lokaci.','Balanced food, exclusive breastfeeding for six months and timely complementary feeding.',
    'A kai yaro cibiyar lafiya domin auna girma da samun tsarin ciyarwa.','Visit a health facility for growth assessment and feeding support.'),
  Disease('Yara','Tari da mura','Common cold',
    'Atishawa, majina, tari da ɗan zazzabi.','Sneezing, runny nose, cough and mild fever.',
    'Virus da ke yaɗuwa ta tari, atishawa ko taɓa abubuwa.','Viruses spread through droplets or contaminated hands.',
    'Wanke hannu da nisantar kusanci da masu rashin lafiya.','Handwashing and avoiding close contact with sick people.',
    'A ba yaro ruwa/abinci yadda ya dace; a nemi kulawa idan numfashi ya yi wuya ko zazzabi ya tsananta.','Offer fluids and feeds; seek care for breathing difficulty or worsening fever.'),
  Disease('Yara','Ciwon kunne','Ear infection',
    'Ciwon kunne, zazzabi ko ruwa daga kunne.','Ear pain, fever or discharge from the ear.',
    'Kwayoyin cuta bayan mura ko wasu cututtuka.','Germs, sometimes following a cold.',
    'Rigakafi, shayarwa da guje wa saka abu cikin kunne.','Vaccination, breastfeeding and never inserting objects into the ear.',
    'A kai yaro a duba; kada a zuba magani cikin kunne ba tare da shawara ba.','Have the child examined; do not put drops in without advice.'),
  Disease('Yara','Ƙurajen fata','Skin infection',
    'Ja, kaikayi, ƙuraje, kumburi ko majina.','Redness, itching, sores, swelling or pus.',
    'Kwayoyin cuta ko fungi; wani lokaci rashin tsafta na taimakawa yaɗuwa.','Bacteria or fungi; spread may be helped by poor hygiene.',
    'Tsafta, wanke hannu da kada a raba tawul.','Good hygiene, handwashing and not sharing towels.',
    'A kai yaro a duba idan yana yaɗuwa, yana zafi ko akwai zazzabi.','Seek assessment if spreading, painful or accompanied by fever.'),
  Disease('Yara','Ciwon ido','Eye infection',
    'Ja, kaikayi, hawaye ko datti a ido.','Redness, itching, watering or discharge.',
    'Virus, bacteria ko rashin tsafta.','Viruses, bacteria or poor hygiene.',
    'Wanke hannu da guje wa shafa ido da hannu marar tsabta.','Wash hands and avoid touching eyes with unclean hands.',
    'A tsaftace ido da shawarar ma’aikacin lafiya; gaggawa idan gani ya dusashe ko ido ya ji rauni.','Follow health-worker advice; urgent care for blurred vision or injury.'),
  Disease('Yara','Rashin ruwa a jiki','Dehydration',
    'Baki bushe, fitsari kaɗan, idanu sun zurma ko kasala.','Dry mouth, little urine, sunken eyes or lethargy.',
    'Gudawa, amai, zazzabi ko rashin shan ruwa.','Diarrhoea, vomiting, fever or inadequate fluids.',
    'Ba yaro ruwa da shayarwa akai-akai, musamman lokacin rashin lafiya.','Offer frequent fluids and breastfeeding during illness.',
    'A ba ORS bisa umarni; yaro mai kasala sosai ko kasa sha ya je asibiti gaggawa.','Use ORS as directed; urgent care if very sleepy or unable to drink.'),
  Disease('Yara','Ciwon sikila','Sickle cell disease',
    'Ciwon jiki, kasala, kumburin hannu/ƙafa ko jaundice.','Pain episodes, tiredness, swollen hands/feet or jaundice.',
    'Gadon halittar jini daga iyaye.','An inherited blood condition.',
    'Gwajin sikila, shan ruwa, rigakafi da bin shirin asibiti.','Screening, hydration, vaccination and regular care.',
    'A bi kulawar asibiti; zazzabi ko wahalar numfashi na buƙatar gaggawa.','Follow specialist care; fever or breathing difficulty needs urgent care.'),

  // TSOFAFFI (10)
  Disease('Tsofaffi','Hawan jini','High blood pressure',
    'Yawanci babu alama; wani lokaci ciwon kai ko jiri.','Often no symptoms; sometimes headache or dizziness.',
    'Shekaru, gado, gishiri da wasu yanayin lafiya.','Age, family history, salt intake and other health factors.',
    'A rage gishiri, motsa jiki bisa iko da duba jini akai-akai.','Limit salt, stay active as able and check blood pressure.',
    'A sha magani yadda aka rubuta; kada a daina da kai.','Take prescribed medicine; do not stop it on your own.'),
  Disease('Tsofaffi','Ciwon suga','Diabetes',
    'Ƙishirwa, yawan fitsari, gajiya ko raunin gani.','Thirst, frequent urination, fatigue or blurred vision.',
    'Matsalar yadda jiki ke sarrafa suga.','Problems with how the body regulates blood sugar.',
    'Abinci mai kyau, motsa jiki da gwajin suga.','Healthy eating, activity and regular glucose checks.',
    'A bi tsarin magani da abinci; a duba ƙafa kullum.','Follow treatment and diet plans; check feet daily.'),
  Disease('Tsofaffi','Ciwon gaɓoɓi','Arthritis',
    'Ciwon gaɓoɓi, kumburi ko taurin jiki da safe.','Joint pain, swelling or morning stiffness.',
    'Lalacewar gaɓoɓi ko kumburin su.','Joint wear or inflammation.',
    'Motsa jiki mai sauƙi da kiyaye nauyin jiki.','Gentle exercise and healthy weight.',
    'A nemi shawarar ma’aikacin lafiya kafin amfani da maganin ciwo.','Ask a clinician before using pain medicines.'),
  Disease('Tsofaffi','Shanyewar ɓangaren jiki','Stroke',
    'Fuska ta karkace, hannu ya yi rauni, magana ta rikice.','Face drooping, arm weakness or speech difficulty.',
    'Toshewar jini zuwa ƙwaƙwalwa ko fashewar jijiyar jini.','Blocked blood flow to the brain or bleeding.',
    'Kula da hawan jini, suga da guje wa taba sigari.','Control blood pressure and diabetes; avoid smoking.',
    'GAGGAWA: a kira taimakon gaggawa/je asibiti nan da nan.','EMERGENCY: get to hospital immediately.'),
  Disease('Tsofaffi','Ciwon zuciya','Heart disease',
    'Ciwon ƙirji, numfashi ya yi wuya, gajiya ko kumburin ƙafa.','Chest discomfort, breathlessness, fatigue or swollen legs.',
    'Hawan jini, suga, taba sigari ko matsalar jijiyoyin jini.','High blood pressure, diabetes, smoking or blood-vessel disease.',
    'Abinci mai kyau, motsa jiki bisa shawara da duba lafiya.','Healthy diet, advised activity and regular check-ups.',
    'Ciwon ƙirji ko wahalar numfashi na buƙatar taimakon gaggawa.','Chest pain or severe breathlessness needs emergency care.'),
  Disease('Tsofaffi','Rashin gani saboda ido','Cataract',
    'Gani ya dusashe kamar ana kallon hazo, haske na damun ido.','Cloudy or blurred vision and sensitivity to light.',
    'Sauyin ruwan tabarau na ido da shekaru.','Age-related clouding of the eye lens.',
    'Duba ido akai-akai da kariya daga raunin ido.','Regular eye checks and protection from injury.',
    'Likitan ido zai tantance; tiyata na iya taimakawa.','An eye specialist can assess; surgery may help.'),
  Disease('Tsofaffi','Rashin ƙashi ƙarfi','Osteoporosis',
    'Karyewar ƙashi cikin sauƙi, rage tsayi ko ciwon baya.','Fragile fractures, loss of height or back pain.',
    'Raguwar ƙarfin ƙashi da shekaru.','Age-related loss of bone strength.',
    'Abinci mai calcium da vitamin D, motsa jiki da hana faɗuwa.','Calcium/vitamin D, suitable exercise and fall prevention.',
    'A je a duba ƙashi; likita zai tsara magani idan ya dace.','Get assessed; a clinician can recommend treatment.'),
  Disease('Tsofaffi','Mantuwa mai tsanani','Dementia',
    'Mantuwa da ke ƙaruwa, ruɗani da wahalar ayyukan yau da kullum.','Worsening memory, confusion and difficulty with daily tasks.',
    'Canje-canje a ƙwaƙwalwa; akwai dalilai daban-daban.','Brain changes from several possible causes.',
    'Kula da lafiyar zuciya, motsa kwakwalwa da mu’amala da mutane.','Care for heart health, stay mentally active and socially connected.',
    'A kai mutum a tantance; wasu dalilai na mantuwa ana iya magance su.','Arrange a medical assessment; some causes of memory problems are treatable.'),
  Disease('Tsofaffi','Ciwon koda','Chronic kidney disease',
    'Da farko babu alama; daga baya kumburi, kasala ko canjin fitsari.','Often no early symptoms; later swelling, fatigue or urine changes.',
    'Hawan jini, suga ko wasu cututtukan koda.','High blood pressure, diabetes or other kidney conditions.',
    'Kula da jini da suga, gwajin koda bisa shawara.','Control blood pressure and diabetes; get advised kidney tests.',
    'A je asibiti domin gwaji; kada a sha magungunan gargajiya ko na ciwo ba tare da shawara ba.','Get tested; avoid unapproved remedies or pain medicines.'),
  Disease('Tsofaffi','Faɗuwa da rauni','Falls and injuries',
    'Rauni, ciwo, kumburi ko wahalar tafiya bayan faɗuwa.','Injury, pain, swelling or difficulty walking after a fall.',
    'Rashin daidaito, matsalar gani, magunguna ko haɗarin gida.','Balance or vision problems, medicines or home hazards.',
    'Cire tarkace, sanya haske, takalmi mai riƙo da duba gani.','Remove trip hazards, improve lighting, wear secure shoes and check vision.',
    'A nemi kulawa bayan faɗuwa, musamman bugun kai ko rashin iya tashi.','Seek care after a fall, especially head injury or inability to stand.'),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String query = '';
  String language = 'Hausa';
  final categories = const ['Duka','Mata Masu Ciki','Yara','Tsofaffi'];

  @override
  Widget build(BuildContext context) {
    final filtered = diseases.where((d) {
      final q = query.toLowerCase();
      return q.isEmpty || d.ha.toLowerCase().contains(q) ||
          d.en.toLowerCase().contains(q) || d.group.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF087F5B),
        foregroundColor: Colors.white,
        title: const Text('Dansani Health', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.language),
            onSelected: (v) => setState(() => language = v),
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'Hausa', child: Text('Hausa')),
              PopupMenuItem(value: 'English', child: Text('English')),
              PopupMenuItem(value: 'Duka', child: Text('Hausa + English')),
            ],
          )
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Color(0xFF087F5B),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
            ),
            child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Lafiya ita ce arziki', style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.bold)),
              SizedBox(height: 6),
              Text('Bayanan lafiya ga mata masu ciki, yara da tsofaffi.', style: TextStyle(color: Colors.white)),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: TextField(
              onChanged: (v) => setState(() => query = v),
              decoration: InputDecoration(
                hintText: 'Nemo cuta / Search disease...',
                prefixIcon: const Icon(Icons.search),
                filled: true, fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Wrap(spacing: 8, children: [
              for (final c in categories)
                ChoiceChip(
                  label: Text(c),
                  selected: false,
                  onSelected: (_) => Navigator.push(context, MaterialPageRoute(
                    builder: (_) => CategoryPage(category: c, language: language),
                  )),
                )
            ]),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(14, 4, 14, 18),
              itemCount: filtered.length,
              itemBuilder: (context, i) {
                final d = filtered[i];
                return Card(
                  color: Colors.white,
                  child: ListTile(
                    leading: CircleAvatar(backgroundColor: const Color(0xFFE0F2EC),
                      child: Icon(Icons.health_and_safety, color: Colors.green.shade800)),
                    title: Text(language == 'English' ? d.en : d.ha, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(d.group),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.push(context, MaterialPageRoute(
                      builder: (_) => DetailPage(disease: d, language: language),
                    )),
                  ),
                );
              },
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(10),
            child: Text('Bayanan ilimi ne kawai; ba su maye gurbin shawarar likita ba.',
              textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: Colors.black54)),
          ),
        ],
      ),
    );
  }
}

class CategoryPage extends StatelessWidget {
  final String category, language;
  const CategoryPage({super.key, required this.category, required this.language});
  @override
  Widget build(BuildContext context) {
    final items = category == 'Duka' ? diseases : diseases.where((d) => d.group == category).toList();
    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: items.length,
        itemBuilder: (_, i) {
          final d = items[i];
          return Card(child: ListTile(
            title: Text(language == 'English' ? d.en : d.ha),
            subtitle: Text(d.group),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(context, MaterialPageRoute(
              builder: (_) => DetailPage(disease: d, language: language),
            )),
          ));
        },
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final Disease disease;
  final String language;
  const DetailPage({super.key, required this.disease, required this.language});

  Widget section(String title, String ha, String en) {
    final text = language == 'English' ? en : language == 'Duka' ? '$ha\n\n$en' : ha;
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17, color: Color(0xFF087F5B))),
          const SizedBox(height: 8),
          Text(text, style: const TextStyle(fontSize: 15, height: 1.45)),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final title = language == 'English' ? disease.en : disease.ha;
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          Text(title, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(disease.group, style: const TextStyle(color: Colors.black54)),
          const SizedBox(height: 14),
          section(language == 'English' ? 'Symptoms' : 'Alamomi', disease.symptomsHa, disease.symptomsEn),
          section(language == 'English' ? 'Possible causes' : 'Abubuwan da ke haddasawa', disease.causesHa, disease.causesEn),
          section(language == 'English' ? 'Prevention' : 'Rigakafi', disease.preventHa, disease.preventEn),
          section(language == 'English' ? 'Care and treatment' : 'Kulawa da magani', disease.careHa, disease.careEn),
          const Card(
            color: Color(0xFFFFF3CD),
            child: Padding(
              padding: EdgeInsets.all(14),
              child: Text('Muhimmi: Wannan bayani na ilimi ne kawai. Kada a yi amfani da shi wajen tantance cuta ko fara/tsayar da magani. A tuntubi ma’aikacin lafiya. Idan akwai alamar gaggawa, a je asibiti nan da nan.',
                style: TextStyle(height: 1.4)),
            ),
          ),
        ],
      ),
    );
  }
}
