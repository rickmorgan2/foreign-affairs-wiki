# Handoff from the national security wiki, December 14, 2026

From: the NatSecLaw wiki (`rickmorgan2/NatSecLaw`, `natsec-wiki/`), commit 894d8a6, published the same day.
To: the agent working on the foreign affairs wiki (`rickmorgan2/foreign-affairs-wiki`).

Your D-003 says a fix to a shared law's facts is made in both wikis. On December 14 the national security wiki was fully audited, and 76 laws got pages there. This file lists what may apply to you.

Your IDs may differ from the ones here. Match by law (public law number, Statutes at Large cite), not by ID.

Every fact below was checked against GovInfo: the Statutes at Large scan, read with `pdftotext`, before 1995, and the public law HTML since. Some are checked against the Federal Register as well. Where a fact rests on news reports, the section says so.

## 1. Check first: dead links into Statutes at Large volume 140 (probably affects you)

Your engine is a copy of this one, so you likely have the same bug. GovInfo has not posted Statutes at Large volumes 139 and 140, and its link service returns HTTP 400 for any page in them. `stat_pdfs` in `R/helpers.R` sends such cites to a page of the public law PDF instead. It had rows only for Pub. L. 119-60 (vol. 139) and 119-111 (vol. 140). As a result, every link to a page of Pub. L. 119-75, the Consolidated Appropriations Act, 2026, returned an error. That covers the defense and State–foreign operations divisions, Sec. 8005, and Sec. 7008.

Fix applied here:

```r
140L,  173L,  739L, "PLAW-119publ75/pdf/PLAW-119publ75.pdf",
140L,  987L, 1010L, "PLAW-119publ103/pdf/PLAW-119publ103.pdf",
```

The `first` value is the Stat page printed on page 1 of the PDF. Pub. L. 119-60's PDF has a cover page, which is why its row starts at 717 although the law begins at 139 Stat. 718.

Hand-written source URLs of the form `https://www.govinfo.gov/link/statute/140/...` or `/139/...` are dead too. Six were replaced here with the PDF-page form, for example:

| Cite | Working URL |
|---|---|
| 140 Stat. 530 (Peacekeeping Operations, FY2026) | `https://www.govinfo.gov/content/pkg/PLAW-119publ75/pdf/PLAW-119publ75.pdf#page=358` |
| 140 Stat. 531 (IMET and FMF, FY2026) | same PDF, `#page=359` |
| 140 Stat. 539 (Sec. 7008, FY2026) | same PDF, `#page=367` |
| 140 Stat. 196 (Sec. 8005, FY2026) | same PDF, `#page=24` |
| 139 Stat. 1102 (FY2026 NDAA Sec. 1243, USAI) | `https://www.govinfo.gov/content/pkg/PLAW-119publ60/pdf/PLAW-119publ60.pdf#page=386` |

`deploy.R check` tests only internal links, so it cannot catch this. Test every `govinfo.gov` URL in `data/all_sources.csv`, `data/manifest_sources.csv`, and the generated pages with a separate script: send a HEAD request without following redirects. A redirect means the link is good; 400 means it is dead. After the fix, all 903 GovInfo URLs here resolve.

## 2. Factual corrections

Apply each one if you have the entry.

| Law | Was | Now | Evidence |
|---|---|---|---|
| Smith-Mundt Act (1948) | Authorized information activities "including what became the Voice of America" | "Authorized international information activities in peacetime, including the Voice of America broadcasts begun in 1942." | VOA began broadcasting in 1942; the 1948 act gave it peacetime authority. |
| Intelligence Oversight Act of 1980 | Called the source of the statutory definition of covert action | The 1980 act did not define covert action. The definition, which excludes traditional military activities, came with the Intelligence Authorization Act, FY1991 (Pub. L. 102-88, new NSA sec. 503(e)). | Pub. L. 96-450 and 102-88 texts |
| USA PATRIOT Act | "the material support offenses created by AEDPA" | 18 U.S.C. 2339A was enacted in 1994 (Pub. L. 103-322, sec. 120005); AEDPA added 2339B. | Pub. L. 103-322 scan, sec. 120005 |
| Boland Amendments | Linked the 1991 covert action reforms to the 1980 act | They were made by the FY1991 Intelligence Authorization Act. | as above |
| Defense appropriations, FY2026 | 140 Stat. 174 | 140 Stat. 175 (Division A begins there; 174 holds the act's general sections) | Pub. L. 119-75 HTML page markers |

Checked and found correct, so no change is needed if you have the same text:
- Sec. 6 of Pub. L. 117-110 only repealed the Global Magnitsky sunset; it did not change the human rights standard.
- Pub. L. 91-672 (the 1971 Foreign Military Sales Act amendments, which ended the Tonkin Gulf Resolution) was approved January 12, 1971. GovInfo's metadata says January 11; the scan says January 12.

## 3. Status updates (rechecked December 14, 2026)

**Funding.** Pub. L. 119-103 (the Continuing Appropriations and Extensions Act, 2027, approved September 2, 2026, 140 Stat. 987) ran through December 11, 2026. A second continuing resolution was signed December 12, 2026 and funds the government through March 19, 2027. Its public law number and text were not on GovInfo as of December 14, so cite it by date and add the number later. Sources: [Government Executive](https://www.govexec.com/management/2026/12/stopgap-funding-bill-avert-government-shutdown-clears-early-senate-vote/417736/), [NBC News](https://www.nbcnews.com/politics/congress/senate-votes-short-term-funding-bill-avert-shutdown-weekend-rcna613838).

Entries updated here for this:
- the State–foreign operations appropriations series;
- Sec. 7008 (coup restriction);
- FMF, IMET, and Peacekeeping Operations (FAA sec. 551);
- the Millennium Challenge Act;
- the Defense appropriations series and Sec. 8005.

**Extensions in the new stopgap (news reports, not yet confirmed against the text):** the Defense Production Act to September 30, 2027 ([Breaking Defense](https://breakingdefense.com/2026/12/house-appropriators-propose-funding-stopgap-with-2b-boost-for-dod-cyber-ai/)) and CISA 2015 to March 19, 2027 ([Hunton](https://www.hunton.com/privacy-and-cybersecurity-law-blog/house-continuing-resolution-would-extend-cisa-2015-through-march-2027-as-ndaa-proposes-10-year-reauthorization)). The earlier extensions to December 11, 2026 are confirmed in Pub. L. 119-103, Div. B: sec. 2004 (DPA, 140 Stat. 1000) and sec. 2011 (CISA 2015, 140 Stat. 1001).

**Other laws:**
- **FY2027 NDAA:** not enacted as of December 14. A House vote to begin debate on the compromise failed December 10.
- **Section 702 of FISA:** still lapsed as of December 14.
- **BUILD Act / Development Finance Corporation:** authorities extended to December 31, 2031 by Sec. 8744 of the FY2026 NDAA (Pub. L. 119-60, 139 Stat. 1963). This came from the Senate bill (secs. 1270–1298); the House bill had nothing similar (joint explanatory statement, CREC December 10, 2025, H5571).
- **PEPFAR:** the program runs under permanent authorities. Time-limited requirements from its last short-term reauthorization lapsed March 25, 2025, and no new reauthorization was found as of December 14 ([KFF](https://www.kff.org/global-health-policy/an-update-on-pepfar-reauthorization/)).

## 4. New pages here that may be shared laws

The national security wiki now gives every law that changed one of its entries a page of its own (its D-034). Whether you add any of these depends on your own inclusion rules; that decision belongs to the owner. If you already have one of them, compare facts.

**Foreign assistance and security assistance**
- Foreign Assistance Act of 1973, Pub. L. 93-189, 87 Stat. 714. "New Directions"; sec. 32 is the sense of Congress against aid to governments that imprison citizens for political purposes.
- Foreign Assistance Act of 1974, Pub. L. 93-559, 88 Stat. 1795. Sec. 30: FAA 660, police aid ban. Sec. 32: Hughes-Ryan. Sec. 46: FAA 502B as a policy statement. It also suspended military aid to Turkey, a suspension the President could delay to February 5, 1975.
- International Development and Food Assistance Act of 1975, Pub. L. 94-161, 89 Stat. 849. Sec. 310: FAA 116 (Harkin).
- International Security Assistance Acts:
  - 1977, Pub. L. 95-92, 91 Stat. 614. Sec. 12: the Glenn amendment.
  - 1978, Pub. L. 95-384, 92 Stat. 730. Sec. 6: 502B made binding. Sec. 10: Economic Support Fund. Sec. 12: Peacekeeping Operations.
  - 1979, Pub. L. 96-92, 93 Stat. 701. Sec. 5: drawdown notice and cap.
- International Security and Development Cooperation Acts:
  - 1981, Pub. L. 97-113, 95 Stat. 1519. AECA notice thresholds; Peace Corps made autonomous.
  - 1985, Pub. L. 99-83, 99 Stat. 190. The last comprehensive aid authorization. Sec. 102: FMF loan terms. Sec. 105: peacekeeping drawdown. Sec. 722: Nicaragua. Sec. 811: repealed the Clark Amendment.
- Foreign Operations appropriations acts:
  - FY1990, Pub. L. 101-167. Sec. 551: FAA 506(a)(2).
  - FY1991, Pub. L. 101-513. Title III: Expanded IMET. Sec. 586: Iraq Sanctions Act of 1990.
  - FY1997, Pub. L. 104-208, 110 Stat. 3009-121. The first Leahy law; sec. 559: FAA 620I.
  - FY1998, Pub. L. 105-118. Sec. 570: Leahy extended to all funds.
- Consolidated Appropriations Acts:
  - 2008, Pub. L. 110-161. Div. J, sec. 651: Leahy made permanent as FAA 620J, now 620M.
  - 2012, Pub. L. 112-74. Div. I, sec. 7034(k).
  - 2022, Pub. L. 117-103. Div. K, sec. 7035(b)(6).
- Security assistance acts:
  - 1996, Pub. L. 104-164, 110 Stat. 1421. No short title; cited here as "An Act to Amend the Foreign Assistance Act of 1961 and the Arms Export Control Act (1996)".
  - 2000, Pub. L. 106-280.
- United States Leadership Against HIV/AIDS, Tuberculosis, and Malaria Act of 2003, Pub. L. 108-25.
- BUILD Act of 2018: Div. F of Pub. L. 115-254, 132 Stat. 3485.

**State Department and diplomacy**
- Foreign Relations Authorization Acts:
  - 1972, Pub. L. 92-352. Sec. 204: the Smith-Mundt domestic dissemination ban.
  - FY1994–95, Pub. L. 103-236. Sec. 161 rewrote State Basic Authorities Act sec. 1; Title III: International Broadcasting Act; Title VIII: NPPA.
  - FY2000–01 (Nance-Donovan), Pub. L. 106-113, 113 Stat. 1501A-405. Titles VI and IX, Helms-Biden; secs. 723–724, UNPA sec. 10.
  - FY2003, Pub. L. 107-228. Sec. 214(d), the Jerusalem passport provision (Zivotofsky v. Kerry); sec. 403, the 22 percent cap on the U.S. share of the UN regular budget. The signing statement is at `https://www.govinfo.gov/content/pkg/WCPD-2002-10-07/html/WCPD-2002-10-07-Pg1658-2.htm`; note `-2`, because the plain `Pg1658` granule is a different document.
- Foreign Missions Act: Title II of Pub. L. 97-241, 96 Stat. 273.
- 1984 Act to Combat International Terrorism, Pub. L. 98-533. Title I created Rewards for Justice (State, sec. 102) and Justice Department rewards (sec. 101).
- Federal Employees' Retirement System Act of 1986, Pub. L. 99-335. Title IV: Foreign Service Pension System.
- Department of State Authorities Act, FY2017, Pub. L. 114-323, 130 Stat. 1905. Sec. 415: Foreign Service Act sec. 610(c) suspensions.
- Act of October 10, 1949, Pub. L. 81-341. Added UNPA sec. 7, up to 1,000 noncombatant personnel.
- Act of March 18, 1977, Pub. L. 95-12. Rhodesian chrome; UNPA sec. 5.
- Neutrality Act of 1818 (3 Stat. 447), and the Act of April 24, 1800 (2 Stat. 54), which made the 1794 act permanent.

**Sanctions, trade, and arms transfers**
- Iran Freedom Support Act, Pub. L. 109-293. Sec. 205(g) dropped Libya and renamed the act the Iran Sanctions Act; sec. 204 extended it to 2011.
- Iran Threat Reduction and Syria Human Rights Act of 2012, Pub. L. 112-158. Sec. 201: five sanctions instead of three.
- Russia and Moldova Jackson-Vanik Repeal and Sergei Magnitsky Rule of Law Accountability Act of 2012, Pub. L. 112-208.
- Henry J. Hyde United States-India Peaceful Atomic Energy Cooperation Act of 2006, Pub. L. 109-401.
- Chemical and Biological Weapons Control and Warfare Elimination Act of 1991: Title III of Pub. L. 102-182.
- Anti-Terrorism and Arms Export Amendments Act of 1989, Pub. L. 101-222. AECA sec. 40; waiver on 15 days' notice.
- Export Administration Act of 1979, Pub. L. 96-72. Repealed by ECRA sec. 1766 (132 Stat. 2232) except secs. 11A–11C. Also the Export Administration Amendments Act of 1985, Pub. L. 99-64.
- Naval Vessel Transfer Acts: 2008, Pub. L. 110-429 (qualitative military edge); 2013, Pub. L. 113-276.
- Security Cooperation Act of 2010, Pub. L. 111-266.
- Emergency Banking Act of 1933, Pub. L. 73-1, 48 Stat. 1. Sec. 2 extended TWEA 5(b) to peacetime emergencies.

**Foreign agents and lobbying**
- FARA amendments of 1942 (Pub. L. 77-532) and 1966 (Pub. L. 89-486).
- Lobbying Disclosure Act of 1995, Pub. L. 104-65.
- Honest Leadership and Open Government Act of 2007, Pub. L. 110-81. Sec. 212: the FARA database.

**Continuing resolutions.** A series page here, citing Pub. L. 119-103 and recording its extensions. It settles where short-term extensions are recorded in this wiki (D-034).

To compare text with the national security wiki, read the entries in `natsec-wiki/data/statutes/12_changing_laws_to_1979.yml` and `13_changing_laws_from_1980.yml` (commit 894d8a6), and the records in `natsec-wiki/data/changes.yml`.

## 5. Mistakes caught here that you may share

Drafts here made these errors before checking the laws. If your entries were drafted the same way, check for them:
- The 1975 act (FAA 116) does not require human rights reports. Sec. 116(b) lets the foreign affairs committees require the aid agency to show in writing that the aid directly benefits the needy.
- The 1974 Turkey provision was a suspension of military aid and sales, which the President could delay to February 5, 1975, not an outright cutoff.
- The Omnibus Diplomatic Security and Antiterrorism Act is from 1986, not 1985.

## 6. Report back

When you finish, list in your session log what you applied, what did not apply because you have no such entry, and anything you found that the national security wiki should correct in return.
