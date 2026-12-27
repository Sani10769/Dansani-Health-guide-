
import 'package:flutter/material.dart';

void main() {
  runApp(const DansaniHealth());
}

class DansaniHealth extends StatelessWidget {
  const DansaniHealth({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dansani Health',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF00897B),
        scaffoldBackgroundColor: const Color(0xFFF4F8F7),
      ),
      home: const HomePage(),
    );
  }
}

class Disease {
  final String name;
  final String category;
  final String symptoms;
  final String causes;
  final String prevention;
  final String treatment;

  const Disease({
    required this.name,
    required this.category,
    required this.symptoms,
    required this.causes,
    required this.prevention,
    required this.treatment,
  });
}

const diseases = <Disease>[
  Disease(
    name: 'Anaemia in Pregnancy',
    category: 'Mata Masu Ciki',
    symptoms: 'Gajiya, jiri, kasala da kodaddewar fata.',
    causes: 'Rashin iron, folate ko Vitamin B12.',
    prevention: 'Cin abinci mai gina jini da shan iron-folic acid bisa shawarar ANC.',
    treatment: 'A duba jini sannan a yi magani bisa sakamakon gwaji.',
  ),
  Disease(
    name: 'Malaria in Pregnancy',
    category: 'Mata Masu Ciki',
    symptoms: 'Zazzabi, sanyi, ciwon kai da amai.',
    causes: 'Cizon sauro mai ɗauke da kwayar malaria.',
    prevention: 'Amfani da gidan sauro mai magani da IPTp bisa tsarin ANC.',
    treatment: 'A je asibiti domin gwaji da maganin da ya dace da lokacin ciki.',
  ),
  Disease(
    name: 'High Blood Pressure',
    category: 'Mata Masu Ciki',
    symptoms: 'Wani lokaci babu alama; ciwon kai ko ganin haske na iya faruwa.',
    causes: 'Hawan jini yayin ciki.',
    prevention: 'Ziyartar ANC da auna hawan jini akai-akai.',
    treatment: 'Kulawar likita cikin gaggawa, musamman idan akwai alamun pre-eclampsia.',
  ),
  Disease(
    name: 'Pre-eclampsia',
    category: 'Mata Masu Ciki',
    symptoms: 'Ciwon kai mai tsanani, gani ya dusashe, kumburi ko ciwon saman ciki.',
    causes: 'Matsalar hawan jini da wasu gabobin jiki yayin ciki.',
    prevention: 'ANC akai-akai da gano alamomi da wuri.',
    treatment: 'Kulawar gaggawa a asibiti.',
  ),
  Disease(
    name: 'Gestational Diabetes',
    category: 'Mata Masu Ciki',
    symptoms: 'Yawan jin ƙishirwa da fitsari; wani lokaci babu alama.',
    causes: 'Hawan sukarin jini da ya fara yayin ciki.',
    prevention: 'Cin abinci mai kyau, motsa jiki da gwajin sukari.',
    treatment: 'Kulawa da abinci, gwajin sukari da magani bisa umarnin likita.',
  ),
  Disease(
    name: 'Urinary Tract Infection',
    category: 'Mata Masu Ciki',
    symptoms: 'Zafin fitsari, yawan fitsari da ciwon ƙasan ciki.',
    causes: 'Kwayoyin bacteria a hanyoyin fitsari.',
    prevention: 'Shan ruwa da kula da tsafta.',
    treatment: 'Gwajin fitsari da antibiotic da ma'aikacin lafiya ya rubuta.',
  ),
  Disease(
    name: 'Severe Vomiting',
    category: 'Mata Masu Ciki',
    symptoms: 'Amai mai yawa, rashin iya riƙe abinci da ruwa.',
    causes: 'Matsanancin amai na cikin ciki.',
    prevention: 'Cin abinci kaɗan-kaɗan da neman kulawa da wuri.',
    treatment: 'Asibiti na iya ba da ruwa ta jijiya da maganin amai.',
  ),
  Disease(
    name: 'Vaginal Bleeding',
    category: 'Mata Masu Ciki',
    symptoms: 'Zubar jini ta farji a lokacin ciki.',
    causes: 'Dalilai daban-daban, ciki har da matsalar mahaifa ko mahaifar jariri.',
    prevention: 'Babu hanyar da ke hana dukkan dalilai; zuwa ANC yana taimakawa.',
    treatment: 'A je asibiti nan take. Kada a sha magani da kai.',
  ),
  Disease(
    name: 'Ectopic Pregnancy',
    category: 'Mata Masu Ciki',
    symptoms: 'Ciwon ciki gefe guda, zubar jini, jiri ko suma.',
    causes: 'Ciki ya zauna a wajen mahaifa.',
    prevention: 'Babu tabbacin kariya.',
    treatment: 'Gaggawar kulawar asibiti; na iya buƙatar tiyata ko magani na musamman.',
  ),
  Disease(
    name: 'Heartburn in Pregnancy',
    category: 'Mata Masu Ciki',
    symptoms: 'Ƙuna a ƙirji da ɗaci a baki.',
    causes: 'Acid na ciki yana komawa sama.',
    prevention: 'Cin abinci kaɗan-kaɗan da guje wa kwanciya nan take bayan cin abinci.',
    treatment: 'Likita ko pharmacist zai ba da shawarar maganin da ya dace da ciki.',
  ),

  Disease(
    name: 'Malaria in Children',
    category: 'Yara',
    symptoms: 'Zazzabi, rashin cin abinci, amai da kasala.',
    causes: 'Kwayar malaria daga cizon sauro.',
    prevention: 'Gidan sauro mai magani da tsaftace muhalli.',
    treatment: 'Gwajin malaria da magani bisa nauyi da umarnin ma'aikacin lafiya.',
  ),
  Disease(
    name: 'Pneumonia',
    category: 'Yara',
    symptoms: 'Tari, saurin numfashi da wahalar numfashi.',
    causes: 'Kwayoyin bacteria ko virus.',
    prevention: 'Alluran rigakafi, abinci mai kyau da guje wa hayaƙi.',
    treatment: 'A kai yaro asibiti, musamman idan numfashi yana wahala.',
  ),
  Disease(
    name: 'Diarrhoea',
    category: 'Yara',
    symptoms: 'Yawan bayan gida mai ruwa.',
    causes: 'Kwayoyin cuta ko gurbataccen abinci da ruwa.',
    prevention: 'Wanke hannu, tsaftataccen ruwa da abinci.',
    treatment: 'ORS da zinc bisa shawarar ma'aikacin lafiya. Ci gaba da shayarwa.',
  ),
  Disease(
    name: 'Measles',
    category: 'Yara',
    symptoms: 'Zazzabi, tari, jajayen idanu da kuraje.',
    causes: 'Kwayar cutar measles.',
    prevention: 'Allurar rigakafin measles.',
    treatment: 'Kulawar asibiti, ruwa da abinci mai kyau; Vitamin A bisa umarnin likita.',
  ),
  Disease(
    name: 'Severe Malnutrition',
    category: 'Yara',
    symptoms: 'Rashin kiba, sirantar jiki, kumburin ƙafa ko raunin jiki.',
    causes: 'Rashin isasshen abinci ko rashin lafiya mai tsawo.',
    prevention: 'Shayarwa, abinci mai gina jiki da rigakafin cututtuka.',
    treatment: 'A kai yaro cibiyar kula da tamowa cikin gaggawa.',
  ),
  Disease(
    name: 'Anaemia in Children',
    category: 'Yara',
    symptoms: 'Kodaddewar fata, gajiya da rashin kuzari.',
    causes: 'Rashin iron, tsutsotsi ko wasu cututtuka.',
    prevention: 'Abinci mai iron da kula da lafiyar yara.',
    treatment: 'Gwajin jini da magani bisa dalili.',
  ),
  Disease(
    name: 'Worm Infection',
    category: 'Yara',
    symptoms: 'Ciwon ciki, rashin cin abinci ko matsalar girma.',
    causes: 'Tsutsotsi daga gurɓataccen muhalli.',
    prevention: 'Wanke hannu, amfani da bandaki da tsaftar abinci.',
    treatment: 'Maganin tsutsotsi bisa shekarun yaro da shawarwarin lafiya.',
  ),
  Disease(
    name: 'Ear Infection',
    category: 'Yara',
    symptoms: 'Ciwon kunne, zazzabi ko fitar ruwa daga kunne.',
    causes: 'Bacteria ko virus.',
    prevention: 'Rigakafi da guje wa saka abubuwa cikin kunne.',
    treatment: 'A duba kunne a asibiti domin zaɓar magani.',
  ),
  Disease(
    name: 'Asthma',
    category: 'Yara',
    symptoms: 'Wheezing, tari da wahalar numfashi.',
    causes: 'Kumburin hanyoyin iska da abubuwan da ke tayar da asthma.',
    prevention: 'Guje wa hayaƙi, ƙura da abubuwan da ke tayar da ciwon.',
    treatment: 'Inhaler da tsarin kulawa da likita ya tsara.',
  ),
  Disease(
    name: 'Neonatal Jaundice',
    category: 'Yara',
    symptoms: 'Idanu da fata sun yi rawaya.',
    causes: 'Yawan bilirubin a jinin jariri.',
    prevention: 'Duba jariri da wuri bayan haihuwa.',
    treatment: 'A duba bilirubin. Wasu jarirai na buƙatar phototherapy.',
  ),

  Disease(
    name: 'Hypertension',
    category: 'Tsofaffi',
    symptoms: 'Sau da yawa babu alama.',
    causes: 'Hawan jini mai ɗorewa.',
    prevention: 'Rage gishiri, motsa jiki da duba hawan jini.',
    treatment: 'Maganin hawan jini da likita ya rubuta.',
  ),
  Disease(
    name: 'Diabetes',
    category: 'Tsofaffi',
    symptoms: 'Yawan fitsari, ƙishirwa da gajiya.',
    causes: 'Matsalar sarrafa sukarin jini.',
    prevention: 'Abinci mai kyau, motsa jiki da duba sukari.',
    treatment: 'Kulawa da abinci, gwajin sukari da magani bisa shawarar likita.',
  ),
  Disease(
    name: 'Arthritis',
    category: 'Tsofaffi',
    symptoms: 'Ciwon gabobi, kumburi da taurin jiki.',
    causes: 'Lalacewar gabobi ko kumburin su.',
    prevention: 'Motsa jiki mai sauƙi da kiyaye nauyin jiki.',
    treatment: 'Likita zai tsara maganin rage zafi da motsa jiki.',
  ),
  Disease(
    name: 'Stroke',
    category: 'Tsofaffi',
    symptoms: 'Fuska ta karkata, hannu ya kasa ɗagawa ko magana ta rikice.',
    causes: 'Katsewar jini zuwa kwakwalwa ko fashewar jijiyar jini.',
    prevention: 'Kula da hawan jini, sukari da shan taba.',
    treatment: 'Gaggawa! A kai mara lafiya asibiti nan take.',
  ),
  Disease(
    name: 'Heart Disease',
    category: 'Tsofaffi',
    symptoms: 'Ciwon ƙirji, gajiyar numfashi ko bugun zuciya.',
    causes: 'Matsalolin zuciya da jijiyoyin jini.',
    prevention: 'Abinci mai kyau, motsa jiki da duba lafiya.',
    treatment: 'Gwaje-gwaje da magani bisa umarnin likita.',
  ),
  Disease(
    name: 'Osteoporosis',
    category: 'Tsofaffi',
    symptoms: 'Kasusuwa masu rauni da saurin karyewa.',
    causes: 'Raguwar ƙarfin ƙashi.',
    prevention: 'Calcium, Vitamin D da motsa jiki bisa shawarar lafiya.',
    treatment: 'Gwajin ƙashi da magani idan ya dace.',
  ),
  Disease(
    name: 'Cataract',
    category: 'Tsofaffi',
    symptoms: 'Gani ya dusashe ko ya yi hazo.',
    causes: 'Gurɓacewar ruwan tabarau na ido.',
    prevention: 'Duba ido akai-akai da kare ido daga rauni.',
    treatment: 'Tiyatar cataract idan ƙwararren likitan ido ya tabbatar.',
  ),
  Disease(
    name: 'Chronic Kidney Disease',
    category: 'Tsofaffi',
    symptoms: 'Kumburi, gajiya da canjin fitsari; wani lokaci babu alama.',
    causes: 'Ciwon koda mai ɗorewa, sau da yawa saboda diabetes ko hypertension.',
    prevention: 'Kula da sukari da hawan jini.',
    treatment: 'Gwajin koda da kulawar likita.',
  ),
  Disease(
    name: 'Dementia',
    category: 'Tsofaffi',
    symptoms: 'Mantuwa, rikicewa da wahalar gudanar da ayyuka.',
    causes: 'Cututtukan da ke shafar ƙwaƙwalwa.',
    prevention: 'Motsa jiki, hulɗa da mutane da kula da lafiyar zuciya.',
    treatment: 'Binciken likita da tallafin iyali.',
  ),
  Disease(
    name: 'Depression',
    category: 'Tsofaffi',
    symptoms: 'Bakin ciki mai tsawo, rashin sha'awa da matsalar barci.',
    causes: 'Dalilai na jiki, tunani da zamantakewa.',
    prevention: 'Hulɗa da mutane, motsa jiki da neman taimako da wuri.',
    treatment: 'Shawarar ƙwararren lafiya, counselling ko magani idan ya dace.',
  ),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String search = '';

  final categories = const [
    'Mata Masu Ciki',
    'Yara',
    'Tsofaffi',
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = diseases.where((d) {
      return d.name.toLowerCase().contains(search.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Dansani Health',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF00897B),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF00897B), Color(0xFF26A69A)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.health_and_safety,
                      color: Colors.white, size: 45),
                  SizedBox(height: 12),
                  Text(
                    'Welcome to Dansani Health',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Your health information companion.',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            TextField(
              decoration: InputDecoration(
                hintText: 'Search diseases...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) => setState(() => search = value),
            ),
            const SizedBox(height: 22),
            const Text(
              'Health Categories',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...categories.map((category) {
              final count =
                  diseases.where((d) => d.category == category).length;
              return Card(
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFE0F2F1),
                    child: Icon(Icons.medical_services,
                        color: Color(0xFF00897B)),
                  ),
                  title: Text(category,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('$count diseases'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DiseaseListPage(category: category),
                    ),
                  ),
                ),
              );
            }),
            if (search.isNotEmpty) ...[
              const SizedBox(height: 20),
              const Text(
                'Search Results',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              ...filtered.map((d) => DiseaseTile(disease: d)),
              if (filtered.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('No disease found.'),
                ),
            ],
            const SizedBox(height: 20),
            const Text(
              'Health Notice',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const Text(
              'This app provides health education, not a medical diagnosis. '
              'Seek qualified medical care for diagnosis and treatment. '
              'Emergency symptoms require immediate hospital attention.',
              style: TextStyle(color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}

class DiseaseListPage extends StatelessWidget {
  final String category;

  const DiseaseListPage({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final list = diseases.where((d) => d.category == category).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(category),
        backgroundColor: const Color(0xFF00897B),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: list.length,
        itemBuilder: (context, index) =>
            DiseaseTile(disease: list[index]),
      ),
    );
  }
}

class DiseaseTile extends StatelessWidget {
  final Disease disease;

  const DiseaseTile({super.key, required this.disease});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: const Icon(Icons.medical_information,
            color: Color(0xFF00897B)),
        title: Text(disease.name,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(disease.category),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DiseaseDetailPage(disease: disease),
          ),
        ),
      ),
    );
  }
}

class DiseaseDetailPage extends StatelessWidget {
  final Disease disease;

  const DiseaseDetailPage({super.key, required this.disease});

  Widget section(String title, String content, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: const Color(0xFF00897B)),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(content, style: const TextStyle(fontSize: 15)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(disease.name),
        backgroundColor: const Color(0xFF00897B),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(15),
        children: [
          section('Symptoms / Alamomi', disease.symptoms, Icons.sick),
          section('Causes / Dalilai', disease.causes, Icons.help_outline),
          section('Prevention / Kariya', disease.prevention, Icons.shield),
          section('Treatment / Magani', disease.treatment, Icons.medication),
          const Card(
            color: Color(0xFFFFF3E0),
            child: Padding(
              padding: EdgeInsets.all(15),
              child: Text(
                'Important: Do not use medicines without appropriate '
                'professional advice. This information is educational only.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
