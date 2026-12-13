#set document(title: "동역학의 수학적 구조와 학습")
#set page(paper: "a4", margin: (x: 22mm, y: 21mm), numbering: "1")
#set text(lang: "ko", size: 10.5pt, font: ("Libertinus Serif", "Noto Serif CJK KR", "Malgun Gothic", "Apple SD Gothic Neo"))
#set par(leading: 0.72em)
#set list(spacing: 0.32em)
#let ink = rgb("#163853")
#let teal = rgb("#006f6a")
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  block(above: 0pt, below: 12pt, text(fill: ink, size: 19pt, it))
}
#show heading.where(level: 2): set text(fill: teal, size: 14pt)
#show heading.where(level: 3): set text(fill: ink, size: 12pt)
#let question(body) = block(width: 100%, fill: rgb("#edf6f4"), inset: 10pt, stroke: (left: 2pt + teal), body)
#let evidence(body) = block(above: 3pt, below: 5pt, sticky: true)[
  #set text(size: 9pt, fill: ink)
  #show link: set text(fill: teal, weight: "bold")
  #body
]
#let matrix-table(widths, ..cells) = {
  set text(size: 9.3pt)
  table(columns: widths, inset: 5pt, align: left + horizon,
    stroke: 0.4pt + rgb("#cbd8de"),
    fill: (x, y) => if y == 0 { rgb("#dbe9ee") } else if calc.even(y) { rgb("#f5f8fa") },
    ..cells,
  )
}

#text(size: 25pt, fill: ink, weight: "bold")[동역학의 수학적 구조와 학습]
#v(5pt)
#text(size: 14pt, fill: teal)[공간과 기하에서 수리물리, 통계적 의사결정, 생성과 제어까지]

*Mathematical Structures of Dynamics and Learning* \
_From Geometry and Mathematical Physics to Statistical Decision, Generation and Control_

#question[어떤 공간에서 무엇이 움직이는가? 그 운동을 결정하는 법칙을 모를 때는 어떻게 추정하며, 원하는 분포나 행동을 실현하려면 어떤 함수를 학습해야 하는가?]

선형대수, 해석학, 대수학, 미분기하, 측도론, 함수해석학의 기초를 익힌 독자를 대상으로 한다. 물리와 통계, 제어와 머신러닝의 용어는 각 문제가 처음 등장할 때 도입한다.

앞의 다섯 부는 #link("https://github.com/HisameOgasahara/TempMath/blob/main/mathematical_interface_dynamics_by_level(1).md")[기존 문서 「수학의 공통 인터페이스 — 동역학의 대상에서 층위별 축약까지」]의 다섯 질문을 따른다. 이후 같은 수학적 구조가 추론, 설계, 학습에서 어떻게 쓰이는지 추적한다.

== 문헌 읽는 법

각 절의 문헌 번호를 누르면 문헌으로, 문헌 아래 절 번호를 누르면 본문으로 이동한다. A는 표준 교재와 강의자료, B는 핵심 원전, C는 분야 간 연결 문헌, D는 응용과 후속 검증을 뜻한다. 문자는 문헌의 역할을 표시한다. 출판 상태는 서지 항목에서 따로 밝힌다.

*저자의 해석*은 이 문서가 제안한 분류나 비교를 뜻한다. 인접한 문헌은 그 분류에 사용한 개별 개념의 근거다.

== 프로젝트 전체의 흐름

#matrix-table((1fr,2.5fr),
  table.header([단계], [근본적인 질문]),
  [대상], [무엇이 변하는가?],
  [구조], [어떤 변화가 가능하며 어떻게 측정하는가?],
  [법칙], [무엇이 실제 운동을 결정하는가?],
  [표현], [같은 운동을 어떤 수학적 객체로 기술할 수 있는가?],
  [축약], [무엇을 남기고 무엇을 제거할 수 있는가?],
  [추론], [모르는 법칙을 어떻게 알아내는가?],
  [설계], [원하는 운동을 어떻게 만들어내는가?],
  [학습], [유한한 경험으로 필요한 함수와 법칙을 어떻게 획득하는가?],
  [생성], [원하는 확률분포를 어떻게 실현하는가?],
  [행동], [원하는 결과를 얻는 의사결정을 어떻게 학습하는가?],
)

#pagebreak()

== 전체 연결도

화살표는 앞에서 얻은 구조를 다음 문제에 활용하는 방향을 표시한다. 각 연결의 성격은 동치, 유도, 일반화, 근사, 구조적 유사성으로 구분한다.
#align(center)[
  #let node(body) = block(width: 100%, inset: 6pt, radius: 3pt, fill: rgb("#eaf1f5"), body)
  #let down = block(width: 100%, text(fill: teal)[↓])
  #node[I. 동역학의 대상 → II. 공간과 기하구조 → III. 운동법칙의 구성]
  #down
  #node[IV. 동역학의 층위별 표현 → V. 분석과 축약]
  #down
  #grid(columns: (1fr, 1fr), gutter: 5pt,
    node[II. 정보기하와 수송기하], node[III. 해석역학],
    node[IV. 확률과정과 연산자], node[V. 유효 동역학과 통계역학])
  #down
  #node[VI. 확률분포의 기하와 동역학]
  #down
  #grid(columns: (1fr, 1fr), gutter: 5pt,
    node[VII. 통계적 추론과 의사결정], node[VIII. 제어와 최적제어],
    down, [↘ #h(8pt) ↓],
    node[IX. 함수근사와 학습], node[X. 확률제어와 순차적 의사결정],
    [VI + IX ↓], [IX + X ↓],
    node[XI. 생성모델], node[XII. 강화학습])
  #down
  #node[XIII. 생성과 제어의 통합]
  #down
  #node[XIV. World Model · VLA · Agent]
]
분포를 만드는 법칙을 학습하는 문제는 VI와 IX에서, 행동을 선택하는 규칙을 학습하는 문제는 IX와 X에서 합류한다. X에서는 VII의 순차적 의사결정과 VIII의 제어를 함께 사용한다.
#pagebreak()
#outline(title: [전체 목차], depth: 1)
= Part 0. 문제의 제시 — 왜 이 수학들이 필요한가

#question[두 우물 중 한쪽에 갇힌 입자가 열잡음 속에서 움직인다. 입자의 운동을 관측할 수 있고 외부에서 힘을 가할 수도 있다. 원하는 분포를 만드는 문제와 적은 비용으로 반대편에 도달하게 하는 문제는 무엇을 공유하는가?]

=== 0.1 운동하는 물리계 <sec-0-1>

#evidence[#link(<ref-A1>)[A1] · #link(<ref-A4>)[A4]  입자의 경로와 열환경을 포함한 확률모형은 필요한 초기 정보가 다르다.]

- 상태와 운동
- 외부 환경과 상호작용
- 결정론과 불확실성

=== 0.2 세 가지 방향의 문제 <sec-0-2>

#evidence[#link(<ref-A5>)[A5] · #link(<ref-A8>)[A8]  저자의 해석 · 관측된 운동에서 힘을 복원하는 문제와 누적비용을 최소화하는 정책 설계를 구분한다.]

- Forward problem — 법칙에서 결과를 계산
- Inverse problem — 관측 결과에서 원인이나 법칙을 추정
- Design and optimization — 원하는 결과를 실현할 법칙이나 입력을 설계

=== 0.3 최종적으로 해결하려는 두 문제 <sec-0-3>

#evidence[#link(<ref-A7>)[A7] · #link(<ref-A13>)[A13]  저자의 해석 · 분포 생성과 정책 학습을 두 종착지로 놓는 것은 이 문서의 구성이다.]

- 원하는 데이터의 확률분포를 생성하는 문제
- 원하는 행동을 실현하는 정책을 학습하는 문제

=== 0.4 전체를 관통하는 공통 예제 <sec-0-4>

#evidence[#link(<ref-A4>)[A4] · #link(<ref-A9>)[A9]  저자의 해석 · Double-well과 LQR을 함께 사용하는 것은 이 문서의 예제 선택이다.]

- Double-well potential
- Langevin dynamics
- 분포 생성
- 최적제어와 정책 학습

= Part I. 무엇이 동역학의 대상인가

#question[같은 계에서 운동하는 상태, 운동을 표현하는 객체, 우리가 선택하거나 추정할 함수를 구별한다.]

=== 1.1 시간에 따라 변하는 수학적 객체 <sec-1-1>

#evidence[#link(<ref-A1>)[A1] · #link(<ref-A9>)[A9]  물리적 상태와 그 상태에서 평가한 미래비용은 역할이 다르다.]

- Configuration
- Phase-space state
- Field와 Function
- Probability distribution
- Observable
- HJ generating function
- HJB value function

=== 1.2 분야에 따라 선택되는 대상 <sec-1-2>

#evidence[#link(<ref-A1>)[A1] · #link(<ref-C3>)[C3] · #link(<ref-C4>)[C4]  저자의 해석 · 분야별 대상을 같은 질문으로 비교한다.]

- 라그랑주역학과 해밀턴역학
- 장론과 연속체역학
- 정보기하와 수송기하
- 제어이론
- 통계적 모델과 학습 모델

=== 1.3 순간적인 객체와 경로 전체 <sec-1-3>

#evidence[#link(<ref-C7>)[C7]  시간별 분포만으로 경로 전체의 결합법칙이 결정되지는 않는다.]

- 상태공간
- 경로공간
- 함수공간
- 경로의 확률측도
- 시간별 Marginal distribution

=== 1.4 무엇을 상태에 포함할 것인가 <sec-1-4>

#evidence[#link(<ref-C1>)[C1] · #link(<ref-A9>)[A9]  남긴 변수만으로 닫히지 않으면 과거 정보나 추가 상태가 필요할 수 있다.]

- 상태와 관측의 구별
- 내부변수와 외부변수
- Markov property
- Closure problem
- 부분관측과 숨은 상태

=== 1.5 동역학의 대상과 선택의 대상 <sec-1-5>

#evidence[#link(<ref-A8>)[A8] · #link(<ref-A13>)[A13]  피드백 입력을 선택하는 시간과 정책을 갱신하는 단계를 구별한다.]

- 운동하는 상태
- 운동법칙
- 제어입력
- 정책
- 학습되는 함수와 파라미터

운동을 기술하는 함수 자체가 학습의 대상이 되면 그 함수를 갱신하는 동역학도 생긴다. 환경이 진행되는 시간과 학습이 진행되는 단계를 구별한다.
= Part II. 그 대상은 어떤 공간과 구조를 가지는가

#question[같은 대상도 어떤 변화를 허용하고 그 크기를 어떻게 재는지에 따라 서로 다른 운동을 갖는다.]

=== 2.1 기본공간과 대상이 속하는 공간 <sec-2-1>

#evidence[#link(<ref-A1>)[A1] · #link(<ref-C4>)[C4]]

- 벡터공간과 위상공간
- Manifold
- Banach·Hilbert space
- 확률측도공간
- 함수공간과 연산자공간

=== 2.2 가능한 변화의 구조 <sec-2-2>

#evidence[#link(<ref-A1>)[A1] · #link(<ref-C13>)[C13]]

- Tangent space
- Cotangent space
- Tangent bundle
- Fiber bundle과 Section
- 함수공간에서의 접벡터와 변분

=== 2.3 공간에 부여하는 공통 구조 <sec-2-3>

#evidence[#link(<ref-A1>)[A1] · #link(<ref-B3>)[B3]  연결과 계량은 별도로 주어지는 구조다.]

- Topology
- Measure
- Duality
- Inner product
- Norm
- Metric
- Connection

=== 2.4 변화의 크기와 방향 <sec-2-4>

#evidence[#link(<ref-C3>)[C3] · #link(<ref-C4>)[C4]  두 계량의 비교는 6.14절에서 다시 다룬다.]

- Euclidean metric
- Riemannian metric
- Gradient와 Differential의 구별
- Fisher information metric
- Wasserstein metric

=== 2.5 보존적 운동을 위한 구조 <sec-2-5>

#evidence[#link(<ref-A1>)[A1]]

- Differential form
- Symplectic structure
- Poisson structure
- Hamiltonian vector field

=== 2.6 미분방정식의 대상과 상태방정식의 공간 <sec-2-6>

#evidence[#link(<ref-A8>)[A8] · #link(<ref-C2>)[C2]  미분 연산자를 쓸 때는 함수공간과 정의역을 명시한다.]

- ODE와 PDE
- 고차 미분방정식의 상태공간화
- 무한차원 동역학
- 경계조건과 연산자의 정의역

=== 2.7 제어와 정책의 기하구조 <sec-2-7>

#evidence[#link(<ref-C13>)[C13] · #link(<ref-A13>)[A13]  유도 · 정의 3.2의 다발 사상에 결정론적 단면을 합성한다. 확률적 정책은 행동을 표본으로 뽑는 커널이다.]

- 상태공간 위의 Control bundle
- 상태별 허용 행동공간
- 결정론적 상태 피드백 정책과 Section
- 확률적 정책과 Probability kernel
- 입력장과 상태 벡터장의 구별

허용 행동들이 상태공간 위의 다발을 이루는 경우, 각 상태에서 하나의 입력을 고르는 정책을 단면으로 본다. 이 단면과 제어 동역학을 합성하면 상태가 실제로 움직이는 방향이 정해진다.
= Part III. 가능한 운동 중 무엇이 실제 동역학을 정하는가

#question[운동법칙을 직접 주는 경우와 함수의 미분, 기하구조, 변분원리 또는 입력을 통해 구성하는 경우를 나누어 살펴본다.]

=== 3.1 미분에서 벡터장으로 <sec-3-1>

#evidence[#link(<ref-A1>)[A1] · #link(<ref-C3>)[C3]  미분만 주어지면 운동 방향을 정하는 대응이 더 필요하다.]

- 함수와 Functional
- Differential과 Variation
- Covector에서 Vector로의 대응
- 기하구조에 따른 운동의 차이

=== 3.2 같은 공통 구조의 서로 다른 구현 <sec-3-2>

#evidence[#link(<ref-A1>)[A1] · #link(<ref-C3>)[C3] · #link(<ref-C4>)[C4]  구조적 유사성 · 반대칭 대응에 따른 보존과 양의 계량에 따른 하강을 구분한다.]



#matrix-table((1fr,1.3fr),
  table.header([구조], [생성되는 동역학]),
  [Euclidean metric], [Gradient flow],
  [Riemannian metric], [Riemannian gradient flow],
  [Symplectic structure], [Hamiltonian flow],
  [Poisson structure], [Poisson dynamics],
  [Fisher metric], [Natural gradient flow],
  [Wasserstein geometry], [Wasserstein gradient flow],
)

=== 3.3 제약과 변분 <sec-3-3>

#evidence[#link(<ref-A1>)[A1] · #link(<ref-A11>)[A11]]

- Admissible set
- First variation과 Second variation
- Lagrange multiplier
- Euler–Lagrange equation
- Convexity와 Optimality
- Legendre transform과 Duality

=== 3.4 해석역학 <sec-3-4>

#evidence[#link(<ref-A1>)[A1] · #link(<ref-A2>)[A2]  정칙성은 속도에서 운동량으로 국소적으로 변수를 바꾸는 데 쓰인다.]

- Newton mechanics
- 일반화 좌표
- Lagrangian
- Hamilton's principle
- Legendre transformation
- Hamiltonian mechanics
- 대칭성과 Noether theorem
- 보존법칙

=== 3.5 장과 연속체의 동역학 <sec-3-5>

#evidence[#link(<ref-C4>)[C4]  질량 보존과 연속방정식에 대한 근거다. 장의 작용원리 전체는 별도 주제다.]

- 입자계에서 장으로
- Lagrangian density
- 장의 Euler–Lagrange equation
- 국소 보존법칙
- Continuity equation
- 유체역학과 수송현상

=== 3.6 제어입력에 의한 운동 선택 <sec-3-6>

#evidence[#link(<ref-C13>)[C13] · #link(<ref-A8>)[A8]]

- Controlled vector field
- Open-loop control
- Feedback control
- Closed-loop dynamics
- 입력장에 따른 운동의 변화

=== 3.7 선택한 법칙에서 실제 경로로 <sec-3-7>

#evidence[#link(<ref-A1>)[A1] · #link(<ref-C2>)[C2]  자율계의 흐름과 시간 의존 계의 두 시점 진화 사상을 구분한다.]

- Integral curve
- Flow와 Semiflow
- 존재성과 유일성
- 시간발전의 합성
- Infinitesimal generator

= Part IV. 같은 계를 다른 층위의 객체에서 어떻게 표현하는가

#question[한 입자가 어디로 가는지, 그 입자에서 읽는 관측량이 어떻게 변하는지, 입자들의 분포가 어디로 이동하는지를 같은 운동에서 읽는다. 작용과 가치함수를 정의할 때는 필요한 추가 조건을 밝힌다.]

=== 4.1 상태에서 관측량으로 <sec-4-1>

#evidence[#link(<ref-C2>)[C2]]

- Observable
- Pullback
- Koopman operator
- Lie derivative
- Observable evolution

=== 4.2 상태에서 확률분포로 <sec-4-2>

#evidence[#link(<ref-A1>)[A1] · #link(<ref-A16>)[A16]  측도 이동은 밀도가 없어도 정의된다. 밀도 방정식에는 추가 조건이 필요하다.]

- Pushforward measure
- Density evolution
- Continuity equation
- Liouville equation
- Perron–Frobenius operator

=== 4.3 확률과정으로의 확장 <sec-4-3>

#evidence[#link(<ref-A10>)[A10] · #link(<ref-A13>)[A13]]

- 확률변수와 조건부기대
- Filtration
- Martingale
- Markov process
- Transition kernel
- Chapman–Kolmogorov equation

=== 4.4 반군과 생성자 <sec-4-4>

#evidence[#link(<ref-C2>)[C2] · #link(<ref-A16>)[A16]  시간균질 Markov 과정에서 관측량의 반군과 측도에 대한 쌍대 작용을 짝짓는다.]

- One-parameter semigroup
- Markov semigroup
- Infinitesimal generator
- Adjoint semigroup
- Adjoint generator
- 함수와 측도의 쌍대성

=== 4.5 확률미분방정식과 시간발전 <sec-4-5>

#evidence[#link(<ref-A16>)[A16] · #link(<ref-A10>)[A10]  고정된 확산과정에서 적절한 적분 가능성과 해의 조건 아래 선형 후진 방정식을 경로 기대값으로 표현한다.]

- Brownian motion
- Itô integral과 Itô formula
- Stochastic differential equation
- Backward Kolmogorov equation
- Forward Kolmogorov equation
- Feynman–Kac formula

=== 4.6 해밀턴 상태에서 HJ 생성함수로 <sec-4-6>

#evidence[#link(<ref-A1>)[A1]  매끄러운 해가 기술하는 궤적족과 위상공간의 전체 흐름을 구분한다.]

- Action function
- Hamilton–Jacobi equation
- 특성곡선
- 생성함수와 운동량
- 스칼라장에서 궤적족 복원

=== 4.7 제어 상태에서 HJB 가치함수로 <sec-4-7>

#evidence[#link(<ref-A9>)[A9] · #link(<ref-A10>)[A10]  비용과 허용 제어를 추가해야 가치함수가 정해진다.]

- Cost-to-go
- Value function
- Dynamic Programming Principle
- HJB equation
- 가치함수에서 제어입력 복원

여기서는 표현의 관계까지 다룬다. 비용과 최적화 문제에서 HJB를 유도하는 과정은 Part VIII에서 전개한다.

=== 4.8 조화해석과 스펙트럼 표현 <sec-4-8>

#evidence[#link(<ref-A8>)[A8] · #link(<ref-C2>)[C2]  선형 상태공간과 생성자의 스펙트럼에 대한 출발점이다.]

- Fourier transform
- Laplace transform
- Eigenmode와 Generalized eigenmode
- Spectrum
- Resolvent
- Green function과 Kernel
- Dirac delta와 Distribution

=== 4.9 대수적 표현과 시간발전 <sec-4-9>

#evidence[#link(<ref-A8>)[A8]  저자의 해석 · 선형 시스템의 모드를 모듈과 대수기하로 다시 읽는 부분은 선택 심화다. 교재 인용 범위는 선형 시스템까지다.]

- 시간 평행이동과 연산자
- 다항식과 미분연산자
- Minimal polynomial
- Jordan structure
- Module
- Spectrum과 대수기하적 해석

모듈과 대수기하에 의한 해석은 선택 심화로 둔다.
= Part V. 각 층위에서 자유도와 복잡성을 어떻게 줄이는가

#question[남긴 변수만으로 다음 운동이 결정되는가? 결정되지 않는다면 제거한 자유도의 영향은 어떤 항으로 돌아오는가?]

=== 5.1 상태 층위의 축약 <sec-5-1>

#evidence[#link(<ref-C13>)[C13] · #link(<ref-C1>)[C1]  정확한 축약에서는 원래 운동과 축약된 운동이 투영을 통해 일치해야 한다.]

- Projection과 Quotient
- Invariant subspace
- Invariant manifold
- Slow–fast decomposition
- Exact closure와 Approximate closure

=== 5.2 장기 거동과 안정성 <sec-5-2>

#evidence[#link(<ref-A8>)[A8] · #link(<ref-A4>)[A4]  평형점의 안정성만으로 에르고드성이 따라오지 않는다.]

- Equilibrium
- Linearization
- Lyapunov stability
- Attractor와 Basin
- Ergodicity
- 장기 평균과 불변측도

=== 5.3 보존적 모델에서 유효 동역학으로 <sec-5-3>

#evidence[#link(<ref-B1>)[B1] · #link(<ref-A4>)[A4] · #link(<ref-C1>)[C1]  투영으로 기억항과 직교 동역학 항이 생긴다. 짧은 기억을 가정하는 단계는 별도의 근사다.]

- 감쇠와 외력
- 관측하지 않는 자유도의 제거
- Bath와 System
- Mori–Zwanzig projection
- Memory kernel
- Effective force와 Fluctuation

=== 5.4 관측량의 축약 <sec-5-4>

#evidence[#link(<ref-C2>)[C2]  근사 · 유한 관측량 집합이 불변인지에 따라 닫힘 여부가 달라진다.]

- Observable subspace
- Koopman invariant subspace
- Galerkin projection
- Reduced-order model

=== 5.5 분포의 축약 <sec-5-5>

#evidence[#link(<ref-A3>)[A3] · #link(<ref-C3>)[C3]  저자의 해석 · 유한차원 분포족 선택과 그 위에서의 정확한 시간발전은 별개다.]

- Moment hierarchy
- Moment closure
- Gaussian approximation
- Exponential family
- 유한차원 통계모형

=== 5.6 작용과 가치함수의 축약 <sec-5-6>

#evidence[#link(<ref-A12>)[A12] · #link(<ref-A13>)[A13]  가치함수 근사의 오차와 정책 성능의 관계에는 별도의 평가가 필요하다.]

- Basis expansion
- Function approximation
- Projection error
- 근사된 가치함수가 정책에 미치는 영향

=== 5.7 모드와 스케일의 축약 <sec-5-7>

#evidence[#link(<ref-C2>)[C2]  저자의 해석 · 모드 절단과 RG의 비교는 축약 관점의 확장이다. 이 자료는 생성자 근사에 한정한다.]

- Spectral truncation
- Fourier mode
- Coarse graining
- Renormalization group
- Scale transformation과 Effective theory

상태의 차원을 줄이는 것과 가치함수를 표현하는 자유도를 줄이는 것을 구별한다. RG의 스케일 변화와 물리적 시간의 진행도 구별한다.

= Part VI. 확률분포의 기하와 동역학

#question[Part II–V의 개념을 확률분포 위에서 다시 만난다. 평형분포가 어떤 제약에서 선택되는지, 평형에서 벗어난 분포가 어떤 법칙으로 진화하는지를 연결한다.]

== 6A. 평형 통계역학

=== 6.1 미시상태와 거시적 기술 <sec-6-1>

#evidence[#link(<ref-A3>)[A3]]

- Microstate와 Macrostate
- Phase-space measure
- Density of states
- Ensemble

=== 6.2 평형분포의 구성 <sec-6-2>

#evidence[#link(<ref-A3>)[A3] · #link(<ref-A4>)[A4]  열저장고에서의 유도와 기대값 제약을 둔 엔트로피 최대화는 서로 다른 출발점이다.]

- Microcanonical ensemble
- Canonical ensemble
- Grand canonical ensemble
- Bath에서 Gibbs distribution의 유도
- Maximum Entropy principle

=== 6.3 Partition function과 열역학적 퍼텐셜 <sec-6-3>

#evidence[#link(<ref-A3>)[A3] · #link(<ref-B3>)[B3]  분배함수의 미분에 쓰는 매개변수와 부호를 먼저 고정한다.]

- Partition function
- Moment generating function
- Cumulant generating function
- Free energy
- Entropy
- Legendre duality
- Fluctuation과 Response

== 6B. 정보기하

=== 6.4 Gibbs distribution에서 Exponential family로 <sec-6-4>

#evidence[#link(<ref-A3>)[A3] · #link(<ref-B3>)[B3] · #link(<ref-C3>)[C3]  유도 · 기준측도와 충분통계량을 고정하면 정규화 가능한 Gibbs 모형을 지수족으로 쓸 수 있다.]

- Sufficient statistic
- Natural parameter
- Log-partition function
- Expectation parameter

=== 6.5 두 쌍대좌표계 <sec-6-5>

#evidence[#link(<ref-B3>)[B3] · #link(<ref-C3>)[C3]  정칙 최소 지수족에서 평균 매개변수 공간의 내부를 사용한다. 일반 곡면 지수족의 전역 쌍대평탄성은 가정하지 않는다.]

- Natural coordinate
- Expectation coordinate
- Convex conjugate
- Legendre transformation
- Dual affine connection
- Dually flat structure

정칙 최소 지수족에서 자연좌표로 주어진 모형을 관측량의 기대값으로 다시 기술한다. 로그 분배함수의 미분이 두 좌표를 연결하고, 그 이계미분이 충분통계량의 공분산과 Fisher 계량을 준다.

=== 6.6 분포공간의 국소 기하 <sec-6-6>

#evidence[#link(<ref-B3>)[B3] · #link(<ref-C3>)[C3]  로그 분배함수의 Hessian 표현은 자연좌표에서 사용한다.]

- Score function
- Fisher information
- Hessian과 Covariance
- Fisher–Rao metric
- KL divergence
- Bregman divergence
- Information projection

=== 6.7 정보기하에서 운동으로 <sec-6-7>

#evidence[#link(<ref-C3>)[C3] · #link(<ref-C5>)[C5]  계량에 따른 국소 하강 방향과 유한한 크기의 갱신을 구분한다.]

- Natural gradient
- Natural gradient flow
- Mirror descent
- KL-constrained optimization

== 6C. 비평형 통계역학

=== 6.8 평형에서 벗어난 계 <sec-6-8>

#evidence[#link(<ref-A14>)[A14] · #link(<ref-A4>)[A4]  불변밀도가 존재해도 정상 확률전류가 남을 수 있다.]

- 비평형 분포
- Probability current
- Detailed balance
- Stationary state와 Equilibrium의 구별
- Entropy production

=== 6.9 Langevin dynamics <sec-6-9>

#evidence[#link(<ref-B2>)[B2] · #link(<ref-B1>)[B1] · #link(<ref-A4>)[A4]  Kubo의 평형 선형응답에서 출발한다. 일반 비평형 정상상태에 그대로 적용하려면 추가 근거가 필요하다.]

- Underdamped Langevin
- Overdamped Langevin
- Generalized Langevin
- Fluctuation–Dissipation Theorem
- Correlation function
- Linear response

=== 6.10 분포의 진화 <sec-6-10>

#evidence[#link(<ref-A14>)[A14] · #link(<ref-A4>)[A4]  불변측도의 존재, 유일성, 그 측도로의 수렴은 각각 확인한다.]

- Fokker–Planck equation
- Drift와 Diffusion
- 정상분포
- Gibbs invariant measure
- 평형으로의 수렴

== 6D. 수송기하

=== 6.11 확률질량의 이동 <sec-6-11>

#evidence[#link(<ref-C4>)[C4]]

- Coupling
- Monge problem
- Kantorovich problem
- Optimal transport
- Wasserstein distance

=== 6.12 분포공간의 동역학적 구조 <sec-6-12>

#evidence[#link(<ref-C4>)[C4]  유한한 이차 모멘트를 갖는 확률측도와 연속방정식의 속도장을 연결한다.]

- Continuity equation
- Velocity field
- Benamou–Brenier formulation
- 확률측도공간의 접공간
- Wasserstein gradient flow

=== 6.13 Free energy와 분포의 운동 <sec-6-13>

#evidence[#link(<ref-B4>)[B4] · #link(<ref-C4>)[C4]  JKO 원전은 퍼텐셜에서 오는 drift와 확산을 갖는 계를 다룬다. 이산 변분 문제의 극한에 필요한 가정을 확인한다.]

- Functional derivative
- Entropy functional
- 과감쇠 Langevin 계의 Fokker–Planck 방정식과 자유에너지의 Gradient flow 해석
- JKO scheme

=== 6.14 정보기하와 수송기하의 비교 <sec-6-14>

#evidence[#link(<ref-C3>)[C3] · #link(<ref-C4>)[C4]  저자의 해석 · 같은 분포족에 두 계량을 적용하더라도 변화 비용과 최급 방향은 달라질 수 있다.]



#matrix-table((0.9fr,1.2fr,1.3fr),
  table.header([관점], [정보기하], [수송기하]),
  [대상], [확률분포], [확률분포],
  [구조], [Fisher–Rao], [Wasserstein],
  [변화의 의미], [통계적 구별 가능성], [질량의 공간적 이동],
  [운동], [Natural gradient flow], [Wasserstein gradient flow],
  [AI 연결], [추론·최적화·정책 학습], [분포 생성·수송],
)

= Part VII. 불확실한 세계에서의 추론과 의사결정

#question[관측한 자료로 어떤 결정을 내려야 하는가? 추정, 검정, 예측, 학습을 통계적 의사결정론의 언어로 통합한다.]

=== 7.1 순문제에서 역문제로 <sec-7-1>

#evidence[#link(<ref-A5>)[A5] · #link(<ref-C2>)[C2]  결정규칙의 평가와 관측으로부터의 시스템 식별을 구분한다.]

- 알려진 법칙에서 관측값 계산
- 관측값에서 미지의 법칙 추정
- Identifiability
- Ill-posedness와 Regularization

=== 7.2 Statistical experiment <sec-7-2>

#evidence[#link(<ref-A5>)[A5] · #link(<ref-A6>)[A6]]

- Unknown parameter
- Observation
- Statistical model
- Sampling distribution
- Likelihood

=== 7.3 통계적 의사결정의 공통 구조 <sec-7-3>

#evidence[#link(<ref-A5>)[A5]  1.3절에서 표본을 보기 전 결정규칙의 기대손실을 정의한다.]

- State of nature
- Observation space
- Action space
- Decision rule
- Loss function
- Risk function

=== 7.4 다양한 통계 문제의 통합 <sec-7-4>

#evidence[#link(<ref-A5>)[A5] · #link(<ref-A6>)[A6] · #link(<ref-A7>)[A7]]

- Estimation
- Hypothesis testing
- Classification
- Regression
- Prediction
- Density estimation

=== 7.5 의사결정의 기준 <sec-7-5>

#evidence[#link(<ref-A5>)[A5] · #link(<ref-A6>)[A6]  MLE와 MAP를 비교할 때 사전분포와 매개화를 명시한다.]

- Frequentist risk
- Bayesian inference
- Bayes risk
- Minimax
- Maximum likelihood
- MAP estimation

=== 7.6 조건부기대와 최적 예측 <sec-7-6>

#evidence[#link(<ref-A6>)[A6] · #link(<ref-B7>)[B7]  제곱적분 가능한 표적의 제곱오차 최소해는 조건부기대다. 11.5절에서 속도 회귀에 사용한다.]

- 조건부기대의 측도론적 정의
- 제곱적분 가능할 때 Hilbert space의 직교투영
- 제곱오차와 최적 회귀
- 충분통계량과 정보의 축약

=== 7.7 단일 결정에서 순차적 결정으로 <sec-7-7>

#evidence[#link(<ref-A5>)[A5] · #link(<ref-A9>)[A9] · #link(<ref-A13>)[A13]  일반화 · 행동이 이후의 상태와 관측을 바꾸면 장래의 의사결정까지 평가한다.]

- One-step decision
- Sequential decision
- 정보의 갱신
- 행동에 의해 달라지는 미래 관측
- Exploration과 Exploitation의 출발점

= Part VIII. 동역학에 대한 개입과 최적제어

#question[도달하고 싶은 상태가 주어지면 어떤 입력이 필요한가? 허용되는 입력 중 어느 것을 선택할지 비용으로 평가한다.]

=== 8.1 제어계의 수학적 구조 <sec-8-1>

#evidence[#link(<ref-A8>)[A8] · #link(<ref-C13>)[C13]]

- State, Input, Output
- Control bundle
- Feedback section
- Policy-induced vector field
- Open-loop와 Closed-loop

=== 8.2 선형제어 <sec-8-2>

#evidence[#link(<ref-A8>)[A8]]

- State-space representation
- State transition matrix
- Transfer function
- Pole과 Zero
- Controllability
- Observability

=== 8.3 비선형제어와 안정화 <sec-8-3>

#evidence[#link(<ref-A8>)[A8]]

- Local linearization
- Lyapunov function
- Stabilization
- Control Lyapunov function
- Lie bracket과 도달 가능성

=== 8.4 관측과 상태추정 <sec-8-4>

#evidence[#link(<ref-A9>)[A9] · #link(<ref-A7>)[A7]  Kalman 필터의 정확한 사후분포 해석과 분리원리는 각 모형의 가정 아래 적용한다.]

- Hidden state
- Bayesian filtering
- Kalman filter
- Prediction과 Correction
- Separation principle

=== 8.5 최적제어의 정식화 <sec-8-5>

#evidence[#link(<ref-A9>)[A9] · #link(<ref-A11>)[A11]]

- Admissible control
- Running cost
- Terminal cost
- Trajectory optimization
- Feedback policy optimization

=== 8.6 변분에서 최적제어로 <sec-8-6>

#evidence[#link(<ref-A11>)[A11] · #link(<ref-A1>)[A1]  구조적 유사성 · 물리적 운동량과 비용 제약에서 유도한 수반변수의 역할을 비교한다.]

- Lagrange multiplier
- Adjoint equation
- Costate
- Pontryagin Maximum Principle
- 물리적 Hamiltonian과 제어 Hamiltonian

=== 8.7 Dynamic Programming에서 HJB로 <sec-8-7>

#evidence[#link(<ref-A9>)[A9] · #link(<ref-A10>)[A10]  고전적 미분이 어려운 가치함수에는 점성해 개념이 필요할 수 있다.]

- Principle of optimality
- Value function
- Bellman recursion
- Continuous-time limit
- Hamilton–Jacobi–Bellman equation
- Optimal feedback의 복원

=== 8.8 해석역학과 최적제어의 재통합 <sec-8-8>

#evidence[#link(<ref-A1>)[A1] · #link(<ref-A11>)[A11] · #link(<ref-A9>)[A9]  가치함수의 미분과 costate의 대응에는 매끄러움과 부호 규약이 필요하다.]

- HJE와 HJB
- Action과 Value
- Momentum과 Costate
- Characteristic curve
- PMP와 HJB의 관계
- LQR과 Riccati equation

= Part IX. 함수를 어떻게 학습하는가

#question[어떤 함수를 표현할 수 있는지, 주어진 데이터로 얼마나 잘 추정할 수 있는지, 계산으로 그 함수를 찾을 수 있는지를 나누어 본다.]

=== 9.1 학습을 함수 선택 문제로 보기 <sec-9-1>

#evidence[#link(<ref-A6>)[A6] · #link(<ref-A15>)[A15]]

- Target function
- Hypothesis space
- Parameterized function family
- 신경망을 합성함수로 보는 관점

=== 9.2 학습의 세 가지 문제 <sec-9-2>

#evidence[#link(<ref-A15>)[A15] · #link(<ref-A6>)[A6]  저자의 해석 · 표현력, 추정, 최적화를 분리해 학습 실패의 원인을 추적한다.]

- Approximation
- Estimation
- Optimization

=== 9.3 통계적 학습 <sec-9-3>

#evidence[#link(<ref-A15>)[A15]  독립 표본에서 얻은 일반화 보장을 상호작용 궤적에 적용하려면 의존성을 다뤄야 한다.]

- Expected risk
- Empirical risk
- Generalization
- Bias–Variance
- Regularization
- Sample complexity

=== 9.4 신경망의 표현구조 <sec-9-4>

#evidence[#link(<ref-A6>)[A6] · #link(<ref-A7>)[A7]]

- Linear map과 Nonlinearity
- Feature와 Representation
- Composition과 Residual connection
- CNN
- Attention과 Transformer
- Architecture가 제한하는 함수족

=== 9.5 미분과 학습 <sec-9-5>

#evidence[#link(<ref-C11>)[C11] · #link(<ref-A11>)[A11]  연속시간 수반법과 이산 계산 그래프의 역전파를 비교한다. 적분을 이산화하는 순서에 따라 수치 오차가 달라진다.]

- Chain rule
- Jacobian
- Backpropagation
- Reverse-mode differentiation
- Adjoint method
- 최적제어의 수반방정식과의 관계

=== 9.6 최적화의 동역학 <sec-9-6>

#evidence[#link(<ref-C5>)[C5] · #link(<ref-A6>)[A6]]

- Gradient descent와 Gradient flow
- Momentum과 Second-order dynamics
- Stochastic gradient descent
- Adaptive optimizer
- Natural gradient
- Mirror descent

=== 9.7 학습의 통계물리적 해석 <sec-9-7>

#evidence[#link(<ref-C12>)[C12]  근사 · 작은 학습률에서 관측량의 기대값을 비교하는 약한 근사다. SGD의 경로가 Langevin 과정과 일치한다는 결론은 없다.]

- SGD noise와 확산근사
- Parameter distribution
- Fokker–Planck approximation
- Loss landscape
- Stationary distribution과 비평형성

=== 9.8 함수공간에서의 학습 <sec-9-8>

#evidence[#link(<ref-B5>)[B5] · #link(<ref-D10>)[D10]  무한폭 극한에서의 NTK 결과와 유한폭 실험을 구분한다. Mean-field 극한은 별도의 스케일링을 사용한다.]

- Parameter space와 Function space
- Kernel method
- Neural Tangent Kernel
- Mean-field limit
- Feature learning
- Scaling limit

=== 9.9 모델의 자유도와 축약 <sec-9-9>

#evidence[#link(<ref-D1>)[D1] · #link(<ref-D11>)[D11]  가중치 갱신의 rank를 제한한다. 전체 미세조정과의 성능 차이는 과제와 rank에 따라 달라진다.]

- Low-rank approximation
- LoRA
- Parameter sharing
- Effective dimension
- 함수공간에서의 근사
- 표현 변화와 민감도 분석

Part V의 축약 문제를 신경망에서 다시 묻는다. 파라미터의 자유도를 줄이면 어떤 입력에서 어떤 함수값과 표현이 바뀌는가?
= Part X. 확률제어와 순차적 의사결정

#question[정책을 고정하면 미래 상태와 보상은 어떻게 분포하는가? 정책을 바꾸면 그 분포와 의사결정의 결과가 어떻게 달라지는가?]

=== 10.1 확률적 환경에서의 제어 <sec-10-1>

#evidence[#link(<ref-A10>)[A10] · #link(<ref-A11>)[A11]]

- Controlled Markov process
- Controlled diffusion
- 확률적 정책
- 정책에 의존하는 전이커널

=== 10.2 Markov Decision Process <sec-10-2>

#evidence[#link(<ref-A13>)[A13] · #link(<ref-A9>)[A9]]

- State
- Action
- Transition
- Reward
- Policy
- Horizon과 Discount

=== 10.3 정책이 만드는 확률법칙 <sec-10-3>

#evidence[#link(<ref-A13>)[A13] · #link(<ref-C7>)[C7]  시간별 주변분포, 할인 방문측도, 전체 경로측도를 구별한다.]

- Trajectory distribution
- State marginal
- State-action distribution
- Occupancy measure

=== 10.4 가치함수와 연산자 <sec-10-4>

#evidence[#link(<ref-A13>)[A13] · #link(<ref-A9>)[A9]  유도 · 유한 MDP에서 유계 보상과 1 미만의 비음수 할인율을 가정한다. 고정 정책의 평가식에는 선형 resolvent를 쓰고 최적화에는 비선형 Bellman 연산자를 쓴다.]

- Return
- State-value function
- Action-value function
- Bellman evaluation operator
- Bellman optimality operator
- Contraction과 Fixed point
- Resolvent와 할인 누적보상

=== 10.5 Forward와 Backward의 재결합 <sec-10-5>

#evidence[#link(<ref-A16>)[A16] · #link(<ref-A10>)[A10] · #link(<ref-C6>)[C6]  정책을 고정하면 확산의 후진 평가식에 Feynman–Kac을 쓸 수 있다. 최적화로 생긴 비선형 HJB의 선형화에는 13.3절의 별도 조건이 필요하다.]


#align(center)[
  *정책과 전이법칙 → Markov operator*
  #v(4pt)
  #grid(columns: (1fr,1fr), gutter: 5pt,
    [↓ 함수에 대한 작용], [↓ 측도에 대한 수반작용],
    [미래 보상의 평가], [상태 방문분포],
    [↘], [↙])
  *기대 누적보상*
]

- Forward equation과 방문분포
- Backward equation과 가치함수
- Feynman–Kac과 고정 정책 평가
- Stochastic HJB와 정책 최적화

=== 10.6 최적정책 계산 <sec-10-6>

#evidence[#link(<ref-A9>)[A9] · #link(<ref-A12>)[A12]]

- Value iteration
- Policy iteration
- Policy evaluation
- Policy improvement
- Approximate Dynamic Programming

=== 10.7 부분관측과 정보상태 <sec-10-7>

#evidence[#link(<ref-A9>)[A9] · #link(<ref-A7>)[A7]  모형과 관측 이력이 주어질 때 숨은 상태의 조건부분포를 정보상태로 사용한다.]

- POMDP
- Belief state
- Filtering
- Belief-space control
- 정보의 가치

= Part XI. 생성모델 — 원하는 분포를 만드는 법칙의 학습

#question[데이터 표본만 있을 때, 쉽게 표본을 뽑을 수 있는 분포를 원하는 분포로 옮기는 규칙을 어떻게 학습하는가?]

=== 11.1 생성 문제의 정식화 <sec-11-1>

#evidence[#link(<ref-A7>)[A7] · #link(<ref-C4>)[C4]]

- 데이터 생성법칙
- Density estimation과 Sampling
- Latent variable
- Distribution matching
- Pushforward에 의한 생성

=== 11.2 생성모델의 주요 계보 <sec-11-2>

#evidence[#link(<ref-A7>)[A7] · #link(<ref-B6>)[B6] · #link(<ref-B7>)[B7]  저자의 해석 · 생성에 이용하는 대표적인 수학 구조에 따라 분류했다. 한 모델이 여러 구조를 함께 사용할 수 있다.]



#matrix-table((1fr,1.6fr),
  table.header([생성 방식], [재등장하는 수학]),
  [Autoregressive], [조건부확률, Chain rule],
  [VAE], [Bayesian inference, 변분법],
  [GAN], [Minimax, 분포 비교],
  [Normalizing Flow], [가역사상, 변수변환],
  [Energy-based Model], [Gibbs distribution, Partition function],
  [Diffusion], [확률과정, 비평형 동역학],
  [Flow Matching], [수송기하, 벡터장, 회귀],
)

=== 11.3 Energy-based Model과 Sampling <sec-11-3>

#evidence[#link(<ref-A7>)[A7] · #link(<ref-A14>)[A14]]

- Energy function
- Gibbs measure
- Partition function
- Langevin sampling
- MCMC
- Score matching

=== 11.4 Diffusion model <sec-11-4>

#evidence[#link(<ref-B6>)[B6] · #link(<ref-A7>)[A7]  DDPM은 이산 확산의 원전으로 사용하고 연속시간 확장과 비교한다.]

- Forward noising
- Reverse-time process
- Denoising score matching
- Reverse SDE
- Probability flow ODE
- Noise·Score·Velocity parameterization

=== 11.5 Flow Matching <sec-11-5>

#evidence[#link(<ref-B7>)[B7] · #link(<ref-A6>)[A6]  조건부 경로별 속도를 회귀해 주변분포의 속도장을 얻는다. Flow Matching 원전의 정리 1–2에서 밀도와 회귀 목적함수의 조건을 확인한다.]

- Probability path
- Conditional probability path
- Continuity equation
- Conditional velocity
- Conditional expectation
- Marginal velocity field
- Regression objective

Part VII의 조건부기대가 여기서 다시 등장한다. 한 위치와 시간을 통과하는 여러 보간 경로의 속도를 제곱오차로 회귀하면 그 위치와 시간에 조건을 둔 평균 속도를 얻게 된다.

=== 11.6 Optimal Transport와 생성 <sec-11-6>

#evidence[#link(<ref-B7>)[B7] · #link(<ref-C4>)[C4]  조건부 OT 경로를 선택해도 주변분포의 속도장이 전역 최적수송을 실현한다는 보장은 없다.]

- Coupling의 선택
- OT path
- Displacement interpolation
- Rectified Flow
- 경로의 직선성과 수치적분

=== 11.7 생성모델의 계산 <sec-11-7>

#evidence[#link(<ref-C11>)[C11] · #link(<ref-B7>)[B7]  학습된 벡터장의 오차와 적분기의 이산화 오차를 구분한다.]

- Euler와 Runge–Kutta
- SDE solver
- Discretization error
- Model error
- Guidance
- Distillation과 Few-step generation

=== 11.8 생성모델의 구현과 함수족 <sec-11-8>

#evidence[#link(<ref-D1>)[D1] · #link(<ref-A7>)[A7]  LoRA 원전의 실험은 언어모델을 대상으로 한다. 이미지 생성 모델 적용은 별도로 검증한다.]

- U-Net과 DiT
- Attention과 Conditioning
- Text embedding
- Latent space
- LoRA와 부분 학습

= Part XII. 강화학습 — 원하는 행동규칙의 학습

#question[정확한 제어계의 모델을 모르거나 최적정책을 직접 계산하기 어려울 때 경험으로 정책과 가치를 어떻게 개선하는가?]

=== 12.1 최적제어에서 강화학습으로 <sec-12-1>

#evidence[#link(<ref-A12>)[A12] · #link(<ref-C8>)[C8]  연결 · 동적계획법을 기준으로 모델을 사용하는 계획, 표본 기반 평가와 정책 개선을 비교한다.]

- 모델을 아는 경우와 모르는 경우
- Planning과 Learning
- 환경 모델의 추정
- 정책 자체의 학습
- 계산 불가능성과 표본 기반 근사

=== 12.2 표본에 의한 가치 추정 <sec-12-2>

#evidence[#link(<ref-A12>)[A12] · #link(<ref-A13>)[A13]]

- Monte Carlo
- Temporal Difference
- Bootstrapping
- Stochastic approximation
- TD error

=== 12.3 행동가치의 학습 <sec-12-3>

#evidence[#link(<ref-A13>)[A13]  표 형식 알고리즘의 수렴 조건은 신경망 근사에서 다시 확인한다.]

- SARSA
- Q-learning
- Deep Q-Network
- Off-policy learning

=== 12.4 정책을 직접 학습하기 <sec-12-4>

#evidence[#link(<ref-A13>)[A13]]

- Parameterized policy
- Policy gradient theorem
- Likelihood ratio
- REINFORCE
- Baseline과 Advantage

=== 12.5 가치함수와 정책의 결합 <sec-12-5>

#evidence[#link(<ref-A12>)[A12] · #link(<ref-A13>)[A13]  가치 추정과 정책 갱신의 오차가 서로 영향을 준다.]

- Actor–Critic
- Generalized Advantage Estimation
- Bias–Variance trade-off
- Two-timescale learning

=== 12.6 정보기하의 재등장 <sec-12-6>

#evidence[#link(<ref-C5>)[C5] · #link(<ref-B8>)[B8] · #link(<ref-B9>)[B9] · #link(<ref-D12>)[D12]  Fisher 계량의 국소 방향, TRPO의 KL 제약, PPO의 clipping을 구별한다. 구현에 따른 성능 차이는 D12에서 다룬다.]

- Policy distribution
- Fisher information
- Natural Policy Gradient
- KL constraint
- TRPO
- PPO

=== 12.7 평형 통계역학의 재등장 <sec-12-7>

#evidence[#link(<ref-A3>)[A3] · #link(<ref-B10>)[B10] · #link(<ref-C9>)[C9]  유도 · 상태를 고정하고 기준측도와 온도를 정한 뒤 정규화 상수가 유한할 때 Gibbs 형태의 최적 행동분포를 얻는다.]

- Maximum Entropy RL
- Gibbs variational principle
- Boltzmann policy
- Soft value function
- Soft Bellman equation
- SAC

=== 12.8 연속시간과 물리계의 RL <sec-12-8>

#evidence[#link(<ref-A10>)[A10] · #link(<ref-A11>)[A11]  연속시간 제어의 기준 방정식과 이를 표본으로 근사하는 학습 절차를 구분한다.]

- Controlled SDE
- Continuous-time policy evaluation
- HJB residual
- 모델 기반 제어와 RL
- 물리계의 안정성 및 제약

=== 12.9 학습 데이터와 일반화 <sec-12-9>

#evidence[#link(<ref-A13>)[A13]]

- Exploration
- On-policy와 Off-policy
- Distribution shift
- Offline RL
- Imitation Learning
- Inverse RL
- Generalization across environments

= Part XIII. 생성과 제어의 통합

#question[생성 과정의 각 단계에 개입해 보상을 높이는 문제와, 행동의 분포 자체를 생성하는 문제를 구별한다.]

=== 13.1 경로분포를 선택하는 문제 <sec-13-1>

#evidence[#link(<ref-C7>)[C7]  기준 경로측도에 대한 상대엔트로피가 유한하려면 절대연속성이 필요하다.]

- Trajectory space
- Path measure
- Reference process
- Controlled process
- 경로분포 사이의 KL divergence

=== 13.2 Optimal Transport와 확률제어 <sec-13-2>

#evidence[#link(<ref-C7>)[C7] · #link(<ref-C10>)[C10]  주어진 양 끝 분포를 갖는 경로측도의 최적화와 이를 신경망으로 근사한 생성 알고리즘을 구분한다.]

- Entropic optimal transport
- Schrödinger Bridge
- 상대엔트로피 최소화
- 확률과정의 Drift control

=== 13.3 Control as Inference <sec-13-3>

#evidence[#link(<ref-C6>)[C6] · #link(<ref-C9>)[C9]  Kappen의 선형화에는 입력에 대한 이차비용과 잡음 공분산이 요구된다. 공분산은 제어행렬과 역비용행렬로 만든 이차형식에 비례해야 한다. Levine의 추론 정식화에서는 확률적 전이를 보존하는 제약을 따로 살핀다.]

- Probabilistic planning
- Optimality variable
- Trajectory inference
- KL-regularized control
- Path integral control

=== 13.4 생성모델의 제어와 후학습 <sec-13-4>

#evidence[#link(<ref-D2>)[D2] · #link(<ref-D8>)[D8] · #link(<ref-D3>)[D3] · #link(<ref-B11>)[B11] · #link(<ref-B12>)[B12] · #link(<ref-D13>)[D13]  확산과 Flow의 후학습은 DDPO와 Flow-GRPO로 비교한다. 언어모델에서는 RLHF, 선호쌍을 쓰는 DPO, 그룹 보상을 쓰는 GRPO를 구별하고 GRPO의 길이 편향을 함께 검토한다.]

- Conditional generation
- Reward-guided generation
- 생성과정의 MDP 정식화
- Diffusion 및 Flow model의 RL 후학습
- LLM의 Preference learning
- RLHF·DPO·GRPO의 목적함수 비교

=== 13.5 생성으로 행동을 구현하기 <sec-13-5>

#evidence[#link(<ref-D4>)[D4] · #link(<ref-D9>)[D9]  행동열을 생성하는 정책을 모방학습으로도 훈련할 수 있다. 생성정책의 구조와 보상을 이용한 개선 절차를 구별한다.]

- Action distribution
- Trajectory generation
- Diffusion Policy
- Flow Matching Policy
- Action chunking
- 생성정책의 강화학습

= Part XIV. World Model·VLA·Agent

#question[상태를 직접 볼 수 없을 때 관측으로 현재를 추정하고, 가능한 미래를 생성하고, 실제 행동을 고르는 과정은 어떻게 이어지는가?]

=== 14.1 환경 자체의 생성모델 <sec-14-1>

#evidence[#link(<ref-D5>)[D5] · #link(<ref-D6>)[D6]  학습된 잠재 동역학에서 미래를 예측한다. 장기 예측의 정확성과 정책 성능은 각각 평가한다.]

- Dynamics learning
- System identification
- Latent dynamics
- World model
- 미래 상태와 관측의 생성

=== 14.2 생성된 미래를 이용한 의사결정 <sec-14-2>

#evidence[#link(<ref-D5>)[D5] · #link(<ref-D6>)[D6] · #link(<ref-C8>)[C8]  PlaNet의 온라인 계획과 DreamerV3의 상상 궤적을 이용한 정책 학습을 비교한다.]

- Planning
- Search
- Model Predictive Control
- Model-based RL
- Imagined rollout

=== 14.3 불완전한 정보와 기억 <sec-14-3>

#evidence[#link(<ref-A9>)[A9] · #link(<ref-D5>)[D5]  저자의 해석 · 학습한 잠재상태가 정확한 Bayesian belief를 보존하는지는 별도의 문제다.]

- Partial observation
- Belief update
- Filtering
- Memory
- Learned representation

=== 14.4 Vision-Language-Action <sec-14-4>

#evidence[#link(<ref-D7>)[D7] · #link(<ref-D9>)[D9]  OpenVLA의 행동 토큰과 π₀의 연속 행동 생성을 비교한다. 두 연구의 직접 비교에는 같은 환경과 평가 조건이 필요하다.]

- 관측과 언어 조건
- Multimodal representation
- Action generation
- Imitation Learning
- RL fine-tuning

=== 14.5 Agent의 통합 구조 <sec-14-5>

#evidence[#link(<ref-A13>)[A13] · #link(<ref-D6>)[D6] · #link(<ref-D7>)[D7]  저자의 해석 · 관측, 추론, 예측, 계획, 행동과 학습을 하나의 순환으로 배치한 것은 이 문서의 통합 관점이다.]

- Perception
- Inference
- Prediction
- Planning
- Action
- Feedback
- Learning

Part I에서 구분했던 상태·관측량·분포·정책·가치함수가 한 시스템 안에서 다시 만난다.
= 전 과정을 관통하는 공통 예제
Double-well을 주된 물리계로 두고, 해석적인 비교가 필요한 곳에서는 선형 이차 제어 문제인 LQR을 함께 사용한다.

#matrix-table((0.55fr,3fr),
  table.header([Part], [Double-well로 설명할 내용]),
  [I], [위치·운동량·경로·분포의 선택],
  [II], [상태공간과 접공간],
  [III], [Hamiltonian 운동과 Gradient flow 비교],
  [IV], [개별 입자와 관측량, 분포의 시간발전],
  [V], [운동량 제거와 유효 동역학],
  [VI], [Gibbs 분포, Langevin, Fokker–Planck, Free energy],
  [VII], [관측 궤적에서 미지의 퍼텐셜 추정],
  [VIII], [외력을 가해 다른 우물로 이동],
  [IX], [신경망으로 힘과 퍼텐셜 학습],
  [X], [확률적 환경에서 최소비용 이동],
  [XI], [Gaussian에서 이중 우물 목표분포 생성],
  [XII], [환경법칙을 모르는 상태에서 이동 정책 학습],
  [XIII], [경로분포를 제어해 원하는 분포 실현],
  [XIV], [학습된 환경 모델로 미래를 예측하고 계획],
)

Double-well에서는 비선형성으로 인해 가치함수와 최적정책을 해석적으로 구하기 어려울 수 있다. LQR에서는 Riccati 방정식으로 구한 해를 기준으로 근사한 가치함수와 학습한 정책을 비교할 수 있다.
= 기존 저장소 문서의 재배치
#link("https://github.com/HisameOgasahara/TempMath")[TempMath] 원문과의 대응표다. 중복된 초안은 같은 절에서 대조하고, 전기회로 폴더는 범위에서 제외한다.

#matrix-table((2.5fr, 1fr),
  table.header([기존 문서], [배치할 위치]),
  [#link("https://github.com/HisameOgasahara/TempMath/blob/698c35e8a6f1b6f6be5d05db45465a87c4eb8fe6/mathematical_interface_dynamics_by_level(1).md")[#text(size: 8.5pt, "mathematical_\u{200b}interface_\u{200b}dynamics_\u{200b}by_\u{200b}level(1).md")]], [전체 골격 · I–V],
  [#link("https://github.com/HisameOgasahara/TempMath/blob/698c35e8a6f1b6f6be5d05db45465a87c4eb8fe6/dynamics_1_definition_and_geometry.md")[#text(size: 8.5pt, "dynamics_\u{200b}1_\u{200b}definition_\u{200b}and_\u{200b}geometry.md")]], [I–III],
  [#link("https://github.com/HisameOgasahara/TempMath/blob/698c35e8a6f1b6f6be5d05db45465a87c4eb8fe6/dynamics_2_equivalent_evolution_objects.md")[#text(size: 8.5pt, "dynamics_\u{200b}2_\u{200b}equivalent_\u{200b}evolution_\u{200b}objects.md")]], [IV],
  [#link("https://github.com/HisameOgasahara/TempMath/blob/698c35e8a6f1b6f6be5d05db45465a87c4eb8fe6/dynamics_3_analysis_and_reduction.md")[#text(size: 8.5pt, "dynamics_\u{200b}3_\u{200b}analysis_\u{200b}and_\u{200b}reduction.md")]], [V],
  [#link("https://github.com/HisameOgasahara/TempMath/blob/698c35e8a6f1b6f6be5d05db45465a87c4eb8fe6/delta_kernel_green_function_analogy.md")[#text(size: 8.5pt, "delta_\u{200b}kernel_\u{200b}green_\u{200b}function_\u{200b}analogy.md")]], [IV.8],
  [#link("https://github.com/HisameOgasahara/TempMath/blob/698c35e8a6f1b6f6be5d05db45465a87c4eb8fe6/HJE_HJB_해_그라디언트_궤적_제어입력_연결.md")[#text(size: 8.5pt, "HJE_\u{200b}HJB_\u{200b}해_\u{200b}그라디언트_\u{200b}궤적_\u{200b}제어입력_\u{200b}연결.md")]], [IV.6–7, VIII.8],
  [#link("https://github.com/HisameOgasahara/TempMath/blob/698c35e8a6f1b6f6be5d05db45465a87c4eb8fe6/legacy/00_수학적_추상인터페이스와_구조의_연결.md")[#text(size: 8.5pt, "legacy/\u{200b}00_\u{200b}수학적_\u{200b}추상인터페이스와_\u{200b}구조의_\u{200b}연결.md")]], [수학적 정의와 구조],
  [#link("https://github.com/HisameOgasahara/TempMath/blob/698c35e8a6f1b6f6be5d05db45465a87c4eb8fe6/legacy/01_수학적_추상인터페이스_보충.md")[#text(size: 8.5pt, "legacy/\u{200b}01_\u{200b}수학적_\u{200b}추상인터페이스_\u{200b}보충.md")]], [엄밀한 조건과 부록],
  [#link("https://github.com/HisameOgasahara/TempMath/tree/698c35e8a6f1b6f6be5d05db45465a87c4eb8fe6/legacy/operation")[#text(size: 8.5pt, "legacy/\u{200b}operation")]], [IV.8–9],
  [#link("https://github.com/HisameOgasahara/TempMath/blob/698c35e8a6f1b6f6be5d05db45465a87c4eb8fe6/legacy/변분/mechanics_to_engineering_interface.md")[#text(size: 8.5pt, "legacy/\u{200b}변분/\u{200b}mechanics_\u{200b}to_\u{200b}engineering_\u{200b}interface.md")]], [III],
  [#link("https://github.com/HisameOgasahara/TempMath/blob/698c35e8a6f1b6f6be5d05db45465a87c4eb8fe6/legacy/변분/field_theory_fluid_variational_balance_structure.md")[#text(size: 8.5pt, "legacy/\u{200b}변분/\u{200b}field_\u{200b}theory_\u{200b}fluid_\u{200b}variational_\u{200b}balance_\u{200b}structure.md")]], [III.5],
  [#link("https://github.com/HisameOgasahara/TempMath/blob/698c35e8a6f1b6f6be5d05db45465a87c4eb8fe6/legacy/변분/markov_semigroup_deterministic_stochastic_notes.md")[#text(size: 8.5pt, "legacy/\u{200b}변분/\u{200b}markov_\u{200b}semigroup_\u{200b}deterministic_\u{200b}stochastic_\u{200b}notes.md")]], [IV],
  [#link("https://github.com/HisameOgasahara/TempMath/blob/698c35e8a6f1b6f6be5d05db45465a87c4eb8fe6/legacy/변분/statistical_mechanics_bath_partition_free_energy_cgf.md")[#text(size: 8.5pt, "legacy/\u{200b}변분/\u{200b}statistical_\u{200b}mechanics_\u{200b}bath_\u{200b}partition_\u{200b}free_\u{200b}energy_\u{200b}cgf.md")]], [VI-A],
  [#link("https://github.com/HisameOgasahara/TempMath/blob/698c35e8a6f1b6f6be5d05db45465a87c4eb8fe6/legacy/변분/statmech_infogeo_learning_dynamics_scaling_abstract_interface.md")[#text(size: 8.5pt, "legacy/\u{200b}변분/\u{200b}statmech_\u{200b}infogeo_\u{200b}learning_\u{200b}dynamics_\u{200b}scaling_\u{200b}abstract_\u{200b}interface.md")]], [VI, IX],
  [#link("https://github.com/HisameOgasahara/TempMath/blob/698c35e8a6f1b6f6be5d05db45465a87c4eb8fe6/추가예정/수반_반군_수반_생성자_Feynman-Kac_HJB_대화.md")[#text(size: 8.5pt, "추가예정/\u{200b}수반_\u{200b}반군_\u{200b}수반_\u{200b}생성자_\u{200b}Feynman-Kac_\u{200b}HJB_\u{200b}대화.md")]], [IV, X],
  [#link("https://github.com/HisameOgasahara/TempMath/blob/698c35e8a6f1b6f6be5d05db45465a87c4eb8fe6/통계적_의사결정론에서_본_교사학습_생성모델_강화학습.md")[#text(size: 8.5pt, "통계적_\u{200b}의사결정론에서_\u{200b}본_\u{200b}교사학습_\u{200b}생성모델_\u{200b}강화학습.md")]], [VII, XI–XIII],
)

= 프로젝트 전체를 관통하는 수학적 구조
표의 각 행은 같은 구조를 사용하는 지점을 모은 색인이다. 분야 사이에 필요한 가정과 차이는 해당 장에서 다룬다.

#matrix-table((1fr,1.12fr,1.25fr,1.15fr,1.23fr),
  table.header([수학적 구조], [물리], [통계·학습], [생성], [RL]),
  [공간과 사상], [상태공간], [함수족], [Latent space], [State·Action space],
  [Fiber bundle], [장·접다발], [모형의 기하적 표현], [벡터장], [Policy section],
  [변분], [정지작용], [Risk minimization], [변분추론], [Optimal control],
  [쌍대성], [운동량·열역학적 퍼텐셜], [Legendre duality], [OT duality], [Occupancy·Value의 LP 쌍대성],
  [기하구조], [Symplectic], [Fisher metric], [Wasserstein], [Policy geometry],
  [연산자], [Hamiltonian evolution], [Kernel], [Transport operator], [Bellman operator],
  [확률측도], [Ensemble], [데이터 분포], [생성분포], [Occupancy measure],
  [조건부기대], [조건부 관측량], [Regression], [Flow Matching], [Value function],
  [확률과정], [Langevin], [SGD 확산근사], [Diffusion], [Controlled diffusion],
  [엔트로피], [Free energy], [KL·MaxEnt], [Entropic transport], [Maximum Entropy RL],
  [축약], [Coarse graining], [Low-rank·Representation], [Latent model], [Value approximation],
  [수치해석], [운동방정식 적분], [Optimization], [Sampling], [Approximate DP],
)

= 집필 원칙

== 각 장의 세 층

- *본문* — 문제의 기원, 필요한 수학적 구조, 정의, 대표적인 유도, 물리적 의미를 설명한다.
- *연결* — 다른 분야에서 같은 구조가 어떻게 재등장하는지 설명한다.
- *심화* — 정확한 성립조건, 예외, 증명, 무한차원 문제, 전문적인 일반화를 다룬다. 결론의 의미를 바꾸는 핵심 가정은 본문에서도 밝힌다.

== 분야 간 연결의 성격

#matrix-table((1fr,3fr),
  table.header([구분], [의미]),
  [동치], [동일한 문제를 다른 표현으로 기술],
  [유도], [특정 가정에서 다른 결과를 도출],
  [일반화], [기존 구조를 더 넓은 대상으로 확장],
  [근사], [일부 정보나 자유도를 제거하여 표현],
  [구조적 유사성], [수학적 형식이나 역할을 공유],
)

== 전체 흐름

대상 → 공간 → 운동법칙 → 표현 → 축약 → 추론 → 설계 → 학습 → 생성과 행동

= 참고문헌과 관련 자료

출판 연도에 제한을 두지 않고 각 절의 주장에 맞춰 자료를 배치했다. 학회·학술지의 연도와 최초 공개 연도가 다르면 출판판을 우선하며, 링크는 저자 공개본이나 프리프린트로 이어질 수 있다. 정식 게재 기록을 확인하지 못한 논문은 프리프린트로 표시했다.

== A. 표준 교재와 강의자료

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[A1]  V. I. Arnold. _Mathematical Methods of Classical Mechanics_, 2nd ed. 특히 3–4장 변분과 역학, 8–9장 심플렉틱 구조와 Hamilton–Jacobi 방법.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-0-1>)[0.1] · #link(<sec-1-1>)[1.1] · #link(<sec-1-2>)[1.2] · #link(<sec-2-1>)[2.1] · #link(<sec-2-2>)[2.2] · #link(<sec-2-3>)[2.3] · #link(<sec-2-5>)[2.5] · #link(<sec-3-1>)[3.1] · #link(<sec-3-2>)[3.2] · #link(<sec-3-3>)[3.3] · #link(<sec-3-4>)[3.4] · #link(<sec-3-7>)[3.7] · #link(<sec-4-2>)[4.2] · #link(<sec-4-6>)[4.6] · #link(<sec-8-6>)[8.6] · #link(<sec-8-8>)[8.8]]
] <ref-A1>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[A2]  L. D. Landau, E. M. Lifshitz. _Mechanics_, 3rd ed. 작용원리, 보존법칙, 정준방정식.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-3-4>)[3.4]]
] <ref-A2>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[A3]  R. K. Pathria, P. D. Beale. _Statistical Mechanics_, 4th ed. 앙상블, 분배함수, 열역학.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-5-5>)[5.5] · #link(<sec-6-1>)[6.1] · #link(<sec-6-2>)[6.2] · #link(<sec-6-3>)[6.3] · #link(<sec-6-4>)[6.4] · #link(<sec-12-7>)[12.7]]
] <ref-A3>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[A4]  R. Zwanzig. _Nonequilibrium Statistical Mechanics_. Langevin 방정식, Fokker–Planck 방정식, 선형응답, 투영 연산자.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-0-1>)[0.1] · #link(<sec-0-4>)[0.4] · #link(<sec-5-2>)[5.2] · #link(<sec-5-3>)[5.3] · #link(<sec-6-2>)[6.2] · #link(<sec-6-8>)[6.8] · #link(<sec-6-9>)[6.9] · #link(<sec-6-10>)[6.10]]
] <ref-A4>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[A5]  J. O. Berger. _Statistical Decision Theory and Bayesian Analysis_, 2nd ed. 특히 1.3절의 기대손실, 결정규칙, 위험.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-0-2>)[0.2] · #link(<sec-7-1>)[7.1] · #link(<sec-7-2>)[7.2] · #link(<sec-7-3>)[7.3] · #link(<sec-7-4>)[7.4] · #link(<sec-7-5>)[7.5] · #link(<sec-7-7>)[7.7]]
] <ref-A5>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[A6]  K. P. Murphy. _Probabilistic Machine Learning: An Introduction_. 특히 4–5장의 추정, 의사결정, 경험위험 최소화.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-7-2>)[7.2] · #link(<sec-7-4>)[7.4] · #link(<sec-7-5>)[7.5] · #link(<sec-7-6>)[7.6] · #link(<sec-9-1>)[9.1] · #link(<sec-9-2>)[9.2] · #link(<sec-9-4>)[9.4] · #link(<sec-9-6>)[9.6] · #link(<sec-11-5>)[11.5]]
] <ref-A6>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[A7]  K. P. Murphy. _Probabilistic Machine Learning: Advanced Topics_. 특히 20–26장의 생성모델과 25장의 확산모델.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-0-3>)[0.3] · #link(<sec-7-4>)[7.4] · #link(<sec-8-4>)[8.4] · #link(<sec-9-4>)[9.4] · #link(<sec-10-7>)[10.7] · #link(<sec-11-1>)[11.1] · #link(<sec-11-2>)[11.2] · #link(<sec-11-3>)[11.3] · #link(<sec-11-4>)[11.4] · #link(<sec-11-8>)[11.8]]
] <ref-A7>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[A8]  E. D. Sontag. _Mathematical Control Theory: Deterministic Finite Dimensional Systems_, 2nd ed. 특히 5–9장의 안정성, 관측가능성, 가치함수와 승수법.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-0-2>)[0.2] · #link(<sec-1-5>)[1.5] · #link(<sec-2-6>)[2.6] · #link(<sec-3-6>)[3.6] · #link(<sec-4-8>)[4.8] · #link(<sec-4-9>)[4.9] · #link(<sec-5-2>)[5.2] · #link(<sec-8-1>)[8.1] · #link(<sec-8-2>)[8.2] · #link(<sec-8-3>)[8.3]]
] <ref-A8>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[A9]  D. P. Bertsekas. _Dynamic Programming and Optimal Control_, Vols. I–II, 3rd ed. 동적계획법, 연속시간 제어, 무한시간 문제.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-0-4>)[0.4] · #link(<sec-1-1>)[1.1] · #link(<sec-1-4>)[1.4] · #link(<sec-4-7>)[4.7] · #link(<sec-7-7>)[7.7] · #link(<sec-8-4>)[8.4] · #link(<sec-8-5>)[8.5] · #link(<sec-8-7>)[8.7] · #link(<sec-8-8>)[8.8] · #link(<sec-10-2>)[10.2] · #link(<sec-10-4>)[10.4] · #link(<sec-10-6>)[10.6] · #link(<sec-10-7>)[10.7] · #link(<sec-14-3>)[14.3]]
] <ref-A9>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[A10]  W. H. Fleming, H. M. Soner. _Controlled Markov Processes and Viscosity Solutions_, 2nd ed. 동적계획 원리, 제어 확산과정, HJB.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-4-3>)[4.3] · #link(<sec-4-5>)[4.5] · #link(<sec-4-7>)[4.7] · #link(<sec-8-7>)[8.7] · #link(<sec-10-1>)[10.1] · #link(<sec-10-5>)[10.5] · #link(<sec-12-8>)[12.8]]
] <ref-A10>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[A11]  J. Yong, X. Y. Zhou. _Stochastic Controls: Hamiltonian Systems and HJB Equations_. 확률 최적제어에서 최대원리와 동적계획법의 관계.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-3-3>)[3.3] · #link(<sec-8-5>)[8.5] · #link(<sec-8-6>)[8.6] · #link(<sec-8-8>)[8.8] · #link(<sec-9-5>)[9.5] · #link(<sec-10-1>)[10.1] · #link(<sec-12-8>)[12.8]]
] <ref-A11>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[A12]  D. P. Bertsekas. _A Course in Reinforcement Learning_. 정확한 동적계획법과 근사 동적계획법, 시뮬레이션 기반 정책 개선.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-5-6>)[5.6] · #link(<sec-10-6>)[10.6] · #link(<sec-12-1>)[12.1] · #link(<sec-12-2>)[12.2] · #link(<sec-12-5>)[12.5]]
] <ref-A12>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[A13]  A. Agarwal, K. Brantley, N. Jiang, S. M. Kakade, W. Sun. _Reinforcement Learning: Theory and Algorithms_. MDP와 Bellman 연산자, 표본복잡도, 탐색, 정책경사, 함수근사와 LQR.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-0-3>)[0.3] · #link(<sec-1-5>)[1.5] · #link(<sec-2-7>)[2.7] · #link(<sec-4-3>)[4.3] · #link(<sec-5-6>)[5.6] · #link(<sec-7-7>)[7.7] · #link(<sec-10-2>)[10.2] · #link(<sec-10-3>)[10.3] · #link(<sec-10-4>)[10.4] · #link(<sec-12-2>)[12.2] · #link(<sec-12-3>)[12.3] · #link(<sec-12-4>)[12.4] · #link(<sec-12-5>)[12.5] · #link(<sec-12-9>)[12.9] · #link(<sec-14-5>)[14.5]]
] <ref-A13>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[A14]  H. Risken. _The Fokker–Planck Equation: Methods of Solution and Applications_, 2nd ed. 확산과정의 밀도 진화와 7장의 선형응답·상관함수.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-6-8>)[6.8] · #link(<sec-6-10>)[6.10] · #link(<sec-11-3>)[11.3]]
] <ref-A14>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[A15]  S. Shalev-Shwartz, S. Ben-David. #link("https://www.cs.huji.ac.il/~shais/UnderstandingMachineLearning")[#text(fill: teal)[Understanding Machine Learning: From Theory to Algorithms]]. Cambridge University Press, 2014. 경험위험과 일반화, 학습 가능성.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-9-1>)[9.1] · #link(<sec-9-2>)[9.2] · #link(<sec-9-3>)[9.3]]
] <ref-A15>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[A16]  R. V. Kohn. #link("https://math.nyu.edu/~kohn/pde.finance/2014/section1.pdf")[#text(fill: teal)[PDE for Finance, Section 1]]. NYU 강의노트, 2014. Kolmogorov 전진·후진 방정식과 Feynman–Kac 공식.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-4-2>)[4.2] · #link(<sec-4-4>)[4.4] · #link(<sec-4-5>)[4.5] · #link(<sec-10-5>)[10.5]]
] <ref-A16>

== B. 핵심 원전과 기초 이론

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[B1]  H. Mori. #link("https://courses.physics.ucsd.edu/2020/Fall/physics210b/Mori-1965.pdf")[#text(fill: teal)[Transport, Collective Motion, and Brownian Motion]]. Progress of Theoretical Physics 33, 423–455, 1965.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-5-3>)[5.3] · #link(<sec-6-9>)[6.9]]
] <ref-B1>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[B2]  R. Kubo. #link("https://www.zib.de/userpage/donati/stochastics2023/06/references/Kubo1966.pdf")[#text(fill: teal)[The Fluctuation-Dissipation Theorem]]. Reports on Progress in Physics 29, 255, 1966. 선형응답 이론의 종합 논문.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-6-9>)[6.9]]
] <ref-B2>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[B3]  S. Amari. #link("https://bsi-ni.brain.riken.jp/modules/xoonips/file/85/076.pdf")[#text(fill: teal)[Differential Geometry of Curved Exponential Families—Curvatures and Information Loss]]. The Annals of Statistics 10, 357–385, 1982.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-2-3>)[2.3] · #link(<sec-6-3>)[6.3] · #link(<sec-6-4>)[6.4] · #link(<sec-6-5>)[6.5] · #link(<sec-6-6>)[6.6]]
] <ref-B3>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[B4]  R. Jordan, D. Kinderlehrer, F. Otto. #link("https://www.ceremade.dauphine.fr/~carlier/JorKinOtto")[#text(fill: teal)[The Variational Formulation of the Fokker–Planck Equation]]. SIAM Journal on Mathematical Analysis 29, 1–17, 1998. DOI 10.1137/S0036141096303359.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-6-13>)[6.13]]
] <ref-B4>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[B5]  A. Jacot, F. Gabriel, C. Hongler. #link("https://arxiv.org/pdf/1806.07572")[#text(fill: teal)[Neural Tangent Kernel: Convergence and Generalization in Neural Networks]]. NeurIPS 2018.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-9-8>)[9.8]]
] <ref-B5>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[B6]  J. Ho, A. Jain, P. Abbeel. #link("https://arxiv.org/pdf/2006.11239")[#text(fill: teal)[Denoising Diffusion Probabilistic Models]]. NeurIPS 2020.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-11-2>)[11.2] · #link(<sec-11-4>)[11.4]]
] <ref-B6>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[B7]  Y. Lipman et al. #link("https://openreview.net/pdf?id=PqvMRDCJT9t")[#text(fill: teal)[Flow Matching for Generative Modeling]]. ICLR 2023.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-7-6>)[7.6] · #link(<sec-11-2>)[11.2] · #link(<sec-11-5>)[11.5] · #link(<sec-11-6>)[11.6] · #link(<sec-11-7>)[11.7]]
] <ref-B7>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[B8]  J. Schulman et al. #link("https://arxiv.org/pdf/1502.05477")[#text(fill: teal)[Trust Region Policy Optimization]]. ICML 2015.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-12-6>)[12.6]]
] <ref-B8>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[B9]  J. Schulman et al. #link("https://arxiv.org/pdf/1707.06347")[#text(fill: teal)[Proximal Policy Optimization Algorithms]]. 프리프린트 · arXiv:1707.06347, 2017.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-12-6>)[12.6]]
] <ref-B9>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[B10]  T. Haarnoja et al. #link("https://arxiv.org/pdf/1801.01290")[#text(fill: teal)[Soft Actor-Critic: Off-Policy Maximum Entropy Deep Reinforcement Learning with a Stochastic Actor]]. ICML 2018.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-12-7>)[12.7]]
] <ref-B10>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[B11]  R. Rafailov et al. #link("https://arxiv.org/pdf/2305.18290")[#text(fill: teal)[Direct Preference Optimization: Your Language Model is Secretly a Reward Model]]. NeurIPS 2023.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-13-4>)[13.4]]
] <ref-B11>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[B12]  Z. Shao et al. #link("https://arxiv.org/pdf/2402.03300")[#text(fill: teal)[DeepSeekMath: Pushing the Limits of Mathematical Reasoning in Open Language Models]]. 프리프린트 · arXiv:2402.03300, 2024. GRPO 제안.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-13-4>)[13.4]]
] <ref-B12>

== C. 분야 간 연결 문헌

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[C1]  A. J. Chorin, O. H. Hald, R. Kupferman. #link("https://math.berkeley.edu/~chorin/CHK02.pdf")[#text(fill: teal)[Optimal Prediction with Memory]]. Physica D 166, 239–257, 2002.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-1-4>)[1.4] · #link(<sec-5-1>)[5.1] · #link(<sec-5-3>)[5.3]]
] <ref-C1>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[C2]  S. Klus et al. #link("https://arxiv.org/pdf/1909.10638")[#text(fill: teal)[Data-Driven Approximation of the Koopman Generator: Model Reduction, System Identification, and Control]]. Physica D, 2020.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-2-6>)[2.6] · #link(<sec-3-7>)[3.7] · #link(<sec-4-1>)[4.1] · #link(<sec-4-4>)[4.4] · #link(<sec-4-8>)[4.8] · #link(<sec-5-4>)[5.4] · #link(<sec-5-7>)[5.7] · #link(<sec-7-1>)[7.1]]
] <ref-C2>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[C3]  F. Nielsen. #link("https://franknielsen.github.io/entropy-22-01100-v2.pdf")[#text(fill: teal)[An Elementary Introduction to Information Geometry]]. Entropy 22, 1100, 2020. 정보기하 리뷰.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-1-2>)[1.2] · #link(<sec-2-4>)[2.4] · #link(<sec-3-1>)[3.1] · #link(<sec-3-2>)[3.2] · #link(<sec-5-5>)[5.5] · #link(<sec-6-4>)[6.4] · #link(<sec-6-5>)[6.5] · #link(<sec-6-6>)[6.6] · #link(<sec-6-7>)[6.7] · #link(<sec-6-14>)[6.14]]
] <ref-C3>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[C4]  L. Ambrosio, N. Gigli. #link("https://iris.sissa.it/bitstream/20.500.11767/15116/1/users_guide-final.pdf")[#text(fill: teal)[A User’s Guide to Optimal Transport]]. Lecture Notes in Mathematics 2062, 1–155, Springer, 2013.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-1-2>)[1.2] · #link(<sec-2-1>)[2.1] · #link(<sec-2-4>)[2.4] · #link(<sec-3-2>)[3.2] · #link(<sec-3-5>)[3.5] · #link(<sec-6-11>)[6.11] · #link(<sec-6-12>)[6.12] · #link(<sec-6-13>)[6.13] · #link(<sec-6-14>)[6.14] · #link(<sec-11-1>)[11.1] · #link(<sec-11-6>)[11.6]]
] <ref-C4>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[C5]  S. Kakade. #link("https://papers.nips.cc/paper_files/paper/2001/file/4b86abe48d358ecf194c56c69108433e-Paper.pdf")[#text(fill: teal)[A Natural Policy Gradient]]. NeurIPS 2001.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-6-7>)[6.7] · #link(<sec-9-6>)[9.6] · #link(<sec-12-6>)[12.6]]
] <ref-C5>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[C6]  H. J. Kappen. #link("https://arxiv.org/pdf/physics/0505066")[#text(fill: teal)[Path Integrals and Symmetry Breaking for Optimal Control Theory]]. Journal of Statistical Mechanics, P11011, 2005.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-10-5>)[10.5] · #link(<sec-13-3>)[13.3]]
] <ref-C6>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[C7]  C. Léonard. #link("https://www.math.ucdavis.edu/~saito/data/acha.read.s19/leonard_survey-schroedinger-problem-optxport.pdf")[#text(fill: teal)[A Survey of the Schrödinger Problem and Some of Its Connections with Optimal Transport]]. Discrete and Continuous Dynamical Systems 34, 1533–1574, 2014. 리뷰.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-1-3>)[1.3] · #link(<sec-10-3>)[10.3] · #link(<sec-13-1>)[13.1] · #link(<sec-13-2>)[13.2]]
] <ref-C7>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[C8]  D. P. Bertsekas. #link("https://web.mit.edu/dimitrib/www/Bertsekas_NMPC_IFAC.pdf")[#text(fill: teal)[Model Predictive Control and Reinforcement Learning: A Unified Framework Based on Dynamic Programming]]. IFAC-PapersOnLine, 2024. 저자 공개본.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-12-1>)[12.1] · #link(<sec-14-2>)[14.2]]
] <ref-C8>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[C9]  S. Levine. #link("https://arxiv.org/pdf/1805.00909")[#text(fill: teal)[Reinforcement Learning and Control as Probabilistic Inference: Tutorial and Review]]. 프리프린트 · arXiv:1805.00909, 2018. 튜토리얼.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-12-7>)[12.7] · #link(<sec-13-3>)[13.3]]
] <ref-C9>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[C10]  V. De Bortoli et al. #link("https://arxiv.org/pdf/2106.01357")[#text(fill: teal)[Diffusion Schrödinger Bridge with Applications to Score-Based Generative Modeling]]. NeurIPS 2021.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-13-2>)[13.2]]
] <ref-C10>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[C11]  R. T. Q. Chen et al. #link("https://arxiv.org/pdf/1806.07366")[#text(fill: teal)[Neural Ordinary Differential Equations]]. NeurIPS 2018.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-9-5>)[9.5] · #link(<sec-11-7>)[11.7]]
] <ref-C11>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[C12]  Qianxiao Li, Cheng Tai, Weinan E. #link("https://proceedings.mlr.press/v70/li17f/li17f.pdf")[#text(fill: teal)[Stochastic Modified Equations and Adaptive Stochastic Gradient Algorithms]]. ICML 2017.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-9-7>)[9.7]]
] <ref-C12>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[C13]  G. J. Pappas, G. Lafferriere, S. Sastry. #link("https://digicoll.lib.berkeley.edu/nanna/record/135458/files/ERL-98-16.pdf?registerDownload=1&version=1&withMetadata=0&withWatermark=0")[#text(fill: teal)[Hierarchically Consistent Control Systems]]. UC Berkeley 기술보고서 UCB/ERL M98/16, 1998. 정의 3.1–3.3.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-2-2>)[2.2] · #link(<sec-2-7>)[2.7] · #link(<sec-3-6>)[3.6] · #link(<sec-5-1>)[5.1] · #link(<sec-8-1>)[8.1]]
] <ref-C13>

== D. 응용과 후속 검증

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[D1]  E. J. Hu et al. #link("https://arxiv.org/pdf/2106.09685")[#text(fill: teal)[LoRA: Low-Rank Adaptation of Large Language Models]]. ICLR 2022 · 최초 공개 2021.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-9-9>)[9.9] · #link(<sec-11-8>)[11.8]]
] <ref-D1>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[D2]  K. Black et al. #link("https://arxiv.org/pdf/2305.13301")[#text(fill: teal)[Training Diffusion Models with Reinforcement Learning]]. ICLR 2024 · 최초 공개 2023. DDPO.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-13-4>)[13.4]]
] <ref-D2>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[D3]  L. Ouyang et al. #link("https://arxiv.org/pdf/2203.02155")[#text(fill: teal)[Training Language Models to Follow Instructions with Human Feedback]]. NeurIPS 2022. InstructGPT.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-13-4>)[13.4]]
] <ref-D3>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[D4]  C. Chi et al. #link("https://arxiv.org/pdf/2303.04137")[#text(fill: teal)[Diffusion Policy: Visuomotor Policy Learning via Action Diffusion]]. Robotics: Science and Systems 2023.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-13-5>)[13.5]]
] <ref-D4>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[D5]  D. Hafner et al. #link("https://arxiv.org/pdf/1811.04551")[#text(fill: teal)[Learning Latent Dynamics for Planning from Pixels]]. ICML 2019 · 최초 공개 2018. PlaNet.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-14-1>)[14.1] · #link(<sec-14-2>)[14.2] · #link(<sec-14-3>)[14.3]]
] <ref-D5>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[D6]  D. Hafner et al. #link("https://arxiv.org/pdf/2301.04104")[#text(fill: teal)[Mastering Diverse Domains through World Models]]. DreamerV3 · 최초 공개 2023. 출판판은 #link("https://doi.org/10.1038/s41586-025-08744-2")[Mastering diverse control tasks through world models], Nature, 2025.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-14-1>)[14.1] · #link(<sec-14-2>)[14.2] · #link(<sec-14-5>)[14.5]]
] <ref-D6>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[D7]  M. J. Kim et al. #link("https://arxiv.org/html/2406.09246v1")[#text(fill: teal)[OpenVLA: An Open-Source Vision-Language-Action Model]]. CoRL 2024 · PMLR 270, 2025.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-14-4>)[14.4] · #link(<sec-14-5>)[14.5]]
] <ref-D7>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[D8]  J. Liu et al. #link("https://arxiv.org/pdf/2505.05470")[#text(fill: teal)[Flow-GRPO: Training Flow Matching Models via Online RL]]. NeurIPS 2025.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-13-4>)[13.4]]
] <ref-D8>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[D9]  K. Black et al. #link("https://arxiv.org/pdf/2410.24164")[#text(fill: teal)[π₀: A Vision-Language-Action Flow Model for General Robot Control]]. Robotics: Science and Systems 2025 · 최초 공개 2024.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-13-5>)[13.5] · #link(<sec-14-4>)[14.4]]
] <ref-D9>

=== 적용 한계와 후속 검증

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[D10]  M. Seleznova, G. Kutyniok. #link("https://proceedings.mlr.press/v145/seleznova22a/seleznova22a.pdf")[#text(fill: teal)[Analyzing Finite Neural Networks: Can We Trust Neural Tangent Kernel Theory?]]. PMLR 145, 868–895, 2022.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-9-8>)[9.8]]
] <ref-D10>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[D11]  D. Biderman et al. #link("https://arxiv.org/pdf/2405.09673")[#text(fill: teal)[LoRA Learns Less and Forgets Less]]. Transactions on Machine Learning Research, 2024.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-9-9>)[9.9]]
] <ref-D11>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[D12]  L. Engstrom et al. #link("https://arxiv.org/pdf/2005.12729")[#text(fill: teal)[Implementation Matters in Deep Policy Gradients: A Case Study on PPO and TRPO]]. ICLR 2020.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-12-6>)[12.6]]
] <ref-D12>

#block(breakable: false, above: 7pt, below: 5pt)[
  #text(weight: "bold", fill: ink)[D13]  Z. Liu et al. #link("https://arxiv.org/pdf/2503.20783")[#text(fill: teal)[Understanding R1-Zero-Like Training: A Critical Perspective]]. COLM 2025.

  #text(size: 9pt, fill: teal)[관련 절  #link(<sec-13-4>)[13.4]]
] <ref-D13>
