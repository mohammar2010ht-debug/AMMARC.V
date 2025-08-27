<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>دليل السيرة الذاتية التفاعلي</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Tajawal:wght@400;500;700&display=swap" rel="stylesheet">
    <!-- Chosen Palette: Calm Harmony (Warm Neutrals with Sage Green Accent) -->
    <!-- Application Structure Plan: A single-page application with a fixed sidebar for navigation (right-aligned for RTL) and a main content area. This structure breaks down the CV creation process into manageable, user-selectable sections, transforming a static template into an interactive guide. The user can easily navigate between sections like 'Experience' and 'Skills' to get targeted advice and examples. This is more user-friendly than a long, linear document. -->
    <!-- Visualization & Content Choices: 
        - Report Info: CV sections (Summary, Experience, Skills). Goal: Guide and engage. Method: Interactive text blocks, togglable tips, example carousels. Interaction: Clicks/hovers reveal more info. Justification: Makes learning the template's rules active, not passive.
        - Report Info: Skills list. Goal: Visualize skill balance. Viz/Presentation Method: Radar Chart. Interaction: Tooltips on hover show skill names. Justification: Adds a modern, visual "wow" factor to the abstract concept of a skillset, making it more memorable and easier to self-assess. Library/Method: Chart.js (Canvas). -->
    <!-- CONFIRMATION: NO SVG graphics used. NO Mermaid JS used. -->
    <style>
        body {
            font-family: 'Tajawal', sans-serif;
            scroll-behavior: smooth;
        }
        .chart-container {
            position: relative;
            width: 100%;
            max-width: 500px;
            margin-left: auto;
            margin-right: auto;
            height: 320px;
        }
        @media (min-width: 768px) {
            .chart-container {
                height: 400px;
            }
        }
        .nav-link {
            transition: all 0.3s ease;
        }
        .nav-link.active {
            background-color: #4A5568;
            color: #F7FAFC;
            transform: scale(1.05);
        }
        ::-webkit-scrollbar {
            width: 8px;
        }
        ::-webkit-scrollbar-track {
            background: #F1F5F9;
        }
        ::-webkit-scrollbar-thumb {
            background: #94A3B8;
            border-radius: 10px;
        }
        ::-webkit-scrollbar-thumb:hover {
            background: #64748B;
        }
    </style>
</head>
<body class="bg-stone-100 text-gray-800">

    <div class="flex flex-col md:flex-row">
        
        <aside class="w-full md:w-64 bg-gray-800 text-white p-6 md:min-h-screen md:sticky md:top-0">
            <h1 class="text-2xl font-bold mb-8 text-center">أقسام السيرة الذاتية</h1>
            <nav id="navigation" class="space-y-3">
                <a href="#contact" class="nav-link block w-full text-right p-3 rounded-lg hover:bg-gray-700">١. معلومات الاتصال</a>
                <a href="#summary" class="nav-link block w-full text-right p-3 rounded-lg hover:bg-gray-700">٢. الملخص المهني</a>
                <a href="#experience" class="nav-link block w-full text-right p-3 rounded-lg hover:bg-gray-700">٣. الخبرة المهنية</a>
                <a href="#education" class="nav-link block w-full text-right p-3 rounded-lg hover:bg-gray-700">٤. التعليم</a>
                <a href="#skills" class="nav-link block w-full text-right p-3 rounded-lg hover:bg-gray-700">٥. المهارات</a>
                <a href="#courses" class="nav-link block w-full text-right p-3 rounded-lg hover:bg-gray-700">٦. الدورات والشهادات</a>
            </nav>
        </aside>

        <main class="flex-1 p-6 md:p-10">
            <header class="mb-10 text-center">
                <h1 class="text-4xl font-bold text-gray-900">دليلك التفاعلي لبناء سيرة ذاتية احترافية</h1>
                <p class="mt-2 text-lg text-gray-600">اتبع الخطوات والنصائح في كل قسم لإنشاء سيرة ذاتية تبرز مهاراتك وخبراتك.</p>
            </header>

            <section id="contact" class="mb-12 bg-white p-8 rounded-xl shadow-lg">
                <h2 class="text-3xl font-bold mb-6 border-b-2 border-gray-200 pb-3">١. معلومات الاتصال</h2>
                <p class="mb-6 text-gray-600">ابدأ بمعلوماتك الأساسية. يجب أن تكون واضحة ومباشرة ليسهل على مسؤول التوظيف التواصل معك. تأكد من استخدام بريد إلكتروني احترافي ورابط محدّث لملفك على LinkedIn.</p>
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div class="bg-stone-50 p-4 rounded-lg flex items-center gap-4">
                        <span class="text-2xl">👤</span>
                        <div>
                            <h3 class="font-bold">الاسم الكامل</h3>
                            <p class="text-sm text-gray-500">اكتب اسمك الأول واسم العائلة بوضوح.</p>
                        </div>
                    </div>
                    <div class="bg-stone-50 p-4 rounded-lg flex items-center gap-4">
                        <span class="text-2xl">📞</span>
                        <div>
                            <h3 class="font-bold">رقم الهاتف</h3>
                            <p class="text-sm text-gray-500">تأكد من أنه رقم فعال ومتاح.</p>
                        </div>
                    </div>
                    <div class="bg-stone-50 p-4 rounded-lg flex items-center gap-4">
                        <span class="text-2xl">✉️</span>
                        <div>
                            <h3 class="font-bold">البريد الإلكتروني</h3>
                            <p class="text-sm text-gray-500">مثال: ahmad.ali@email.com</p>
                        </div>
                    </div>
                    <div class="bg-stone-50 p-4 rounded-lg flex items-center gap-4">
                        <span class="text-2xl">📍</span>
                        <div>
                            <h3 class="font-bold">الموقع الجغرافي</h3>
                            <p class="text-sm text-gray-500">اذكر المدينة والدولة فقط.</p>
                        </div>
                    </div>
                </div>
            </section>

            <section id="summary" class="mb-12 bg-white p-8 rounded-xl shadow-lg">
                <h2 class="text-3xl font-bold mb-6 border-b-2 border-gray-200 pb-3">٢. الملخص المهني</h2>
                <p class="mb-6 text-gray-600">هذا هو الانطباع الأول الذي تتركه. اكتب فقرة موجزة (3-4 أسطر) تسلط الضوء على أهم خبراتك ومهاراتك وأهدافك. اجعلها مخصصة للوظيفة التي تتقدم إليها.</p>
                <div class="bg-stone-50 border-r-4 border-teal-600 p-6 rounded-lg">
                    <h3 class="font-bold mb-2">مثال تفاعلي:</h3>
                    <blockquote id="summary-example" class="text-gray-700 italic"></blockquote>
                    <button id="change-summary-btn" class="mt-4 bg-teal-600 text-white px-4 py-2 rounded-lg hover:bg-teal-700 transition">عرض مثال آخر</button>
                </div>
            </section>

            <section id="experience" class="mb-12 bg-white p-8 rounded-xl shadow-lg">
                <h2 class="text-3xl font-bold mb-6 border-b-2 border-gray-200 pb-3">٣. الخبرة المهنية</h2>
                <p class="mb-6 text-gray-600">اذكر خبراتك بترتيب زمني عكسي (الأحدث أولاً). ركز على الإنجازات القابلة للقياس بدلاً من مجرد سرد المهام. استخدم أفعالاً قوية لوصف مساهماتك.</p>
                <div class="border-r-2 border-gray-200 pr-6 space-y-8">
                    <div class="relative">
                        <div class="absolute top-1 right-[-26px] h-4 w-4 bg-teal-600 rounded-full"></div>
                        <h3 class="text-xl font-bold">مدير تسويق | شركة النمو الرقمي</h3>
                        <p class="text-sm text-gray-500 mb-2">يناير 2020 - حتى الآن | الرياض، السعودية</p>
                        <ul class="list-disc list-inside space-y-1 text-gray-700">
                            <li>قمت بزيادة عدد العملاء المحتملين بنسبة 40% خلال عام واحد عبر حملات إعلانية مستهدفة.</li>
                            <li>أدرت فريقًا مكونًا من 5 مسوقين وحسّنت من إنتاجية الفريق بنسبة 25%.</li>
                            <li>طورت استراتيجية محتوى جديدة أدت إلى زيادة التفاعل على وسائل التواصل الاجتماعي بنسبة 60%.</li>
                        </ul>
                    </div>
                    <div class="relative">
                        <div class="absolute top-1 right-[-26px] h-4 w-4 bg-teal-600 rounded-full"></div>
                        <h3 class="text-xl font-bold">أخصائي تسويق | شركة حلول الويب</h3>
                        <p class="text-sm text-gray-500 mb-2">يونيو 2017 - ديسمبر 2019 | جدة، السعودية</p>
                        <ul class="list-disc list-inside space-y-1 text-gray-700">
                            <li>ساهمت في إدارة حملات البريد الإلكتروني التي حققت معدل فتح 20% أعلى من متوسط الصناعة.</li>
                            <li>حللت بيانات السوق وقدمت تقارير ساعدت في اتخاذ قرارات استراتيجية.</li>
                        </ul>
                    </div>
                </div>
            </section>
            
            <section id="education" class="mb-12 bg-white p-8 rounded-xl shadow-lg">
                <h2 class="text-3xl font-bold mb-6 border-b-2 border-gray-200 pb-3">٤. التعليم</h2>
                <p class="mb-6 text-gray-600">اذكر مؤهلاتك الأكاديمية بترتيب زمني عكسي. ليس من الضروري ذكر المعدل التراكمي إلا إذا كان مرتفعًا ومميزًا.</p>
                <div class="bg-stone-50 p-6 rounded-lg">
                    <h3 class="text-xl font-bold">بكالوريوس في إدارة الأعمال - تخصص تسويق</h3>
                    <p class="text-gray-700">جامعة الملك سعود</p>
                    <p class="text-sm text-gray-500">تخرج: يونيو 2017 | الرياض، السعودية</p>
                </div>
            </section>

            <section id="skills" class="mb-12 bg-white p-8 rounded-xl shadow-lg">
                <h2 class="text-3xl font-bold mb-6 border-b-2 border-gray-200 pb-3">٥. المهارات</h2>
                <p class="mb-6 text-gray-600">قسّم مهاراتك إلى فئات لتسهيل قراءتها. كن صادقًا في تقييمك لمستوى إتقانك. هذا الرسم البياني هو طريقة مرئية وجذابة لعرض توازن مهاراتك.</p>
                <div class="grid grid-cols-1 md:grid-cols-2 gap-8 items-center">
                    <div>
                        <h3 class="text-xl font-bold mb-4">المهارات الفنية والشخصية</h3>
                        <div class="mb-4">
                            <h4 class="font-semibold">فنية:</h4>
                            <div class="flex flex-wrap gap-2 mt-2">
                                <span class="bg-teal-100 text-teal-800 px-3 py-1 rounded-full text-sm">Google Analytics</span>
                                <span class="bg-teal-100 text-teal-800 px-3 py-1 rounded-full text-sm">SEO/SEM</span>
                                <span class="bg-teal-100 text-teal-800 px-3 py-1 rounded-full text-sm">Microsoft Office</span>
                                <span class="bg-teal-100 text-teal-800 px-3 py-1 rounded-full text-sm">Canva</span>
                            </div>
                        </div>
                        <div>
                            <h4 class="font-semibold">شخصية:</h4>
                            <div class="flex flex-wrap gap-2 mt-2">
                                <span class="bg-stone-200 text-stone-800 px-3 py-1 rounded-full text-sm">القيادة</span>
                                <span class="bg-stone-200 text-stone-800 px-3 py-1 rounded-full text-sm">التواصل الفعال</span>
                                <span class="bg-stone-200 text-stone-800 px-3 py-1 rounded-full text-sm">حل المشكلات</span>
                                <span class="bg-stone-200 text-stone-800 px-3 py-1 rounded-full text-sm">العمل الجماعي</span>
                            </div>
                        </div>
                    </div>
                    <div class="chart-container">
                        <canvas id="skillsChart"></canvas>
                    </div>
                </div>
            </section>

            <section id="courses" class="bg-white p-8 rounded-xl shadow-lg">
                <h2 class="text-3xl font-bold mb-6 border-b-2 border-gray-200 pb-3">٦. الدورات والشهادات</h2>
                <p class="mb-6 text-gray-600">أضف أي شهادات مهنية أو دورات تدريبية ذات صلة بالوظيفة. هذا يظهر التزامك بالتعلم والتطوير المستمر.</p>
                <ul class="space-y-4">
                    <li class="bg-stone-50 p-4 rounded-lg">
                        <p class="font-bold">شهادة التسويق الرقمي المعتمدة</p>
                        <p class="text-sm text-gray-500">Google Digital Garage - 2021</p>
                    </li>
                    <li class="bg-stone-50 p-4 rounded-lg">
                        <p class="font-bold">دورة متقدمة في إدارة المشاريع (PMP)</p>
                        <p class="text-sm text-gray-500">معهد إدارة المشاريع (PMI) - 2022</p>
                    </li>
                </ul>
            </section>
        </main>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function () {
            
            const summaryExamples = [
                "مسوق رقمي شغوف يتمتع بخبرة 5 سنوات في تطوير وتنفيذ استراتيجيات التسويق الناجحة. متخصص في تحسين محركات البحث (SEO) والتسويق عبر وسائل التواصل الاجتماعي، وأبحث عن فرصة للمساهمة في نمو شركة مبتكرة.",
                "مطور برمجيات بخبرة تزيد عن 7 سنوات في بناء تطبيقات الويب باستخدام JavaScript و React.js. لدي سجل حافل في تسليم مشاريع عالية الجودة في الوقت المحدد، وأسعى للانضمام إلى فريق يركز على التحديات التقنية.",
                "مدير مبيعات ناجح يمتلك خبرة 10 سنوات في قيادة الفرق وتحقيق أهداف المبيعات. متخصص في بناء علاقات قوية مع العملاء وتطوير استراتيجيات المبيعات. أبحث عن منصب قيادي في شركة رائدة."
            ];
            let currentSummaryIndex = 0;
            const summaryElement = document.getElementById('summary-example');
            const changeSummaryBtn = document.getElementById('change-summary-btn');

            function updateSummary() {
                summaryElement.textContent = summaryExamples[currentSummaryIndex];
            }

            changeSummaryBtn.addEventListener('click', () => {
                currentSummaryIndex = (currentSummaryIndex + 1) % summaryExamples.length;
                updateSummary();
            });

            updateSummary();

            const ctx = document.getElementById('skillsChart').getContext('2d');
            const skillsChart = new Chart(ctx, {
                type: 'radar',
                data: {
                    labels: ['القيادة', 'التواصل', 'حل المشكلات', 'الإبداع', 'التحليل'],
                    datasets: [{
                        label: 'تقييم المهارات الشخصية',
                        data: [8, 9, 7, 8, 9],
                        backgroundColor: 'rgba(74, 222, 128, 0.2)',
                        borderColor: 'rgba(22, 163, 74, 1)',
                        pointBackgroundColor: 'rgba(22, 163, 74, 1)',
                        pointBorderColor: '#fff',
                        pointHoverBackgroundColor: '#fff',
                        pointHoverBorderColor: 'rgba(22, 163, 74, 1)'
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    scales: {
                        r: {
                            angleLines: {
                                color: 'rgba(0, 0, 0, 0.1)'
                            },
                            grid: {
                                color: 'rgba(0, 0, 0, 0.1)'
                            },
                            pointLabels: {
                                font: {
                                    family: "'Tajawal', sans-serif",
                                    size: 14
                                },
                                color: '#333'
                            },
                            ticks: {
                                backdropColor: 'transparent',
                                stepSize: 2,
                                font: {
                                    size: 10
                                }
                            },
                            suggestedMin: 0,
                            suggestedMax: 10
                        }
                    },
                    plugins: {
                        legend: {
                            labels: {
                                font: {
                                    family: "'Tajawal', sans-serif",
                                    size: 14
                                }
                            }
                        }
                    }
                }
            });

            const navLinks = document.querySelectorAll('.nav-link');
            const sections = document.querySelectorAll('main section');

            const observerOptions = {
                root: null,
                rootMargin: '0px',
                threshold: 0.5
            };

            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        navLinks.forEach(link => {
                            link.classList.remove('active');
                            if (link.getAttribute('href').substring(1) === entry.target.id) {
                                link.classList.add('active');
                            }
                        });
                    }
                });
            }, observerOptions);

            sections.forEach(section => {
                observer.observe(section);
            });
            
            navLinks.forEach(link => {
                link.addEventListener('click', (e) => {
                    e.preventDefault();
                    const targetId = link.getAttribute('href');
                    document.querySelector(targetId).scrollIntoView({
                        behavior: 'smooth'
                    });
                });
            });
        });
    </script>

</body>
</html>
