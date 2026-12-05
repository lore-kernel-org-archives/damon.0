Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435528;
	b=FziPcPfoJ8WW6CGb9EACL/lskqkomprEslVQh9X3i47EwEL92wOzYtRbSLWKZQ5QgJv1
	 OC6JgaaPaPxU2+djvM/koe+l7jEkArplTffdcnmhU+uknlh2vdz6xuNCS9obdZ8F5UhGk
	 aEaYU1XDC5aZ5QwJOHsJThloXqM86axcd0MIypJkzO6x0i5tyPp/cOowprZvDitXbyFuv
	 kKaUJaLGBRN73O+lp5y3uqvJD9bUBPMOUXU4MWMKMs6Wf0h4xm2M34KDGJk2HEH4dQlNd
	 PVPsxaXml1KPyiVPRG/AZvfcApxAHpgOm5acra+rAUSNmS+uZDmXlHiFiousdm3K3xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435528;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bJm8e10Kavl92MNbfV+Re6gRjxOAFqxUvbCPY9hDyQ0=;
	b=v77jNrIiulCzfX3MDHzZ1OL9iyLnB/X0mNZERPXrJEMDZMxsYBmX1nvSzyZpoBkC4ADP
	 XmcThklCGe7x2jpMWWv85GNoL66OMspyw6oLsDV2NPVMimt7CWUQuRcONkKV4SUvOF/sV
	 C+P6J7GOIbBD0T1DAwExruckFKlgMwr76A1NktFjWZ6HsJLGoMG3jDXMEH/3Wfd/tBC93
	 r5Aicw60bqZWiuYsr5mqva43Zfv+ahmdXSj8SWaH29ge0jqIquJXZHs9OKdJ0/KJgB0am
	 G6Zi7kEAbn9e5GjGdNU9B4/rMCCiXo+945VB7mX4kkE83mwDHEN2wz3BV3X9rYSb5jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=oBCotdd7;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=CNWK1KHw;
	arc=none smtp.remote-ip=125.209.209.78
Received: from cvsmtppost105.wmail.worksmobile.com (cvsmtppost105.wmail.worksmobile.com [125.209.209.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E26606A32D
	for <damon@lists.linux.dev>; Sat,  5 Dec 2026 01:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88E26606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=oBCotdd7;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=CNWK1KHw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796435525;
	bh=Hvr/Ys4JpZMsL+OoFIHKjcG1kkmdrWVREkujTInAhBA=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=oBCotdd7K3wRyQsBD9cpfQ3HoWK+xj4oJZsfGaIRUKljMLtYBoF4Z40VIZ0FFKmYH
	 pP6cDoFdOEk6Uk8sa8yEcOIVyVPf4L5+1baXOtGM6SoxG2ttbavWSm3OjKYD/z+Osl
	 E/amjB1eifymqUQeRyqG/wQyuJLJjYdLWgFD9VEy4h/A2eyyZwe1yeicER8DyBYipA
	 ot2mWvOXglpydauImGymI0k5QS5vTvBxN+3ommC4EvngGzTgOAilGi5rHUnNQlbKfn
	 u2sz7Vnic+rK8gBdsdmVsa5/WtMJbT059LX73tHDN2qO6JrZhbhlns0A+xbWmE+jzZ
	 hwBL8dvEcD4/A==
Received: from kr1-hmac-real-0 ([10.174.201.129])
  by cvsmtppost105.wmail.worksmobile.com with ESMTP id obFmFRmOS5OBlOqKkYRCKA
  for <damon@lists.linux.dev>;
  Sat, 05 Dec 2026 01:52:05 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796435525; bh=Hvr/Ys4JpZMsL+OoFIHKjcG1kkmdrWVREkujTInAhBA=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=CNWK1KHwaeLrU0EgFwwTmqhNI6IJjhUhzWzO3+mSVarLTl2KchICjrP6u4YafRkVS
	 pun0RwkJX6cCTARLJ5/J17KExKTZMnOv+FebrR3PpbIKS+bT7miwzmDTs/Tvqwtkkw
	 3xH/OGof77oTvO5T/5kLuvZFrN94ilehh4hUdX3nf4Z8qXx2O42SF+erQMbsDDyjO1
	 L4RhE5+vN6i50KrtV8EILXk+6hGGaNdWD9CjafXHDCHTUkvoJbUrlH5bPluqUIXaZR
	 nLIG/zC3d7Q+9Ffx8BQ6LYqWrIznTH7+1gqUJhgGv5blHAop9m8sb4hywQswO230VO
	 OeOEoycmRDeAg==
X-Session-ID: zGdNxCvYSHOdIaVYDjOlJg
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: swYmFAMlFqJZ+Hm9Kouq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id zGdNxCvYSHOdIaVYDjOlJg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 05 Dec 2026 01:52:05 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH v3 1/4] mm/damon/paddr: prevent address wrap in pageout walks
Date: Sat,  5 Dec 2026 10:52:01 +0900
Message-ID: <275875576e71303210471a0eeb945e9bc0b8e5f5.1796405525.git.kyuwon.cho@skku.edu>
In-Reply-To: <cover.1796405525.git.kyuwon.cho@skku.edu>
References: <cover.1796405525.git.kyuwon.cho@skku.edu>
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
size.  If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero.

Depending on where the wrap makes the loop restart, and on the folio
states and sizes in the address range, the walk can repeat multiple times.
In the worst case, it can be infinite.

As a result, kdamond can page out unexpectedly much memory and consume
system resources.  Users cannot stop it because the busy kdamond does not
respond to DAMON sysfs input.  Regions ending near PHYS_ADDR_MAX are rare
in practice, but the consequence is severe.

Calculate the converted end once before the loop and saturate each advance
at that end.

Fixes: 57223ac29584 ("mm/damon/paddr: support the pageout scheme")
Cc: stable@vger.kernel.org
Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 mm/damon/paddr.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index d7e01f3fdcdb..dc7618faec43 100644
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
@@ -341,12 +342,14 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 	}
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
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

