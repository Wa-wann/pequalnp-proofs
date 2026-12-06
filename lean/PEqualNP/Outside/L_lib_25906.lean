import Mathlib
import PEqualNP.Defs

namespace PEqualNP.Outside.L_lib_25906_aux

def rows : Array (Array Nat) := #[#[0, 3, 5], #[7, 9, 11], #[13, 14, 0], #[16, 18, 20], #[22, 24, 27], #[28, 30, 32], #[0, 35, 10], #[37, 38, 1], #[27, 40, 38], #[43, 45, 46], #[29, 41, 18], #[48, 18, 50], #[44, 52, 15], #[52, 31, 18], #[53, 55, 57], #[59, 6, 40], #[47, 55, 60], #[63, 65, 35], #[61, 50, 67], #[68, 70, 73], #[33, 37, 72], #[74, 16, 18], #[57, 28, 53], #[77, 42, 73], #[77, 50, 78], #[63, 13, 19], #[56, 21, 34], #[53, 70, 30], #[11, 75, 79], #[40, 53, 68], #[43, 80, 14], #[47, 31, 73], #[82, 85, 45], #[47, 87, 89], #[91, 6, 0], #[48, 27, 84], #[36, 47, 45], #[53, 92, 51], #[94, 21, 51], #[0, 4, 35], #[59, 5, 17], #[57, 5, 95], #[19, 90, 75], #[60, 45, 22], #[11, 80, 23], #[29, 96, 88], #[86, 4, 48], #[36, 56, 44], #[32, 41, 95], #[77, 75, 57], #[18, 56, 61], #[25, 2, 12], #[67, 60, 99], #[31, 39, 1], #[25, 11, 73], #[0, 40, 100], #[91, 18, 100], #[89, 99, 22], #[53, 101, 82], #[100, 77, 52], #[94, 92, 1], #[94, 69, 48], #[80, 22, 41], #[50, 0, 81], #[60, 1, 37], #[58, 21, 82], #[26, 12, 96], #[6, 90, 68], #[56, 96, 9], #[17, 37, 0], #[46, 58, 30], #[64, 28, 46], #[7, 19, 5]]
def lit (i : Nat) := ((rows[i / 3]?.getD #[]).getD (i % 3) 0)
def bit (w k : Nat) := w.testBit (k / 2) != (k % 2 == 1)
def special (w p q i : Nat) : Bool :=
  if i == p then false != (lit i % 2 == 1)
  else if i == q then true != (lit i % 2 == 1)
  else bit w (lit i)
def diverse (x y z : Bool) := (x != y) || (y != z)
def checkPair (p q w : Nat) : Bool :=
  lit p / 2 == lit q / 2 && (List.range 73).all fun c =>
    let k := 3*c
    let valid := fun i => i == p || i == q || lit i / 2 != lit p / 2
    let differs := fun i j => valid i && valid j && (special w p q i != special w p q j)
    differs k (k+1) || differs k (k+2) || differs (k+1) (k+2)

def witnesses : List (Nat × Nat × Nat) := [(1,154,862862251457172), (2,124,299911884110482), (3,46,467406034978355), (3,103,2020124894458418), (3,216,1600042195158323), (4,206,537774913373739), (5,132,471943802209819), (6,76,1292180276587564), (6,199,203560684980776), (7,38,405455739484951), (7,92,915639071986451), (9,122,2163668572653107), (9,207,280105491611339), (10,32,923335654569271), (10,217,1072867104183795), (11,79,203420288078699), (11,115,1036587341370339), (12,131,91010713703893), (12,173,935432288392151), (12,187,959604348605397), (13,162,90740130762197), (14,24,120101961400933), (14,106,923438733477175), (14,198,1949687429924139), (15,135,442240120098261), (16,212,513179960692181), (17,60,513188550594005), (18,193,137451738821418), (19,80,17734546078924), (20,84,414631752452883), (20,132,925534676636435), (21,108,106937286034405), (21,141,106937281839973), (21,208,115600291693157), (22,26,1150931328759268), (22,160,18806381553960), (23,104,106937282101988), (23,161,1030497582254602), (23,165,997000628061924), (23,190,635261192405732), (25,31,740213096645221), (25,47,1030484803929651), (27,70,370396055784084), (27,90,91521681698277), (28,110,300025698896532), (28,143,89365639367140), (29,48,959344648704787), (29,93,1945179850478955), (29,109,22238017174554), (30,67,17734810253768), (31,145,94816061582805), (31,166,17852932062408), (32,150,2149499228064981), (33,105,124495717149223), (33,140,1254864801526314), (33,185,371385938922228), (35,113,687440819857957), (35,189,353793731887652), (36,143,131129748466469), (37,68,1683656343208739), (37,179,125082505743205), (39,68,269647889711717), (39,88,740235096829669), (39,111,687441358826213), (39,174,131092250045157), (40,94,1329461933004139), (40,159,1557139067831320), (41,150,230202843021669), (42,111,686651341863899), (43,49,651483545664467), (44,123,959621544072147), (45,120,2162828772263475), (45,195,915052809831669), (48,215,1327362501192748), (50,152,695720635071443), (51,75,1292180276587564), (52,213,1327362501192748), (53,80,1300978516962348), (54,129,88811556226021), (54,192,94824651715797), (56,156,88804040033253), (58,82,923335654274359), (59,62,1030394503072296), (59,164,202461173353160), (60,144,467444549583400), (61,194,467444549386792), (63,85,485002644114203), (63,148,115462852805477), (64,207,115600291693157), (65,169,960122663799067), (66,78,17734546013388), (66,123,17734546012616), (66,142,89230211590436), (66,204,17751189010900), (69,147,961630365256661), (71,164,370290694867668), (73,113,960532799621907), (73,116,1030901543799571), (74,86,485002644114203), (77,217,924435165008339), (78,149,124258945762149), (78,151,353210723090805), (79,196,2162580105538200), (80,119,915639071986135), (81,111,2049235494008119), (83,159,747923093916360), (87,188,1292161105341448), (89,184,159681309654026), (91,133,88815852293093), (91,186,959600053634021), (91,191,244947592860643), (95,164,370288553675412), (96,176,1144336416817636), (96,197,88528218412373), (97,107,133296094652967), (98,110,208061807274536), (98,130,128893222595109), (99,109,172879718984744), (100,138,164079339383850), (101,137,1389002937489003), (101,171,155283246361640), (102,127,369663629642452), (102,168,1150931071595236), (102,202,96526285585124), (108,194,14308583977514), (109,210,513188550626773), (112,181,888959328637723), (114,125,17751725947336), (114,180,853793747030867), (114,183,931034225103831), (117,165,88120196387284), (118,218,88805254156755), (121,124,17734546012616), (124,139,164079339383848), (124,218,509100022748531), (125,146,658178331868629), (128,148,299716463356564), (129,152,965133185645331), (129,157,718233199782938), (131,134,955726503555607), (132,163,90327813901781), (136,200,203562832464424), (136,205,17819908540884), (147,178,1150899127614668), (153,162,376885751114644), (155,199,1311969477068075), (158,172,155287541328906), (166,188,1404332872902923), (167,170,137695344011531), (167,175,131092247947813), (167,177,124532749929317), (182,193,616280450202394), (184,203,89893778131684), (190,193,1260879358251978), (193,209,89326859790820)]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem validWitnesses : witnesses.all (fun e => checkPair e.1 e.2.1 e.2.2) = true := by decide

def endpoints := witnesses.map fun e => (e.1,e.2.1)

def merge (labels : List Nat) (edge : Nat × Nat) :=
  labels.map fun t => if t = labels.getD edge.1 0 then labels.getD edge.2 0 else t

def components := endpoints.foldl merge (List.range 219)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem componentCount : components.eraseDups.length = 64 := by decide


def deletionModels : Array Nat := #[370290828835734, 18446980790980, 203560684980840, 18584950323404, 14411540275752, 513188684877269, 18584950455500, 27744332753194, 124495180270309, 17848568986634, 17844343176392, 124500018407973, 17846423600328, 14309523501354, 164079071079468, 18449121262028, 164079205297196, 915636924502995, 95512920225237, 95443126746581, 90804555271637, 124396384717669, 17846490709192, 300025164122772, 555921144105747, 915639071986643, 18584950324428, 95408767008213, 555371388291859, 159668424748072, 17848571083786, 299988533176980, 128898058627623, 172879727373352, 124670132521700, 124500012116519, 14308584763946, 202564319677128, 18948116265994, 88813844091349, 17846215227852, 18447511386824, 370254322395796, 128897517562405, 18439055653604, 513192979828181, 164083634351144, 26642510331080, 94824651517397, 124258945827685, 14307376083498, 370290828835732, 95504330290645, 32142361962792, 14411540279850, 22840731431652, 124496937298187, 155287541328936, 131096545012263, 125083579482981, 272934137858760, 96508031978212, 854794744548, 1945715901156, 14308584043050, 89911208363365, 203560684980778, 95981898345124, 18446980790996, 18948116261160, 512643224522197, 915641219470291, 18447511386828]

def deletionOK (i : Nat) := (List.range 73).all fun j =>
  let w := deletionModels.getD i 0
  i == j || diverse (bit w (lit (3*j))) (bit w (lit (3*j+1))) (bit w (lit (3*j+2)))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem validDeletions : (List.range 73).all deletionOK = true := by decide


def representatives : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 21, 22, 25, 27, 28, 29, 30, 33, 34, 35, 37, 40, 43, 44, 45, 50, 51, 52, 55, 56, 57, 58, 59, 63, 65, 69, 72, 74, 89, 91, 96, 97, 100, 101, 102, 112, 114, 126, 136, 158, 167, 201, 211, 214]
theorem representativesCount : representatives.length = 64 := by decide
theorem covered (copy : Nat → Nat) (he : ∀ k, k < 155 → copy (witnesses[k]!.1) = copy (witnesses[k]!.2.1)) : ∀ i < 219, ∃ r ∈ representatives, copy i = copy r := by
  have h154 : copy 154 = copy 1 := (he 0 (by decide)).symm
  have h124 : copy 124 = copy 2 := (he 1 (by decide)).symm
  have h121 : copy 121 = copy 2 := (he 132 (by decide)).trans h124
  have h139 : copy 139 = copy 2 := (he 133 (by decide)).symm.trans h124
  have h218 : copy 218 = copy 2 := (he 134 (by decide)).symm.trans h124
  have h118 : copy 118 = copy 2 := (he 131 (by decide)).trans h218
  have h46 : copy 46 = copy 3 := (he 2 (by decide)).symm
  have h103 : copy 103 = copy 3 := (he 3 (by decide)).symm
  have h216 : copy 216 = copy 3 := (he 4 (by decide)).symm
  have h206 : copy 206 = copy 4 := (he 5 (by decide)).symm
  have h132 : copy 132 = copy 5 := (he 6 (by decide)).symm
  have h20 : copy 20 = copy 5 := (he 30 (by decide)).trans h132
  have h163 : copy 163 = copy 5 := (he 140 (by decide)).symm.trans h132
  have h84 : copy 84 = copy 5 := (he 29 (by decide)).symm.trans h20
  have h76 : copy 76 = copy 6 := (he 7 (by decide)).symm
  have h199 : copy 199 = copy 6 := (he 8 (by decide)).symm
  have h155 : copy 155 = copy 6 := (he 145 (by decide)).trans h199
  have h38 : copy 38 = copy 7 := (he 9 (by decide)).symm
  have h92 : copy 92 = copy 7 := (he 10 (by decide)).symm
  have h122 : copy 122 = copy 9 := (he 11 (by decide)).symm
  have h207 : copy 207 = copy 9 := (he 12 (by decide)).symm
  have h64 : copy 64 = copy 9 := (he 88 (by decide)).trans h207
  have h32 : copy 32 = copy 10 := (he 13 (by decide)).symm
  have h217 : copy 217 = copy 10 := (he 14 (by decide)).symm
  have h150 : copy 150 = copy 10 := (he 52 (by decide)).symm.trans h32
  have h77 : copy 77 = copy 10 := (he 99 (by decide)).trans h217
  have h41 : copy 41 = copy 10 := (he 67 (by decide)).trans h150
  have h79 : copy 79 = copy 11 := (he 15 (by decide)).symm
  have h115 : copy 115 = copy 11 := (he 16 (by decide)).symm
  have h196 : copy 196 = copy 11 := (he 102 (by decide)).symm.trans h79
  have h131 : copy 131 = copy 12 := (he 17 (by decide)).symm
  have h173 : copy 173 = copy 12 := (he 18 (by decide)).symm
  have h187 : copy 187 = copy 12 := (he 19 (by decide)).symm
  have h134 : copy 134 = copy 12 := (he 139 (by decide)).symm.trans h131
  have h162 : copy 162 = copy 13 := (he 20 (by decide)).symm
  have h153 : copy 153 = copy 13 := (he 144 (by decide)).trans h162
  have h24 : copy 24 = copy 14 := (he 21 (by decide)).symm
  have h106 : copy 106 = copy 14 := (he 22 (by decide)).symm
  have h198 : copy 198 = copy 14 := (he 23 (by decide)).symm
  have h135 : copy 135 = copy 15 := (he 24 (by decide)).symm
  have h212 : copy 212 = copy 16 := (he 25 (by decide)).symm
  have h60 : copy 60 = copy 17 := (he 26 (by decide)).symm
  have h144 : copy 144 = copy 17 := (he 84 (by decide)).symm.trans h60
  have h193 : copy 193 = copy 18 := (he 27 (by decide)).symm
  have h182 : copy 182 = copy 18 := (he 151 (by decide)).trans h193
  have h190 : copy 190 = copy 18 := (he 153 (by decide)).trans h193
  have h209 : copy 209 = copy 18 := (he 154 (by decide)).symm.trans h193
  have h23 : copy 23 = copy 18 := (he 39 (by decide)).trans h190
  have h104 : copy 104 = copy 18 := (he 36 (by decide)).symm.trans h23
  have h161 : copy 161 = copy 18 := (he 37 (by decide)).symm.trans h23
  have h165 : copy 165 = copy 18 := (he 38 (by decide)).symm.trans h23
  have h117 : copy 117 = copy 18 := (he 130 (by decide)).trans h165
  have h80 : copy 80 = copy 19 := (he 28 (by decide)).symm
  have h53 : copy 53 = copy 19 := (he 77 (by decide)).trans h80
  have h119 : copy 119 = copy 19 := (he 103 (by decide)).symm.trans h80
  have h108 : copy 108 = copy 21 := (he 31 (by decide)).symm
  have h141 : copy 141 = copy 21 := (he 32 (by decide)).symm
  have h208 : copy 208 = copy 21 := (he 33 (by decide)).symm
  have h194 : copy 194 = copy 21 := (he 124 (by decide)).symm.trans h108
  have h61 : copy 61 = copy 21 := (he 85 (by decide)).trans h194
  have h26 : copy 26 = copy 22 := (he 34 (by decide)).symm
  have h160 : copy 160 = copy 22 := (he 35 (by decide)).symm
  have h31 : copy 31 = copy 25 := (he 40 (by decide)).symm
  have h47 : copy 47 = copy 25 := (he 41 (by decide)).symm
  have h145 : copy 145 = copy 25 := (he 50 (by decide)).symm.trans h31
  have h166 : copy 166 = copy 25 := (he 51 (by decide)).symm.trans h31
  have h188 : copy 188 = copy 25 := (he 147 (by decide)).symm.trans h166
  have h87 : copy 87 = copy 25 := (he 106 (by decide)).trans h188
  have h70 : copy 70 = copy 27 := (he 42 (by decide)).symm
  have h90 : copy 90 = copy 27 := (he 43 (by decide)).symm
  have h110 : copy 110 = copy 28 := (he 44 (by decide)).symm
  have h143 : copy 143 = copy 28 := (he 45 (by decide)).symm
  have h98 : copy 98 = copy 28 := (he 115 (by decide)).trans h110
  have h36 : copy 36 = copy 28 := (he 58 (by decide)).trans h143
  have h130 : copy 130 = copy 28 := (he 116 (by decide)).symm.trans h98
  have h48 : copy 48 = copy 29 := (he 46 (by decide)).symm
  have h93 : copy 93 = copy 29 := (he 47 (by decide)).symm
  have h109 : copy 109 = copy 29 := (he 48 (by decide)).symm
  have h215 : copy 215 = copy 29 := (he 73 (by decide)).symm.trans h48
  have h99 : copy 99 = copy 29 := (he 117 (by decide)).trans h109
  have h210 : copy 210 = copy 29 := (he 125 (by decide)).symm.trans h109
  have h67 : copy 67 = copy 30 := (he 49 (by decide)).symm
  have h105 : copy 105 = copy 33 := (he 53 (by decide)).symm
  have h140 : copy 140 = copy 33 := (he 54 (by decide)).symm
  have h185 : copy 185 = copy 33 := (he 55 (by decide)).symm
  have h113 : copy 113 = copy 35 := (he 56 (by decide)).symm
  have h189 : copy 189 = copy 35 := (he 57 (by decide)).symm
  have h73 : copy 73 = copy 35 := (he 96 (by decide)).trans h113
  have h116 : copy 116 = copy 35 := (he 97 (by decide)).symm.trans h73
  have h68 : copy 68 = copy 37 := (he 59 (by decide)).symm
  have h179 : copy 179 = copy 37 := (he 60 (by decide)).symm
  have h39 : copy 39 = copy 37 := (he 61 (by decide)).trans h68
  have h88 : copy 88 = copy 37 := (he 62 (by decide)).symm.trans h39
  have h111 : copy 111 = copy 37 := (he 63 (by decide)).symm.trans h39
  have h174 : copy 174 = copy 37 := (he 64 (by decide)).symm.trans h39
  have h42 : copy 42 = copy 37 := (he 68 (by decide)).trans h111
  have h81 : copy 81 = copy 37 := (he 104 (by decide)).trans h111
  have h94 : copy 94 = copy 40 := (he 65 (by decide)).symm
  have h159 : copy 159 = copy 40 := (he 66 (by decide)).symm
  have h83 : copy 83 = copy 40 := (he 105 (by decide)).trans h159
  have h49 : copy 49 = copy 43 := (he 69 (by decide)).symm
  have h123 : copy 123 = copy 44 := (he 70 (by decide)).symm
  have h66 : copy 66 = copy 44 := (he 91 (by decide)).trans h123
  have h78 : copy 78 = copy 44 := (he 90 (by decide)).symm.trans h66
  have h142 : copy 142 = copy 44 := (he 92 (by decide)).symm.trans h66
  have h204 : copy 204 = copy 44 := (he 93 (by decide)).symm.trans h66
  have h149 : copy 149 = copy 44 := (he 100 (by decide)).symm.trans h78
  have h151 : copy 151 = copy 44 := (he 101 (by decide)).symm.trans h78
  have h120 : copy 120 = copy 45 := (he 71 (by decide)).symm
  have h195 : copy 195 = copy 45 := (he 72 (by decide)).symm
  have h152 : copy 152 = copy 50 := (he 74 (by decide)).symm
  have h129 : copy 129 = copy 50 := (he 137 (by decide)).trans h152
  have h54 : copy 54 = copy 50 := (he 78 (by decide)).trans h129
  have h157 : copy 157 = copy 50 := (he 138 (by decide)).symm.trans h129
  have h192 : copy 192 = copy 50 := (he 79 (by decide)).symm.trans h54
  have h75 : copy 75 = copy 51 := (he 75 (by decide)).symm
  have h213 : copy 213 = copy 52 := (he 76 (by decide)).symm
  have h156 : copy 156 = copy 56 := (he 80 (by decide)).symm
  have h82 : copy 82 = copy 58 := (he 81 (by decide)).symm
  have h62 : copy 62 = copy 59 := (he 82 (by decide)).symm
  have h164 : copy 164 = copy 59 := (he 83 (by decide)).symm
  have h71 : copy 71 = copy 59 := (he 95 (by decide)).trans h164
  have h95 : copy 95 = copy 59 := (he 111 (by decide)).trans h164
  have h85 : copy 85 = copy 63 := (he 86 (by decide)).symm
  have h148 : copy 148 = copy 63 := (he 87 (by decide)).symm
  have h128 : copy 128 = copy 63 := (he 136 (by decide)).trans h148
  have h169 : copy 169 = copy 65 := (he 89 (by decide)).symm
  have h147 : copy 147 = copy 69 := (he 94 (by decide)).symm
  have h178 : copy 178 = copy 69 := (he 143 (by decide)).symm.trans h147
  have h86 : copy 86 = copy 74 := (he 98 (by decide)).symm
  have h184 : copy 184 = copy 89 := (he 107 (by decide)).symm
  have h203 : copy 203 = copy 89 := (he 152 (by decide)).symm.trans h184
  have h133 : copy 133 = copy 91 := (he 108 (by decide)).symm
  have h186 : copy 186 = copy 91 := (he 109 (by decide)).symm
  have h191 : copy 191 = copy 91 := (he 110 (by decide)).symm
  have h176 : copy 176 = copy 96 := (he 112 (by decide)).symm
  have h197 : copy 197 = copy 96 := (he 113 (by decide)).symm
  have h107 : copy 107 = copy 97 := (he 114 (by decide)).symm
  have h138 : copy 138 = copy 100 := (he 118 (by decide)).symm
  have h137 : copy 137 = copy 101 := (he 119 (by decide)).symm
  have h171 : copy 171 = copy 101 := (he 120 (by decide)).symm
  have h127 : copy 127 = copy 102 := (he 121 (by decide)).symm
  have h168 : copy 168 = copy 102 := (he 122 (by decide)).symm
  have h202 : copy 202 = copy 102 := (he 123 (by decide)).symm
  have h181 : copy 181 = copy 112 := (he 126 (by decide)).symm
  have h125 : copy 125 = copy 114 := (he 127 (by decide)).symm
  have h180 : copy 180 = copy 114 := (he 128 (by decide)).symm
  have h183 : copy 183 = copy 114 := (he 129 (by decide)).symm
  have h146 : copy 146 = copy 114 := (he 135 (by decide)).symm.trans h125
  have h200 : copy 200 = copy 136 := (he 141 (by decide)).symm
  have h205 : copy 205 = copy 136 := (he 142 (by decide)).symm
  have h172 : copy 172 = copy 158 := (he 146 (by decide)).symm
  have h170 : copy 170 = copy 167 := (he 148 (by decide)).symm
  have h175 : copy 175 = copy 167 := (he 149 (by decide)).symm
  have h177 : copy 177 = copy 167 := (he 150 (by decide)).symm
  intro i hi
  rcases i with _ | i
  · exact ⟨0, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨1, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨2, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨3, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨4, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨5, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨6, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨7, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨8, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨9, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨10, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨11, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨12, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨13, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨14, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨15, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨16, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨17, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨18, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨19, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨5, by decide, h20⟩
  rcases i with _ | i
  · exact ⟨21, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨22, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨18, by decide, h23⟩
  rcases i with _ | i
  · exact ⟨14, by decide, h24⟩
  rcases i with _ | i
  · exact ⟨25, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨22, by decide, h26⟩
  rcases i with _ | i
  · exact ⟨27, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨28, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨29, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨30, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨25, by decide, h31⟩
  rcases i with _ | i
  · exact ⟨10, by decide, h32⟩
  rcases i with _ | i
  · exact ⟨33, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨34, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨35, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨28, by decide, h36⟩
  rcases i with _ | i
  · exact ⟨37, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨7, by decide, h38⟩
  rcases i with _ | i
  · exact ⟨37, by decide, h39⟩
  rcases i with _ | i
  · exact ⟨40, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨10, by decide, h41⟩
  rcases i with _ | i
  · exact ⟨37, by decide, h42⟩
  rcases i with _ | i
  · exact ⟨43, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨44, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨45, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨3, by decide, h46⟩
  rcases i with _ | i
  · exact ⟨25, by decide, h47⟩
  rcases i with _ | i
  · exact ⟨29, by decide, h48⟩
  rcases i with _ | i
  · exact ⟨43, by decide, h49⟩
  rcases i with _ | i
  · exact ⟨50, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨51, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨52, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨19, by decide, h53⟩
  rcases i with _ | i
  · exact ⟨50, by decide, h54⟩
  rcases i with _ | i
  · exact ⟨55, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨56, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨57, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨58, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨59, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨17, by decide, h60⟩
  rcases i with _ | i
  · exact ⟨21, by decide, h61⟩
  rcases i with _ | i
  · exact ⟨59, by decide, h62⟩
  rcases i with _ | i
  · exact ⟨63, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨9, by decide, h64⟩
  rcases i with _ | i
  · exact ⟨65, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨44, by decide, h66⟩
  rcases i with _ | i
  · exact ⟨30, by decide, h67⟩
  rcases i with _ | i
  · exact ⟨37, by decide, h68⟩
  rcases i with _ | i
  · exact ⟨69, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨27, by decide, h70⟩
  rcases i with _ | i
  · exact ⟨59, by decide, h71⟩
  rcases i with _ | i
  · exact ⟨72, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨35, by decide, h73⟩
  rcases i with _ | i
  · exact ⟨74, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨51, by decide, h75⟩
  rcases i with _ | i
  · exact ⟨6, by decide, h76⟩
  rcases i with _ | i
  · exact ⟨10, by decide, h77⟩
  rcases i with _ | i
  · exact ⟨44, by decide, h78⟩
  rcases i with _ | i
  · exact ⟨11, by decide, h79⟩
  rcases i with _ | i
  · exact ⟨19, by decide, h80⟩
  rcases i with _ | i
  · exact ⟨37, by decide, h81⟩
  rcases i with _ | i
  · exact ⟨58, by decide, h82⟩
  rcases i with _ | i
  · exact ⟨40, by decide, h83⟩
  rcases i with _ | i
  · exact ⟨5, by decide, h84⟩
  rcases i with _ | i
  · exact ⟨63, by decide, h85⟩
  rcases i with _ | i
  · exact ⟨74, by decide, h86⟩
  rcases i with _ | i
  · exact ⟨25, by decide, h87⟩
  rcases i with _ | i
  · exact ⟨37, by decide, h88⟩
  rcases i with _ | i
  · exact ⟨89, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨27, by decide, h90⟩
  rcases i with _ | i
  · exact ⟨91, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨7, by decide, h92⟩
  rcases i with _ | i
  · exact ⟨29, by decide, h93⟩
  rcases i with _ | i
  · exact ⟨40, by decide, h94⟩
  rcases i with _ | i
  · exact ⟨59, by decide, h95⟩
  rcases i with _ | i
  · exact ⟨96, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨97, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨28, by decide, h98⟩
  rcases i with _ | i
  · exact ⟨29, by decide, h99⟩
  rcases i with _ | i
  · exact ⟨100, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨101, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨102, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨3, by decide, h103⟩
  rcases i with _ | i
  · exact ⟨18, by decide, h104⟩
  rcases i with _ | i
  · exact ⟨33, by decide, h105⟩
  rcases i with _ | i
  · exact ⟨14, by decide, h106⟩
  rcases i with _ | i
  · exact ⟨97, by decide, h107⟩
  rcases i with _ | i
  · exact ⟨21, by decide, h108⟩
  rcases i with _ | i
  · exact ⟨29, by decide, h109⟩
  rcases i with _ | i
  · exact ⟨28, by decide, h110⟩
  rcases i with _ | i
  · exact ⟨37, by decide, h111⟩
  rcases i with _ | i
  · exact ⟨112, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨35, by decide, h113⟩
  rcases i with _ | i
  · exact ⟨114, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨11, by decide, h115⟩
  rcases i with _ | i
  · exact ⟨35, by decide, h116⟩
  rcases i with _ | i
  · exact ⟨18, by decide, h117⟩
  rcases i with _ | i
  · exact ⟨2, by decide, h118⟩
  rcases i with _ | i
  · exact ⟨19, by decide, h119⟩
  rcases i with _ | i
  · exact ⟨45, by decide, h120⟩
  rcases i with _ | i
  · exact ⟨2, by decide, h121⟩
  rcases i with _ | i
  · exact ⟨9, by decide, h122⟩
  rcases i with _ | i
  · exact ⟨44, by decide, h123⟩
  rcases i with _ | i
  · exact ⟨2, by decide, h124⟩
  rcases i with _ | i
  · exact ⟨114, by decide, h125⟩
  rcases i with _ | i
  · exact ⟨126, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨102, by decide, h127⟩
  rcases i with _ | i
  · exact ⟨63, by decide, h128⟩
  rcases i with _ | i
  · exact ⟨50, by decide, h129⟩
  rcases i with _ | i
  · exact ⟨28, by decide, h130⟩
  rcases i with _ | i
  · exact ⟨12, by decide, h131⟩
  rcases i with _ | i
  · exact ⟨5, by decide, h132⟩
  rcases i with _ | i
  · exact ⟨91, by decide, h133⟩
  rcases i with _ | i
  · exact ⟨12, by decide, h134⟩
  rcases i with _ | i
  · exact ⟨15, by decide, h135⟩
  rcases i with _ | i
  · exact ⟨136, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨101, by decide, h137⟩
  rcases i with _ | i
  · exact ⟨100, by decide, h138⟩
  rcases i with _ | i
  · exact ⟨2, by decide, h139⟩
  rcases i with _ | i
  · exact ⟨33, by decide, h140⟩
  rcases i with _ | i
  · exact ⟨21, by decide, h141⟩
  rcases i with _ | i
  · exact ⟨44, by decide, h142⟩
  rcases i with _ | i
  · exact ⟨28, by decide, h143⟩
  rcases i with _ | i
  · exact ⟨17, by decide, h144⟩
  rcases i with _ | i
  · exact ⟨25, by decide, h145⟩
  rcases i with _ | i
  · exact ⟨114, by decide, h146⟩
  rcases i with _ | i
  · exact ⟨69, by decide, h147⟩
  rcases i with _ | i
  · exact ⟨63, by decide, h148⟩
  rcases i with _ | i
  · exact ⟨44, by decide, h149⟩
  rcases i with _ | i
  · exact ⟨10, by decide, h150⟩
  rcases i with _ | i
  · exact ⟨44, by decide, h151⟩
  rcases i with _ | i
  · exact ⟨50, by decide, h152⟩
  rcases i with _ | i
  · exact ⟨13, by decide, h153⟩
  rcases i with _ | i
  · exact ⟨1, by decide, h154⟩
  rcases i with _ | i
  · exact ⟨6, by decide, h155⟩
  rcases i with _ | i
  · exact ⟨56, by decide, h156⟩
  rcases i with _ | i
  · exact ⟨50, by decide, h157⟩
  rcases i with _ | i
  · exact ⟨158, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨40, by decide, h159⟩
  rcases i with _ | i
  · exact ⟨22, by decide, h160⟩
  rcases i with _ | i
  · exact ⟨18, by decide, h161⟩
  rcases i with _ | i
  · exact ⟨13, by decide, h162⟩
  rcases i with _ | i
  · exact ⟨5, by decide, h163⟩
  rcases i with _ | i
  · exact ⟨59, by decide, h164⟩
  rcases i with _ | i
  · exact ⟨18, by decide, h165⟩
  rcases i with _ | i
  · exact ⟨25, by decide, h166⟩
  rcases i with _ | i
  · exact ⟨167, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨102, by decide, h168⟩
  rcases i with _ | i
  · exact ⟨65, by decide, h169⟩
  rcases i with _ | i
  · exact ⟨167, by decide, h170⟩
  rcases i with _ | i
  · exact ⟨101, by decide, h171⟩
  rcases i with _ | i
  · exact ⟨158, by decide, h172⟩
  rcases i with _ | i
  · exact ⟨12, by decide, h173⟩
  rcases i with _ | i
  · exact ⟨37, by decide, h174⟩
  rcases i with _ | i
  · exact ⟨167, by decide, h175⟩
  rcases i with _ | i
  · exact ⟨96, by decide, h176⟩
  rcases i with _ | i
  · exact ⟨167, by decide, h177⟩
  rcases i with _ | i
  · exact ⟨69, by decide, h178⟩
  rcases i with _ | i
  · exact ⟨37, by decide, h179⟩
  rcases i with _ | i
  · exact ⟨114, by decide, h180⟩
  rcases i with _ | i
  · exact ⟨112, by decide, h181⟩
  rcases i with _ | i
  · exact ⟨18, by decide, h182⟩
  rcases i with _ | i
  · exact ⟨114, by decide, h183⟩
  rcases i with _ | i
  · exact ⟨89, by decide, h184⟩
  rcases i with _ | i
  · exact ⟨33, by decide, h185⟩
  rcases i with _ | i
  · exact ⟨91, by decide, h186⟩
  rcases i with _ | i
  · exact ⟨12, by decide, h187⟩
  rcases i with _ | i
  · exact ⟨25, by decide, h188⟩
  rcases i with _ | i
  · exact ⟨35, by decide, h189⟩
  rcases i with _ | i
  · exact ⟨18, by decide, h190⟩
  rcases i with _ | i
  · exact ⟨91, by decide, h191⟩
  rcases i with _ | i
  · exact ⟨50, by decide, h192⟩
  rcases i with _ | i
  · exact ⟨18, by decide, h193⟩
  rcases i with _ | i
  · exact ⟨21, by decide, h194⟩
  rcases i with _ | i
  · exact ⟨45, by decide, h195⟩
  rcases i with _ | i
  · exact ⟨11, by decide, h196⟩
  rcases i with _ | i
  · exact ⟨96, by decide, h197⟩
  rcases i with _ | i
  · exact ⟨14, by decide, h198⟩
  rcases i with _ | i
  · exact ⟨6, by decide, h199⟩
  rcases i with _ | i
  · exact ⟨136, by decide, h200⟩
  rcases i with _ | i
  · exact ⟨201, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨102, by decide, h202⟩
  rcases i with _ | i
  · exact ⟨89, by decide, h203⟩
  rcases i with _ | i
  · exact ⟨44, by decide, h204⟩
  rcases i with _ | i
  · exact ⟨136, by decide, h205⟩
  rcases i with _ | i
  · exact ⟨4, by decide, h206⟩
  rcases i with _ | i
  · exact ⟨9, by decide, h207⟩
  rcases i with _ | i
  · exact ⟨21, by decide, h208⟩
  rcases i with _ | i
  · exact ⟨18, by decide, h209⟩
  rcases i with _ | i
  · exact ⟨29, by decide, h210⟩
  rcases i with _ | i
  · exact ⟨211, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨16, by decide, h212⟩
  rcases i with _ | i
  · exact ⟨52, by decide, h213⟩
  rcases i with _ | i
  · exact ⟨214, by decide, rfl⟩
  rcases i with _ | i
  · exact ⟨29, by decide, h215⟩
  rcases i with _ | i
  · exact ⟨3, by decide, h216⟩
  rcases i with _ | i
  · exact ⟨10, by decide, h217⟩
  rcases i with _ | i
  · exact ⟨2, by decide, h218⟩
  omega
end PEqualNP.Outside.L_lib_25906_aux


namespace PEqualNP.Outside.L_lib_25906_aux

theorem forcedPair {V : Type} [DecidableEq V]
    (source : V → Nat) (copy : Nat → V) (var : Nat → Nat)
    (compatible : ∀ i, source (copy i) = var i)
    (p q : Nat) (same : var p = var q) (base : Nat → Bool)
    (negative : Nat → Bool) (count : Nat)
    (allowed : Nat → Prop)
    (safe : ∀ i, allowed i → i = p ∨ i = q ∨ var i ≠ var p)
    (test : Nat → Bool)
    (expected : ∀ i, test i =
      ((if i = p then false else if i = q then true else base (var i)) != negative i))
    (certificate : ∀ c < count, ∃ i j : Nat,
      i / 3 = c ∧ j / 3 = c ∧ allowed i ∧ allowed j ∧ test i ≠ test j)
    (bad : ¬ ∃ A : V → Bool, ∀ c < count, ∃ i j : Nat,
      i / 3 = c ∧ j / 3 = c ∧ (A (copy i) != negative i) ≠ (A (copy j) != negative j)) :
    copy p = copy q := by
  apply Classical.byContradiction
  intro distinct
  apply bad
  let A (v : V) := if v = copy p then false else if v = copy q then true else base (source v)
  refine ⟨A, ?_⟩
  have agrees (i : Nat) (h : allowed i) : (A (copy i) != negative i) = test i := by
    rw [expected]
    rcases safe i h with hp | hq | hd
    · subst i
      simp [A]
    · subst i
      have ne : q ≠ p := fun h => distinct (congrArg copy h.symm)
      simp [A, ne, Ne.symm distinct]
    · have hp : copy i ≠ copy p := fun h => hd ((compatible i).symm.trans ((congrArg source h).trans (compatible p)))
      have hq : copy i ≠ copy q := fun h => hd ((compatible i).symm.trans ((congrArg source h).trans ((compatible q).trans same.symm)))
      have ip : i ≠ p := fun h => hp (congrArg copy h)
      have iq : i ≠ q := fun h => hq (congrArg copy h)
      simp [A, hp, hq, ip, iq, compatible]
  intro c hc
  obtain ⟨i,j,hi,hj,ai,aj,diff⟩ := certificate c hc
  exact ⟨i,j,hi,hj,by rwa [agrees i ai, agrees j aj]⟩

end PEqualNP.Outside.L_lib_25906_aux





namespace PEqualNP.Outside.L_lib_25906_aux
def ok (p q i : Nat) := i == p || i == q || lit i / 2 != lit p / 2

theorem normalizedCover (copy source : Nat → Nat)
    (compatible : ∀ i, source (copy i) = lit i / 2)
    (bad : ¬ ∃ A : Nat → Bool, ∀ c < 73, ∃ i j : Nat,
      i / 3 = c ∧ j / 3 = c ∧
      (A (copy i) != (lit i % 2 == 1)) ≠ (A (copy j) != (lit j % 2 == 1))) :
    ∀ i < 219, ∃ r ∈ representatives, copy i = copy r := by
  apply covered copy
  intro k hk
  have bound : k < witnesses.length := hk
  let e := witnesses[k]
  have hc : checkPair e.1 e.2.1 e.2.2 = true :=
    List.all_eq_true.mp validWitnesses e (List.getElem_mem bound)
  generalize he : e = triple at hc
  obtain ⟨p,q,w⟩ := triple
  change (lit p / 2 == lit q / 2 && _) = true at hc
  obtain ⟨hs, hall⟩ := Bool.and_eq_true_iff.mp hc
  have heq : witnesses[k]! = (p,q,w) := by simpa [e, getElem!_pos, bound] using he
  rw [heq]
  refine PEqualNP.Outside.L_lib_25906_aux.forcedPair source copy (fun i => lit i / 2) compatible p q (beq_iff_eq.mp hs)
    (fun v => w.testBit v) (fun i => lit i % 2 == 1) 73 (fun i => ok p q i = true) ?_ (special w p q) ?_ ?_ bad
  · intro i h
    simpa [ok, Bool.or_eq_true, or_assoc] using h

  · intro i
    unfold special bit; split <;> simp_all; split <;> simp_all


  · intro c hc
    have hh := List.all_eq_true.mp hall c (List.mem_range.mpr hc)
    simp only [Bool.or_eq_true, Bool.and_eq_true, bne_iff_ne] at hh
    rcases hh with ((⟨⟨a,b⟩,h⟩ | ⟨⟨a,b⟩,h⟩) | ⟨⟨a,b⟩,h⟩)
    · exact ⟨3*c,3*c+1,by omega,by omega,by simpa only [ok, Bool.or_eq_true, bne_iff_ne] using a,by simpa only [ok, Bool.or_eq_true, bne_iff_ne] using b,h⟩
    · exact ⟨3*c,3*c+2,by omega,by omega,by simpa only [ok, Bool.or_eq_true, bne_iff_ne] using a,by simpa only [ok, Bool.or_eq_true, bne_iff_ne] using b,h⟩
    · exact ⟨3*c+1,3*c+2,by omega,by omega,by simpa only [ok, Bool.or_eq_true, bne_iff_ne] using a,by simpa only [ok, Bool.or_eq_true, bne_iff_ne] using b,h⟩

end PEqualNP.Outside.L_lib_25906_aux




namespace PEqualNP.Outside.L_lib_25906_aux
def original := rows.toList.map Array.toList
def val (A : Nat → Bool) (x : Nat) := A (x/2) != (x%2 == 1)
def imageLit (f : Nat → Nat) (x : Nat) := 2*(f (x/2)/2)+(f (x/2)%2+x%2)%2
def flip (f : Nat → Nat) (A : Nat → Bool) (v : Nat) := A v != (f v % 2 == 1)
def good (F : List (List Nat)) (A : Nat → Bool) (c : Nat) :=
  ∃ p, p < (F.getD c []).length ∧ ∃ q, q < (F.getD c []).length ∧
    val A ((F.getD c []).getD p 0) ≠ val A ((F.getD c []).getD q 0)
theorem imgVar (f : Nat → Nat) (x : Nat) : imageLit f x / 2 = f (x/2)/2 := by unfold imageLit; omega
theorem signRule (f : Nat → Nat) (A : Nat → Bool) (x : Nat) :
 val (flip f A) x = (A (x/2) != (imageLit f x % 2 == 1)) := by
 unfold val flip imageLit
 generalize f (x/2) = z
 rcases Nat.mod_two_eq_zero_or_one z with h|h <;> rcases Nat.mod_two_eq_zero_or_one x with k|k <;> cases A (x/2) <;> simp [h,k,Nat.add_mod]

theorem rowShape (c : Fin 73) : (original.getD c []).length = 3 :=
  (by decide : ∀ a : Fin 73, (original.getD a []).length = 3) c
set_option maxRecDepth 100000 in
theorem rowEntry (c : Fin 73) (p : Fin 3) :
 (original.getD c []).getD p 0 = lit (3*c.val+p.val) :=
 (by decide : ∀ (a : Fin 73) (b : Fin 3), (original.getD a []).getD b 0 = lit (3*a.val+b.val)) c p

theorem deletion (d c : Fin 73) (ne : d ≠ c) :
 ∃ p q : Fin 3, bit (deletionModels.getD d 0) (lit (3*c.val+p.val)) ≠
 bit (deletionModels.getD d 0) (lit (3*c.val+q.val)) := by
 have hd := List.all_eq_true.mp validDeletions d.val (List.mem_range.mpr d.isLt)
 have hc := List.all_eq_true.mp hd c.val (List.mem_range.mpr c.isLt)
 have hn : d.val ≠ c.val := fun h => ne (Fin.ext h)
 simp [diverse, hn] at hc
 rcases hc with h|h
 · exact ⟨0,1,by simpa using h⟩
 · exact ⟨1,2,by simpa using h⟩

theorem impossible (F : List (List Nat)) (f : Nat → Nat)
 (used : ∀ v < F.length, ∃ c, c < F.length ∧ ∃ p, p < (F.getD c []).length ∧ ((F.getD c []).getD p 0)/2=v)
 (small : ∀ c < F.length, ∀ p < (F.getD c []).length, ((F.getD c []).getD p 0)/2<F.length)
 (bad : ¬ ∃ A, ∀ c < F.length, good F A c)
 (maps : ∀ c < F.length, ∃ d, d < original.length ∧ (F.getD c []).map (imageLit f) = original.getD d [])
 (size : F.length ≤ 73) : False := by
 classical
 have mapped (c : Fin F.length) : ∃ d : Fin 73, (F.getD c []).map (imageLit f) = original.getD d [] := by
   obtain ⟨d,h,e⟩ := maps c c.isLt
   exact ⟨⟨d,h⟩,e⟩
 choose order ho using mapped
 have len (c : Fin F.length) : (F.getD c []).length = 3 := by
   simpa using (congrArg List.length (ho c)).trans (rowShape (order c))
 let atom (c : Fin F.length) (p : Nat) := (F.getD c []).getD p 0
 have entry (c : Fin F.length) (p : Fin 3) :
     imageLit f (atom c p) = lit (3*(order c).val+p.val) := by
   rw [← rowEntry]
   have hp : p.val < (F.getD c []).length := (len c).symm ▸ p.isLt
   have e := congrArg (fun l : List Nat => l.getD p.val 0) (ho c)
   change imageLit f ((F.getD c []).getD p.val 0) = _
   rw [← e]
   have hm : p.val < ((F.getD c []).map (imageLit f)).length := by simpa using hp
   simp only [List.getD_eq_getElem _ _ hp, List.getD_eq_getElem _ _ hm, List.getElem_map]
 have sur : Function.Surjective order := by
   intro d
   by_contra absent
   apply bad
   let w := deletionModels.getD d 0
   refine ⟨flip f (fun v => w.testBit (f v / 2)), ?_⟩
   intro c hc
   let a : Fin F.length := ⟨c,hc⟩
   obtain ⟨p,q,diff⟩ := deletion d (order a) (fun h => absent ⟨a,h.symm⟩)
   refine ⟨p, (len a).symm ▸ p.isLt, q, (len a).symm ▸ q.isLt, ?_⟩
   change val _ (atom a p) ≠ val _ (atom a q)
   rw [signRule,signRule, ← imgVar f (atom a p), ← imgVar f (atom a q),entry,entry]
   exact diff
 have ct : F.length = 73 := by
   have := Fintype.card_le_of_surjective order sur
   simp at this
   omega
 let perm := Equiv.ofBijective order ((Fintype.bijective_iff_surjective_and_card _).2 ⟨sur,by simpa using ct⟩)
 let atPos (i : Nat) := atom (perm.symm ⟨i/3%73, Nat.mod_lt _ (by decide)⟩) (i%3)
 let copy (i : Nat) := if i < 219 then atPos i / 2 else 73 + lit i / 2
 let source (v : Nat) := if v < 73 then f v / 2 else v-73
 have aligned (c : Fin F.length) (p : Fin 3) :
     atPos (3*(order c).val+p.val) = atom c p := by
   have hp := p.isLt
   have hc := (order c).isLt
   have h : (3*(order c).val+p.val)/3%73 = (order c).val := by omega
   have h' : (3*(order c).val+p.val)%3 = p.val := by omega
   unfold atPos
   rw [h']
   have eq : (⟨(3*(order c).val+p.val)/3%73,Nat.mod_lt _ (by decide)⟩ : Fin 73) = perm c := Fin.ext h
   rw [eq,perm.symm_apply_apply]
 have alignCopy (c : Fin F.length) (p : Fin 3) :
     copy (3*(order c).val+p.val) = atom c p / 2 := by
   have hc := (order c).isLt
   have hp := p.isLt
   simp [copy,show 3*(order c).val+p.val < 219 by omega,aligned]
 have compatible (i : Nat) : source (copy i) = lit i / 2 := by
   by_cases hi : i < 219
   · let a := perm.symm ⟨i/3,by omega⟩
     let p : Fin 3 := ⟨i%3,by omega⟩
     have ha : (order a).val = i/3 := congrArg Fin.val (perm.apply_symm_apply _)
     have h : 3*(order a).val+p.val=i := by dsimp [p]; omega
     rw [← h,alignCopy]
     have hs := small a a.isLt p ((len a).symm ▸ p.isLt)
     have hs' : atom a p / 2 < 73 := ct ▸ hs
     simp only [source,if_pos hs']
     rw [← imgVar,entry]
   · simp [source,copy,hi]
 have cover := normalizedCover copy source compatible (by
   rintro ⟨A,hA⟩
   apply bad
   refine ⟨flip f A, ?_⟩
   intro c hc
   let a : Fin F.length := ⟨c,hc⟩
   obtain ⟨i,j,hi,hj,diff⟩ := hA (order a) (order a).isLt
   let p : Fin 3 := ⟨i%3,by omega⟩
   let q : Fin 3 := ⟨j%3,by omega⟩
   have ip : i=3*(order a).val+p.val := by dsimp [p]; omega
   have jq : j=3*(order a).val+q.val := by dsimp [q]; omega
   rw [ip,jq,alignCopy,alignCopy] at diff
   refine ⟨p,(len a).symm ▸ p.isLt,q,(len a).symm ▸ q.isLt,?_⟩
   change val _ (atom a p) ≠ val _ (atom a q)
   rw [signRule,signRule,entry,entry]
   exact diff)
 have allVars : Finset.range 73 ⊆ (representatives.map copy).toFinset := by
   intro v hv
   have hv' : v < F.length := ct ▸ Finset.mem_range.mp hv
   obtain ⟨c,hc,p,hp,hv⟩ := used v hv'
   let a : Fin F.length := ⟨c,hc⟩
   let b : Fin 3 := ⟨p,(len a) ▸ hp⟩
   have hh := (order a).isLt
   obtain ⟨r,hr,er⟩ := cover (3*(order a).val+b.val) (by have := b.isLt; omega)
   rw [alignCopy] at er
   exact List.mem_toFinset.mpr (List.mem_map.mpr ⟨r,hr,er.symm.trans hv⟩)
 have lower := Finset.card_le_card allVars
 have upper := List.toFinset_card_le (representatives.map copy)
 simp [representativesCount] at lower upper
 omega

end PEqualNP.Outside.L_lib_25906_aux


theorem PEqualNP.Outside.L_lib_25906 : ¬ (
  ∀ (Cl : List (List ℕ)),
    Cl = [[0, 3, 5], [7, 9, 11], [13, 14, 0], [16, 18, 20], [22, 24, 27], [28, 30, 32], [0, 35, 10], [37, 38, 1], [27, 40, 38], [43, 45, 46], [29, 41, 18], [48, 18, 50], [44, 52, 15], [52, 31, 18], [53, 55, 57], [59, 6, 40], [47, 55, 60], [63, 65, 35], [61, 50, 67], [68, 70, 73], [33, 37, 72], [74, 16, 18], [57, 28, 53], [77, 42, 73], [77, 50, 78], [63, 13, 19], [56, 21, 34], [53, 70, 30], [11, 75, 79], [40, 53, 68], [43, 80, 14], [47, 31, 73], [82, 85, 45], [47, 87, 89], [91, 6, 0], [48, 27, 84], [36, 47, 45], [53, 92, 51], [94, 21, 51], [0, 4, 35], [59, 5, 17], [57, 5, 95], [19, 90, 75], [60, 45, 22], [11, 80, 23], [29, 96, 88], [86, 4, 48], [36, 56, 44], [32, 41, 95], [77, 75, 57], [18, 56, 61], [25, 2, 12], [67, 60, 99], [31, 39, 1], [25, 11, 73], [0, 40, 100], [91, 18, 100], [89, 99, 22], [53, 101, 82], [100, 77, 52], [94, 92, 1], [94, 69, 48], [80, 22, 41], [50, 0, 81], [60, 1, 37], [58, 21, 82], [26, 12, 96], [6, 90, 68], [56, 96, 9], [17, 37, 0], [46, 58, 30], [64, 28, 46], [7, 19, 5]] →
    let naeL : List (List ℕ) → (ℕ → Bool) → ℕ → Prop := fun F A c =>
      ∃ p : ℕ, p < (F.getD c []).length ∧ ∃ q : ℕ, q < (F.getD c []).length ∧
        (A ((F.getD c []).getD p 0 / 2) != ((F.getD c []).getD p 0 % 2 == 1)) ≠
        (A ((F.getD c []).getD q 0 / 2) != ((F.getD c []).getD q 0 % 2 == 1))
    let bad : List (List ℕ) → Prop := fun F => ¬ ∃ A : ℕ → Bool, ∀ c : ℕ, c < F.length → naeL F A c
    let minl : List (List ℕ) → Prop := fun F =>
      ∀ c : ℕ, c < F.length → ∃ A : ℕ → Bool, ∀ d : ℕ, d < F.length → d ≠ c → naeL F A d
    let img : (ℕ → ℕ) → ℕ → ℕ := fun f l => 2 * (f (l / 2) / 2) + (f (l / 2) % 2 + l % 2) % 2
    let onto : List (List ℕ) → List (List ℕ) → (ℕ → ℕ) → Prop := fun Cp F f =>
      ∀ c : ℕ, c < Cp.length → ∃ d : ℕ, d < F.length ∧ (Cp.getD c []).map (img f) = F.getD d []
    let sq : List (List ℕ) → Prop := fun F =>
      (∀ c : ℕ, c < F.length → ∀ p : ℕ, p < (F.getD c []).length → (F.getD c []).getD p 0 / 2 < F.length) ∧
      (∀ v : ℕ, v < F.length → ∃ c : ℕ, c < F.length ∧ ∃ p : ℕ, p < (F.getD c []).length ∧ (F.getD c []).getD p 0 / 2 = v)
    let fold : List (List ℕ) → List (List ℕ) → (ℕ → ℕ) → Prop := fun Cp F f => sq Cp ∧ bad Cp ∧ minl Cp ∧ onto Cp F f
    ∃ (Cp : List (List ℕ)) (f : ℕ → ℕ), fold Cp Cl f ∧ Cp.length ≤ 73
  ) := by
  intro h
  obtain ⟨F,f,⟨⟨⟨small,used⟩,bad,_,maps⟩,size⟩⟩ := h PEqualNP.Outside.L_lib_25906_aux.original rfl
  exact PEqualNP.Outside.L_lib_25906_aux.impossible F f used small bad maps size
