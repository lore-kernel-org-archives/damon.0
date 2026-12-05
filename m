Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435528;
	b=VMn5/Tlr56TjyRdnsMAVC3yIka9xSLpvfwFPT9plQ8SETjvGi0yhO2PjYqqS+CUyzSAU
	 L0vAieqHJssJIPs2eGmlrrWH9NipCJgyAzOX0exW05A4x83aU8OVrtg4qi72WxAddURLb
	 oPIbTUL6MVDZFC9lG4+zKeiP2YpxiHYqdz8Hk/VQbZoMDsJWKETSxW1UFg1kIzjuuL2rh
	 K52idjqSJ8J2HJ7VqqUnTraigrBaJE8IhwM+i6gQ2o+GmKx+raLyCVCGG6duk6h90uPYU
	 Jzy0IgFLJcfGWsgLHLV3943+eOh0moln/APFLsnjBaQSkkq3NTYj3KGvv13179/xOCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435528;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C7lEixnazriH8mU4s/4bQagJnfTGihmHoXhvNJJyOio=;
	b=Hvc1pEZ1iIkSgcUoEvl7XcL4bSZiqUei9ZciY6XAoxckgQDlFwyGz6L+6u5TP327cImu
	 +B9aIASBGUkUJPXVx735ZKDOTpn3xDp6o5dLz+jtPP8l9wAvxB6TwThEYXsRmsnnE/4bh
	 pqnW02GvW63/Zu0M960uwGVpRMeQuGv4xhinVPYJCJfAT7LPuCmFMPS4At1YrflrVcV/g
	 swNo/iPOT7xT1h+fH9DkWpN76QHtynLCKkFHHpy3WnAGLA835BXXAlO/QZFcE4Rglw32G
	 +4YPpa37mI+qr8KDjbnQgbbmwa6mUbzDV7r7tOLCtmj8PxPnqLQK/WcIb8WDO9k/tIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=SDKdjnIj;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=QlizgycZ;
	arc=none smtp.remote-ip=125.209.209.78
Received: from cvsmtppost105.wmail.worksmobile.com (cvsmtppost105.wmail.worksmobile.com [125.209.209.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2EE7606A330
	for <damon@lists.linux.dev>; Sat,  5 Dec 2026 01:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2EE7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=SDKdjnIj;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=QlizgycZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796435526;
	bh=N6p//4tJbsayUcWf4A8UDQCA8h04UOPAW2GfvsgsCqQ=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=SDKdjnIjjtE2r0jbrGlDVpqXzlRcKj2AqNc2jS1NTlNgSPirw5pdQpIgpBXe/leA0
	 ujIe0rHYSJTBbvaUZk5bg+HsViaIwKx2ZiJrY6bFJBP6nXWlpqf2DwweUE75EUXa83
	 /zO7lPO7HEgwN2vUpqWGEdhCGMWA1uO6VDxocYJH4RtViKVNv3CJ/D0CdgyfDLrHF1
	 Pov4u89WP1ktBLmVxIQds+68z9yr2V8uRT8ks9bOUcjCmra2raWNDph8mFodIHhJkP
	 XYC2R5CwFTzoYlVSQYvvHhCer7xpzvg0ZJw+WHJH2KSRqf6PCrKYHt1W3m8W5yzsU7
	 UJw9l7eKz2Rwg==
Received: from kr1-hmac-real-3 ([10.174.201.129])
  by cvsmtppost105.wmail.worksmobile.com with ESMTP id 3ckr2dNoQb6woTQ7oT1tqQ
  for <damon@lists.linux.dev>;
  Sat, 05 Dec 2026 01:52:06 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796435526; bh=N6p//4tJbsayUcWf4A8UDQCA8h04UOPAW2GfvsgsCqQ=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=QlizgycZ7w/yIw8THMvNFByYIMHu8hp/XiIEPUA0y22EodsKZNguowGLQqDQE9I6N
	 8Qd6fkdGbzntF1aLTSDshPb+WajwRJFLEbg/URHlnZK4ut0WwfmKr8i0EMe0O0ojq5
	 8QpiUkFtHJDLBK6/q6qJxQAA346ao7Ld3FJ0O4odKgipE9RlK1yaK7zK4UoSmKlzVb
	 4s1W5afAYZg8EaTjHdeu/tkIBNr0mm5XkQ8+4YWVZUJHgzxbzzQFenNoEjXWy3Nbr1
	 LvCdQAUDw8uhX9DM3AJv/+hF3MduxOxzfwxPq/LkSrI51V0KYfleUInOfkGu0JZSA0
	 qvHXHqJcwI/zQ==
X-Session-ID: AeLbBq8OQi+UqbtF-ZN6SQ
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: swYmFAMlFqJZ+Hm9Kouq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id AeLbBq8OQi+UqbtF-ZN6SQ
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
Subject: [PATCH v3 2/4] mm/damon/paddr: prevent address wrap in LRU action walks
Date: Sat,  5 Dec 2026 10:52:02 +0900
Message-ID: <e5dc269f05dd1190d519ce7045963dae83438b03.1796405525.git.kyuwon.cho@skku.edu>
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

damon_pa_de_activate() advances its cursor by PAGE_SIZE or the current
folio size.  If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero.

Depending on where the wrap makes the loop restart, and on the folio
states and sizes in the address range, the walk can repeat multiple times.
In the worst case, it can be infinite.

As a result, kdamond can activate or deactivate unexpectedly many folios
and consume system resources.  Users cannot stop it because the busy
kdamond does not respond to DAMON sysfs input.  Regions ending near
PHYS_ADDR_MAX are rare in practice, but the consequence is severe.

Calculate the converted end once before the loop and saturate each advance
at that end.

Fixes: 8cdcc532268d ("mm/damon/schemes: add 'LRU_PRIO' DAMOS action")
Cc: stable@vger.kernel.org
Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 mm/damon/paddr.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index dc7618faec43..a90ac8ad9043 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -385,14 +385,17 @@ static inline unsigned long damon_pa_de_activate(
 		struct damos *s, bool activate,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr, applied = 0;
+	phys_addr_t addr, end, applied = 0;
+	unsigned long size;
 	struct folio *folio = NULL;
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_folio(PHYS_PFN(addr));
 		if (damon_pa_invalid_damos_folio(folio, s)) {
-			addr += PAGE_SIZE;
+			size = PAGE_SIZE;
+			addr = size < end - addr ? addr + size : end;
 			continue;
 		}
 
@@ -407,7 +410,9 @@ static inline unsigned long damon_pa_de_activate(
 			folio_deactivate(folio);
 		applied += folio_nr_pages(folio);
 put_folio:
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = PFN_PHYS(folio_pfn(folio));
+		size = folio_size(folio);
+		addr = size < end - addr ? addr + size : end;
 		folio_put(folio);
 	}
 	s->last_applied = folio;
-- 
2.43.0

