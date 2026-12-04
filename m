Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366829;
	b=K+vuGv7ZLiF06vOKOwQrQXUZi6Xlw/1nR/a+Pqb1zdxRXyg+LALG/P0mPYPo5lqGPSHU
	 BEQYe6d5E8Pc9qoq5TWusjblNIQmxwURUZDJdRjO1zkFC1CqgThMqa5OCtShwgW3+fMBk
	 PS++6Ou3o9w3NVy8fYYGofe0CmCd5KSLgHGIsKCfD/Ug26SEfeBBKNIKTJPdZPJM23Vir
	 nJ8lxXgTy0Iq0+VxqD93lPyG+dX2uwNF7zKQ6Ver9w2yTyhYKeulODflWqOGkOggMXCPK
	 kBzJWSb2rOs+/OvYoiT59rp/rK+Etw76L2sjsDEJkiAhMgnrZ7RjvuJj/Fegd6mGt7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366829;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pHvmF+f/YVlbvyQ/sES9NHEJwRgk07HeML5YZpRH9TE=;
	b=4rtfp+uzLv01DOz5pLftbVeRkoWtg+hmI6ZwCnBRsPn2jkPtHvol5m53/XNMoSrK95P5
	 q+6fjk7fsI3Yq4/dPqOXXFhXkQjicCj1LcEXmdQhASv5Eq6b8/HVZbx47hBa7HpBa07cS
	 0ULtsxdgYfBpBCKbWPOsSuXAGBK4kpwODkwgAHICAl0udbjTDw+sAig3Cgho47hfM0IYB
	 HBrT+Y+WyJn5EaMot87nNBz8llJDdrG2BQrMXyR6/Bt7EoGsVBGkdfliE5alsfOgCVTCO
	 soEl4TvB5D6Ye4d/+PgTOchf4DS3jx5ewFARgaUWfeISkDRe+be+NkQ7M84Fx8cTBZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=k4Oup0kx;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=tYVyZHSi;
	arc=none smtp.remote-ip=125.209.209.19
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D152A606A32C
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 06:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D152A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=k4Oup0kx;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=tYVyZHSi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796366826;
	bh=Sf7NfO/jpC7izXjp6hdPrJCEiCszP77C3EEW5P5H9QU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=k4Oup0kxIjme5zG8GAB6vpax7j/2+sA0Q5Eu65xz2rIVWLX5eRCMiJw98r2yGod2U
	 5HzFZV1egejEZmh+RwLv9b6s9aL+zdBa4YdUpVVcLe5t9gutOoeU6jMho6Uk0ZzIAJ
	 6bKvMyooXfjID6O5Iuunh/tJwEY6Atuzp+kgiyWMVZaVTkqqJD400xqrzU2LW01mhD
	 tVY9fheoDkuiIfidhL9f+ikGTTdC6QzJlUxXGU9EFquqpq2rf3j/dPfm/J9yOIKUg0
	 vEblnGMlhO90NPCkCQm/IfNaz/hurmu+z9h8MDzpX1nlUtOFA758SefvEmmpABRb+l
	 fLaXNWJ5w+pkA==
Received: from kr1-hmac-real-7 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id qLtQOB91TVK1aq0Z3zxmkQ
  for <damon@lists.linux.dev>;
  Fri, 04 Dec 2026 06:47:06 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796366826; bh=Sf7NfO/jpC7izXjp6hdPrJCEiCszP77C3EEW5P5H9QU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=tYVyZHSi1Nh3gOsifnmkn7p8uyTCP1petds8KXOaNK0czGbF/6Kt0UU6FSdIDwZE/
	 O9gPOj2SHwIHbcIUAwsLJep0sYnv/10wa1KXEA3UqALQcPpf021+U46K8W4MREcQpI
	 ycRZ7E1Euk+WBue2p3ZRkiQ5vT0r2ucltiIv6hl1XsLDVc9rnjYJtrE+emM5HaZXbn
	 TxEFLoBTMNVTMq7pimhHX+vOIkesyW0OCVMe6pYbvjApZwQxiSjO+250Q6gHTMm97a
	 qZPTfKTh4HdLpTeNGRI/0SMDXnRadoZvHo/cW2SxpheXSdbhKJm93VyWOBSNaNoND7
	 BX3+EUTYKPTAg==
X-Session-ID: gmDGjhG3TMOjqZn7pTsoZQ
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: eqKqKqMlFqJZ+HmrKotd+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id gmDGjhG3TMOjqZn7pTsoZQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 06:47:06 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH] mm/damon/paddr: calculate action walk endpoints once
Date: Fri,  4 Dec 2026 15:47:05 +0900
Message-ID: <179636379461.1106205.7227742056101745798@skku.edu>
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The physical-address DAMOS action loops convert the same region end on
every iteration. The value cannot change during an action walk.

Move each conversion before its loop and reuse the result for the loop
condition and cursor saturation.

Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
This optimization was split from v1 as requested by SJ Park. It applies
on top of the four fixes in the v2 series:
https://lore.kernel.org/all/179636379461.1106205.17118044826561378975@skku.edu/

v1: https://lore.kernel.org/all/179614474316.1073623.13833808548597202010@skku.edu/

 mm/damon/paddr.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index 23a8315532b7..f18bbb808f3c 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -342,8 +342,8 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 	}
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
-		end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_monitor_folio(PHYS_PFN(addr));
 		if (folio && !folio_test_lru(folio))
 			goto put_folio;
@@ -390,8 +390,8 @@ static inline unsigned long damon_pa_de_activate(
 	struct folio *folio = NULL;
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
-		end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_folio(PHYS_PFN(addr));
 		if (damon_pa_invalid_damos_folio(folio, s)) {
 			size = PAGE_SIZE;
@@ -443,8 +443,8 @@ static unsigned long damon_pa_migrate(struct damon_region *r,
 	struct folio *folio = NULL;
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
-		end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_folio(PHYS_PFN(addr));
 		if (damon_pa_invalid_damos_folio(folio, s)) {
 			size = PAGE_SIZE;
@@ -488,8 +488,8 @@ static unsigned long damon_pa_stat(struct damon_region *r,
 		return 0;
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
-		end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_folio(PHYS_PFN(addr));
 		if (damon_pa_invalid_damos_folio(folio, s)) {
 			size = PAGE_SIZE;
-- 
2.43.0

