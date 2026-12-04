Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366223;
	b=J1LeP8Dyj1Iw4TtfKY5VgcFFJx7i6/8bakWfHpkx6tAtzxc6DHf2VbolHmjfvaSZj+PZ
	 myFGQjGh/bMD/oXEdpSAiG2MY4jqw+na0aaFbSnJWV+DKloAxn/frTBehmiEvxIJDs10l
	 tP++7B6u7/3bEZyOQ+wli6sOuNxXQHH0y7AMHTdw1ShNzvsAkqEoVUKpRI8SGVob60KZL
	 9uoOoo6eN5I5Nu7LryRV0iqkzdhOd9l+H9jfaP2N742CwpH5iBjEQ9765pxD3EnPqsbFZ
	 4ykg3GbOU+ru2ubFC3J8gboZ0p0bknrf3YDGhsHwOL+cOAAN89/j5nWx87M+FwwNSng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366223;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MSUYmBTM1/MyG9jel6XBz0X/UdOAsxVPsl314O1f1ac=;
	b=NtS+Wj/l8ja/U1w7f7HHI8Qi4ERlGQsamJk26OHvWCiRBpHfnjAdeo1nQW8bfczrAol+
	 fwqzBc+m2uXenTEfofoOw0blpCPGUgk1nqhx9Ik8jQu4Bk+N1O2w+/XZ4zI96Jadvbr1T
	 5Ru5t3nkpU8O3tJmde1nxJzBjDcN5J6zwBwNVZ1mzMepMLSb7jGseHp36m0950N66FbY6
	 sImP/14Szn+HmKSNqYtUkmBpzYp0AeDg2j6pr9ysuM9JzCvRsb7mOh/UUP8HjjDw+zNIK
	 Sl+RT43WQs5b7c6l5QuDpr5l3CRsXZNVKg5ZX4/na09CR6ShSO/ovwo5Qmt0xEus7Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=Vev3yglT;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=xiJUYrYu;
	arc=none smtp.remote-ip=125.209.209.16
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E286606A32D
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 06:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E286606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=Vev3yglT;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=xiJUYrYu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796366220;
	bh=Bda2OCIDNpIzRKMHUOGrVlA8Pb4nb1YKgs6tjYMoKx0=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=Vev3yglTHLuTaN+BW+MDOnTIdqHzi1I6SyPxl8ja6iusvsJIYj042Y8fII6ks/Edn
	 JvizG6WTViwk+tCv6GpPN1I95fjbKfOqRbw5svKkq14G4itJq/AB6SoBJBuFZJ3G7G
	 actCQkESH9C3QfUuETVWGwZLaZsKNojnXhwAZWmX3DXP49WUFadhgSMv9ZXajt7d6M
	 bxUuy6/S/tAZCNp0h2P66Lksz5yP8w1RTP19j+BSiLka26CfT8Xa15R31m9kHiuZO2
	 XYPPXJwBM2+ElfQSaHJ05XVyKog7CSNdffWqSgaENbjKIgZzXS2sQ8ytuWwwueK7du
	 jnk+OgW/AA+og==
Received: from kr1-hmac-real-1 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id 0GooFRHDS0K1BSYOFXxq2w
  for <damon@lists.linux.dev>;
  Fri, 04 Dec 2026 06:37:00 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796366220; bh=Bda2OCIDNpIzRKMHUOGrVlA8Pb4nb1YKgs6tjYMoKx0=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=xiJUYrYurqQQpntTlSgU/nbMbD5ACpslX8X/wUyocE+e32PcntCAQXuscjnI6lwFy
	 T075LH1pAEvkP0MQhnmWgUaohOJyZWU8ZlR0iH1XHPMNNTAyDOXhKDi8uexJcKfY6P
	 fAS6Nan1tAaZqT/TtqwrFIWGjpnCkXgQZMDdBfdmaxLUz1PsGxxu6Wnu/YscoTiluT
	 SudwMQDD8m0tjcd2fHATyyPMwZuXNZddEUolkakax11Scos1zOjYXwnm1CUVPgbG+k
	 ILDlZIPoTjgd2O4Lec6gkg7ZU0Q7+oF4/qi0iKA0VJB5ZrFSDxDv+oBbePMMuo//ZJ
	 5QXz2Tr4QSGSw==
X-Session-ID: AWxq18BuQIKtK+SPe0-L0Q
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: eZbqKqMlFqJZ+HmmKo2q+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id AWxq18BuQIKtK+SPe0-L0Q
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 06:37:00 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH v2 1/4] mm/damon/paddr: prevent address wrap in pageout walks
Date: Fri,  4 Dec 2026 15:36:56 +0900
Message-ID: <179636379461.1106205.2801729183986757789@skku.edu>
In-Reply-To: <179636379461.1106205.17118044826561378975@skku.edu>
References: <179636379461.1106205.17118044826561378975@skku.edu>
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

damon_pa_pageout() advances its cursor by PAGE_SIZE or the current folio
size. If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero and make the action walk almost the
entire physical address space.

Saturate each advance at the converted region end. Calculate the end in
the loop for now so this stable fix does not depend on the separate change
that hoists the conversion out of the loop.

Fixes: 85246435b249 ("mm/damon/paddr: support addr_unit for DAMOS_PAGEOUT")
Cc: stable@vger.kernel.org
Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 mm/damon/paddr.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index d7e01f3fdcdb..a0a310e7bd80 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -319,7 +319,8 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 		unsigned long addr_unit, struct damos *s,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr, applied;
+	phys_addr_t addr, end, applied;
+	unsigned long size;
 	LIST_HEAD(folio_list);
 	bool install_young_filter = true;
 	struct damos_filter *filter;
@@ -342,11 +343,13 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
 	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
+		end = damon_pa_phys_addr(r->ar.end, addr_unit);
 		folio = damon_get_monitor_folio(PHYS_PFN(addr));
 		if (folio && !folio_test_lru(folio))
 			goto put_folio;
 		if (damon_pa_invalid_damos_folio(folio, s)) {
-			addr += PAGE_SIZE;
+			size = PAGE_SIZE;
+			addr = size < end - addr ? addr + size : end;
 			continue;
 		}
 
@@ -364,7 +367,9 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 		else
 			list_add(&folio->lru, &folio_list);
 put_folio:
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = PFN_PHYS(folio_pfn(folio));
+		size = folio_size(folio);
+		addr = size < end - addr ? addr + size : end;
 		folio_put(folio);
 	}
 	if (install_young_filter)
-- 
2.43.0

