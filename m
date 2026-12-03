Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316244;
	b=36o6JM+sclXxZLATzkk6qqZfg7/pxJhhUsVUPafOmPGLIsPVPtfG0eh/1GVtY0liajFq
	 /vdugT6MBj4TwqtNhkkGgp0ZC/kCBg0KLoxpluiWoUeBXL3GVSbVIahmqZxUXdVlGLQf5
	 /KsGmkGCEEB/qcT2J7v/nUSP9N5kalW4BdrEKw5wQi1WAOLG/0E67TBSX7NqywJX11ctk
	 3oG1DqjJMd5Vxbjp3GaDFHAxGhhnrdOY08FyRrDy1JIuxOZSQXE8CkgXEjU1QMMAol6Cu
	 1BM1w3Nlj36NtFtKsM7IwNBbWOdfsGh8QeOz0sV9DLR9j+ZZZBoXQVRifx9naXwchXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316244;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LLY8XVcZy8Yv2VurKIl5CzI/9GtgomlAlRGTrx5I4O8=;
	b=F5rifhm+E+jPzJ22/KwrlzQXIFy+Z1JYNLg2+ibTas91liAKo9jgSHAGDfmClZKuQo++
	 exT4P8Ha9RyVr/c+ImOgkzkTzeaTMiWRBfULSs0tJ6taiEvv2c1dnUotnjgtI/2bUWt6M
	 1WHpP2cf+ZLHTo5UE7WIQSjXsmdW4ZBk97zpHYEkn4VDdjJ5Z1t1Dk6k3TWiP1Cnj6DmW
	 8lHr+o1BIq9z6hvUH3d3I6ghQbdNqOYBtIYfpwbJn4B+JVuuTlgd1Umx3zohCzca9RwXC
	 2QDcR73ynV3QSGuQzutXotiEowg57aNVa5+ZcjGO5m/RMqwUE1lSJpjQB92KsCI/QDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b="RR/894ZJ";
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b="Hqs/Uyep";
	arc=none smtp.remote-ip=125.209.209.19
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53293606A32F
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 16:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53293606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=RR/894ZJ;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=Hqs/Uyep
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796316235;
	bh=LmrlQPEpcqvCeR2nGIOTZ3OnfnvJmASSlgnwPvb+xl8=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=RR/894ZJtoLnCzaCTn/N/BWRR0qkM8veHh6lJDH8+lT7cr1zKiQBfp4ndVMoEmJnp
	 fEeWh74AiOTNgcfwSVoSGxoLPUUI94L3lMHBVt4OzYjHpAhsIKj4HIpIo8x2N2liX3
	 Y6dskzZuhUXUZArR8BsX7QnJYWrSTHm8+cyrTrwd66W9vD3CWC45n6ZXEKB+GpB0pK
	 91OjLhusgr4gFa8sZcRxdIbbwMl0anvMdAXpbXmmZAqKULR5M3K96yK2CHax8y2Uw6
	 rYiNBULUXm1Pi03zAvkw4iKo/7jN9Rs+6kacaJZZ0LYJ4dE4NxS1znU9c5KNHEtpBl
	 sx/fW84xJEvKw==
Received: from kr1-hmac-real-5 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id q5MJApROSuqRcEPtS0uLQQ
  for <damon@lists.linux.dev>;
  Thu, 03 Dec 2026 16:43:55 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796316235; bh=LmrlQPEpcqvCeR2nGIOTZ3OnfnvJmASSlgnwPvb+xl8=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=Hqs/Uyep3OoA4JgLD2iUc13KQgwVe2OpJBtAQ7ECVolS+jUtzbARimUojtBYYAl3L
	 Wg6oGexTwOPMUeKMEy4Ir4XQI8d9YU7hVyOZPvBhVCfaWXj1NepJmj71te8xNl9Vk4
	 ZQiS4Oevd6Hrq6z0siDJrOgL+ERYe4JZLtXutDPi25HFfaZHvmpViK0Dwosh1aUqdh
	 6YTMmfAMXQO/+rc2RaN+LxDaN2X7SjTK5jzJogrFOfqZ2/y/eIkaYMHr+/I5uUtfNJ
	 Qd94OyYRmSUd7Zl4Dh/WJNMr6MrkKtT98179TeH2qI+H6858ONxb3S0Mc6oCs3B7S5
	 LbCmjZK3zWkQw==
X-Session-ID: 5FMEm4RoRs6CyJnukP+1sg
X-Works-Send-Opt: w/nXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAkYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: IqY/KoMlFqJZ+Hm9Kq2q+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id 5FMEm4RoRs6CyJnukP+1sg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:43:55 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Quanmin Yan <yanquanmin1@huawei.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH] mm/damon/paddr: prevent address wrap in action walks
Date: Fri,  4 Dec 2026 01:43:55 +0900
Message-ID: <179614474316.1073623.13833808548597202010@skku.edu>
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

The physical-address DAMOS action loops advance their cursor by PAGE_SIZE
or folio_size().  A region whose converted end is near the maximum
physical address can make that addition wrap to zero.  The loop condition
remains true and the DAMON worker scans almost the entire physical address
domain.  Control operations such as damon_stop() then cannot complete:

  INFO: task test:117 blocked for more than 10 seconds.
  Call Trace:
   __schedule (kernel/sched/core.c:7437)
   schedule (kernel/sched/core.c:7529)
   schedule_timeout (kernel/time/sleep_timeout.c:75)
   wait_for_completion (kernel/sched/completion.c:153)
   kthread_stop (kernel/kthread.c:760)
   kthread_stop_put (kernel/kthread.c:781)
   damon_stop (mm/damon/core.c:2207)
   kernfs_fop_write_iter (fs/kernfs/file.c:345)

Calculate each converted end once and saturate every page or folio advance
at that end.  Apply the same cursor handling to pageout, LRU deactivation,
migration, and stat actions because all four use the same open-ended
addition.

Fixes: 85246435b249 ("mm/damon/paddr: support addr_unit for DAMOS_PAGEOUT")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.  The reproducer configures one paddr
region whose addr_unit conversion ends at PHYS_ADDR_MAX, starts a DAMOS
action, and requests that DAMON stop.  With the patch the cursor reaches
the region end without wrapping and the stop request returns.

Found and tested on mainline fe6ff8d5d675 (v7.4-rc5); the patch is
against the DAMON next tree at 88b4c437ff4c.

 mm/damon/paddr.c | 46 ++++++++++++++++++++++++++++++----------------
 1 file changed, 30 insertions(+), 16 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index 2292f0d1aca9..cb67e0cd657d 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -36,6 +36,12 @@ static unsigned long damon_pa_core_addr(
 	return pa / addr_unit;
 }
 
+static phys_addr_t damon_pa_next_addr(phys_addr_t addr, phys_addr_t end,
+				      unsigned long size)
+{
+	return end - addr <= size ? end : addr + size;
+}
+
 static void damon_pa_mkold(phys_addr_t paddr)
 {
 	struct folio *folio = damon_get_monitor_folio(PHYS_PFN(paddr));
@@ -319,7 +325,7 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 		unsigned long addr_unit, struct damos *s,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr, applied;
+	phys_addr_t addr, end, applied;
 	LIST_HEAD(folio_list);
 	bool install_young_filter = true;
 	struct damos_filter *filter;
@@ -341,12 +347,13 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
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
+			addr = damon_pa_next_addr(addr, end, PAGE_SIZE);
 			continue;
 		}
 
@@ -364,7 +371,8 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 		else
 			list_add(&folio->lru, &folio_list);
 put_folio:
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = damon_pa_next_addr(PFN_PHYS(folio_pfn(folio)), end,
+					  folio_size(folio));
 		folio_put(folio);
 	}
 	if (install_young_filter)
@@ -380,14 +388,15 @@ static inline unsigned long damon_pa_de_activate(
 		struct damos *s, bool activate,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr, applied = 0;
+	phys_addr_t addr, end, applied = 0;
 	struct folio *folio = NULL;
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_folio(PHYS_PFN(addr));
 		if (damon_pa_invalid_damos_folio(folio, s)) {
-			addr += PAGE_SIZE;
+			addr = damon_pa_next_addr(addr, end, PAGE_SIZE);
 			continue;
 		}
 
@@ -402,7 +411,8 @@ static inline unsigned long damon_pa_de_activate(
 			folio_deactivate(folio);
 		applied += folio_nr_pages(folio);
 put_folio:
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = damon_pa_next_addr(PFN_PHYS(folio_pfn(folio)), end,
+					  folio_size(folio));
 		folio_put(folio);
 	}
 	s->last_applied = folio;
@@ -427,15 +437,16 @@ static unsigned long damon_pa_migrate(struct damon_region *r,
 		unsigned long addr_unit, struct damos *s,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr, applied;
+	phys_addr_t addr, end, applied;
 	LIST_HEAD(folio_list);
 	struct folio *folio = NULL;
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_folio(PHYS_PFN(addr));
 		if (damon_pa_invalid_damos_folio(folio, s)) {
-			addr += PAGE_SIZE;
+			addr = damon_pa_next_addr(addr, end, PAGE_SIZE);
 			continue;
 		}
 
@@ -452,7 +463,8 @@ static unsigned long damon_pa_migrate(struct damon_region *r,
 				folio_is_file_lru(folio));
 		list_add(&folio->lru, &folio_list);
 put_folio:
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = damon_pa_next_addr(PFN_PHYS(folio_pfn(folio)), end,
+					  folio_size(folio));
 		folio_put(folio);
 	}
 	applied = damon_migrate_pages(&folio_list, s->target_nid);
@@ -465,23 +477,25 @@ static unsigned long damon_pa_stat(struct damon_region *r,
 		unsigned long addr_unit, struct damos *s,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr;
+	phys_addr_t addr, end;
 	struct folio *folio = NULL;
 
 	if (!damos_ops_has_filter(s))
 		return 0;
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_folio(PHYS_PFN(addr));
 		if (damon_pa_invalid_damos_folio(folio, s)) {
-			addr += PAGE_SIZE;
+			addr = damon_pa_next_addr(addr, end, PAGE_SIZE);
 			continue;
 		}
 
 		if (!damos_pa_filter_out(s, folio))
 			*sz_filter_passed += folio_size(folio) / addr_unit;
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = damon_pa_next_addr(PFN_PHYS(folio_pfn(folio)), end,
+					  folio_size(folio));
 		folio_put(folio);
 	}
 	s->last_applied = folio;
-- 
2.43.0

