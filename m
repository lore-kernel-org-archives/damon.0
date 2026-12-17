Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541116;
	b=1c9I/hw4nkr2iQ7uUNEUj2TC6w1Sri/4wAvaWYGva2bXZhGw/vlOMyIO1Wjw3O+SaH+6
	 pjlH8ZL/bPJenyQAXORb6ZTbYnncgZ8GTLrr1rYN1BFdnbcxXrApmJ8EU2KdTT08Xe3mv
	 NDr0FJ/ODd/ow4z+eAzlyqDw80/wGEGxeruOjQoCFzR84W5N2VwUDSGWY28FZrRpGDmAS
	 ZewIHpqCC071UHUY8jK6QSyRW9vGeWNZRRT/RUjXpPhn7kr4g+UrabNnFGrm9h3H0HG6f
	 bxlWW6172FEcpPqrdr+UZrXIPf6475rhVx+EMwVCUCscG8HjSbfrDj+LFKvVx2ceMGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NmaRsa50THtfKQrCkUJh8LKWO2dD78xYQPVJ9ff/FjI=;
	b=ZkZLPLn9Ngl+B+yIIK966a5OKEa5Z2xBDunL3XV+8HAG6/YjyGfka9rrZ9So5IHsEBIw
	 PiV1GHQ99kVbx+2i6/5NX6wHVlN+Tve+dPnue2MLvt2MuClLtHkkAQ0xB5kBKaUJNpZnN
	 uOT3WtCUpq0f6w+YutcbCSDFvELtsP6xxTL67PcHMILvaCq1u9FPJFbqb6FbTf5N45qhG
	 FYBOIP/Iv56Jkq7skw7Jjj7QZ8SEfXIq5wSv9dl2c+JBlWYTuQM/FT6WMJPtFb6YjZtfO
	 hCK1IbF1vJ95C/L5b7rGbVINIdbb29s+bAeDPoRP8eyoQ/maxt1KeT6NBrwZVvfyDzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dYgau/Xi";
	arc=none smtp.remote-ip=74.125.224.137
Received: from mail-yx2-f9.google.com (mail-yx2-f9.google.com [74.125.224.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA53606A323
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 20:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DA53606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYgau/Xi
Received: by mail-yx2-f9.google.com with SMTP id 956f58d0204a3-680abc71e2aso407224d50.0
        for <damon@lists.linux.dev>; Thu, 17 Dec 2026 12:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541115; x=1798145915; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NmaRsa50THtfKQrCkUJh8LKWO2dD78xYQPVJ9ff/FjI=;
        b=dYgau/XiX8eJUr//RUKgRcwresOzTB3hIxvL7kCC613snLiUVrEUnO57UjPoR7dN2u
         KXYxsS5+wjBDNPz9WmxSvMM69SiBYnIQxfrB8iNgrp1znzHKPSgLO8vxafYA7kGk8AAo
         JPqdGnwW1z1XAAou7GD+5Mn1SMKnaxcJKrVHyMSO6BuGL3NYHhQEh0p5tgZqISZHps+B
         aYlh/ddJXKyTnfs/XwAJrSYQIRLVn0lxbwXHjnztNBu0UaQGW0MOukSSAthkvqYqJe8D
         dKMPg6KU1L6BN617fW3o28gZ6NHCUEV3Do/fOk0aP5/rKNPUZfwYxFR6JEE7T+MWyhn4
         7Mew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541115; x=1798145915;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NmaRsa50THtfKQrCkUJh8LKWO2dD78xYQPVJ9ff/FjI=;
        b=ahk15ybzwhFKq8VvAWBLDXDR0anVO8riuFsEEOAZijOkJdqODEa21KpI2Aad+mWxhQ
         RVXDpB5/gHy9CAhivQUUteVflJnIySohC0uuZit1bADN1OIfF0e+QELOWxfEgepStzn3
         HPGgqW9gtYvYUVQmR2jtGj3ZkRI2JBnJOTCUP22NV1ikE4RAZtAR/94/9MwZqyDS7KN2
         aK3K+txaCxjWy42WTD1AxhvQFJ0auYmxRNZW8DClyM0YBMaX5wSIz1g74WGkxTvUrTXZ
         0dEjXxQwBkv9fJdQ+MdH2eqBwDviX/FwTt95JiaoZ9rkHzORDxLdhWAry675ZS7XNo5/
         VUxA==
X-Gm-Message-State: AB4q+uGCERSCprRcXpAvaO9LW/wmdkQaX7Da07Cn249V/dppojE3kUtp
	GdkJO4TQVQzT7UaVLW4/re49V9HoHb1TzH9UekksvZpXLEC/fV/xczI=
X-Gm-Gg: AZFdTZeTFZRqPUgJoWrxLLNdY7eSsRxShGWgwc/Sef3vHL6X9hXBx050Oo+0bDCe3oP
	vZMoDShL0pvBM9htf8/wl+kw8N7W9w5eVYwtHi1xrGhtiBT2RUaw76/GxhVIh7bpD1RXUp3/qBr
	5BhtlwQ36XhOw7T+egnU8GV+yfouVhucbAw8co9UGudnWXHzyEhPkLiiOfozwmXV9ynAJy3zSwI
	gCSLyw3Q9rynl33zwrdkWSwD1y5TlAfTUAkhbwhP4p7l958s37m28Csar4/6A7YydZm1hJpYeYB
	LBgV6GVCzSPIttUp26C0KXxqyuiTOl9ETGjW6AmrIxe6DfPAHHbEdLlzckOaP5Mmy/vbVyIFt4A
	Pdx4qPGmUBkpJOAacLD1RwfE1+S7S88XeHDZfmswiCi651ls2DZ3VqIp8KoVOq2TzDOxdPePOi2
	x7UT20Hp7rj+hcHMOpF3eMGkvpIP3KmAICBP3h8xIkNmDz6+ULQLxtmQWRX9mtoUNSq+FS6pYlV
	N7tCR6/LcEOV1D131n4l3Cx/fBSo8XkczitBLJ+ULx8uGt21u+TsWqNmj4dO+wuRTxivCLpcR+R
	WcLq7szmzcS07KAv8Dx9IxL4VOjqmdTPBCTuz35cvtIncIzxhpiVQIGA4l7L0VkSZ6iFwwwexIk
	NSS/brf7+9Bl4PgqeTg==
X-Received: by 2002:a53:ac82:0:b0:680:1799:488d with SMTP id 956f58d0204a3-680bd376717mr1383045d50.13.1797541115432;
        Thu, 17 Dec 2026 12:58:35 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680aa884969sm2307097d50.19.2026.12.17.12.58.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:58:34 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH] mm/damon/core: apply probe_hits_wsum filters to node_eligible_mem_bp
Date: Thu, 17 Dec 2026 12:58:33 -0800
Message-ID: <20261217205833.42732-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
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

node_eligible_mem_bp currently tracks a scheme's access-pattern-eligible
memory ratio on a node, excluding core and operations filters.  When
probe weights are enabled, however, nr_accesses is not updated, so the
scheme's access pattern alone cannot distinguish hot regions from cold
ones; its probe_hits_wsum core filters take that role.  Without applying
those filters, node_eligible_mem_bp counts cold regions alongside hot
ones and cannot track hot-memory share per node.

Extend node_eligible_mem_bp to evaluate the scheme's probe_hits_wsum
core filters alongside damos_access_pattern_eligible() in
damos_calc_eligible_bytes().  Unrelated core filters (such as addr and
target) and operations filters remain excluded; when no probe_hits_wsum
filter matches, the result follows the last participating
probe_hits_wsum filter's default (or passes if none are configured).

Update the kernel-doc and design documentation for node_eligible_mem_bp
accordingly, and add a KUnit test covering default pass, ignored addr
and operations filters, and in-range vs. out-of-range probe_hits_wsum
filters.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 Documentation/mm/damon/design.rst |   4 +-
 include/linux/damon.h             |   6 +-
 mm/damon/core.c                   |  31 ++++++++-
 mm/damon/tests/core-kunit.h       | 103 ++++++++++++++++++++++++++++++
 4 files changed, 136 insertions(+), 8 deletions(-)

diff --git a/Documentation/mm/damon/design.rst b/Documentation/mm/damon/design.rst
index 70baeef7ec91..4d6799f57c1f 100644
--- a/Documentation/mm/damon/design.rst
+++ b/Documentation/mm/damon/design.rst
@@ -774,8 +774,8 @@ auto-tuning mechanism tries to make ``current_value`` of ``complement``-ed
   (1/10,000).
 - ``inactive_mem_bp``: Inactive to active + inactive (LRU) memory size ratio in
   bp (1/10,000).
-- ``node_eligible_mem_bp``: Scheme target access pattern-eligible memory ratio
-  of a node in bp (1/10,000).
+- ``node_eligible_mem_bp``: Scheme target access pattern and
+  ``probe_hits_wsum``-eligible memory ratio of a node in bp (1/10,000).
 - ``hugepage_mem_bp``: Total huge page to total used memory ratio in bp
   (1/10,000).
 
diff --git a/include/linux/damon.h b/include/linux/damon.h
index 99ae4a05ee05..9fb2a1f66af4 100644
--- a/include/linux/damon.h
+++ b/include/linux/damon.h
@@ -149,9 +149,9 @@ enum damos_action {
  * @DAMOS_QUOTA_NODE_MEMCG_FREE_BP:	MemFree ratio of a node for a cgroup.
  * @DAMOS_QUOTA_ACTIVE_MEM_BP:		Active to total LRU memory ratio.
  * @DAMOS_QUOTA_INACTIVE_MEM_BP:	Inactive to total LRU memory ratio.
- * @DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP:	Scheme access pattern-eligible memory
- *					ratio of a node in basis points
- *					(0-10000).
+ * @DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP:	Scheme access pattern and
+ *					probe_hits_wsum-eligible memory ratio
+ *					of a node in basis points (0-10000).
  * @DAMOS_QUOTA_HUGEPAGE_MEM_BP:	Huge page to total used memory ratio.
  */
 enum damos_quota_goal_metric {
diff --git a/mm/damon/core.c b/mm/damon/core.c
index 9995df4d9a61..66d55efb3445 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3211,6 +3211,28 @@ static phys_addr_t damon_phys_addr(unsigned long addr, unsigned long addr_unit)
 	return pa;
 }
 
+/* Evaluate only probe_hits_wsum core filters for node_eligible_mem_bp. */
+static bool damos_probe_filters_pass(struct damon_ctx *c,
+				     struct damon_target *t,
+				     struct damon_region *r, struct damos *s)
+{
+	struct damos_filter *filter;
+	bool pass = true;
+
+	damos_for_each_core_filter(filter, s) {
+		int err = 0;
+
+		if (filter->type != DAMOS_FILTER_TYPE_PROBE_HITS_WSUM)
+			continue;
+		if (damos_filter_match(c, t, r, filter, c->min_region_sz, &err))
+			return !err && filter->allow;
+		if (err)
+			return false;
+		pass = !filter->allow;
+	}
+	return pass;
+}
+
 /*
  * damos_calc_eligible_bytes() - Calculate raw eligible bytes per node.
  * @c:		The DAMON context.
@@ -3218,9 +3240,10 @@ static phys_addr_t damon_phys_addr(unsigned long addr, unsigned long addr_unit)
  * @nid:	The target NUMA node id.
  * @total:	Output for total eligible bytes across all nodes.
  *
- * Iterates through each folio in eligible regions to accurately determine
- * which node the memory resides on. Returns eligible bytes on the specified
- * node and sets *total to the sum across all nodes.
+ * A region is eligible if it matches the access pattern of @s and passes its
+ * probe_hits_wsum filters.  Iterates through each folio in eligible regions
+ * to accurately determine which node the memory resides on.  Returns eligible
+ * bytes on the specified node and sets *total to the sum across all nodes.
  *
  * Note: This function requires damon_get_folio() from ops-common.c, which is
  * only available when CONFIG_DAMON_PADDR is enabled. It also requires the
@@ -3240,6 +3263,8 @@ static phys_addr_t damos_calc_eligible_bytes(struct damon_ctx *c,
 
 			if (!damos_access_pattern_eligible(r, s, c))
 				continue;
+			if (!damos_probe_filters_pass(c, t, r, s))
+				continue;
 
 			/* Convert from core address units to physical bytes */
 			addr = damon_phys_addr(r->ar.start, c->addr_unit);
diff --git a/mm/damon/tests/core-kunit.h b/mm/damon/tests/core-kunit.h
index e7cef4792923..777c2b5536e3 100644
--- a/mm/damon/tests/core-kunit.h
+++ b/mm/damon/tests/core-kunit.h
@@ -2000,6 +2000,106 @@ static void damos_test_filter_out(struct kunit *test)
 	damos_free_filter(f);
 }
 
+#if defined(CONFIG_NUMA) && defined(CONFIG_DAMON_PADDR)
+static void damos_test_probe_filters_pass(struct kunit *test)
+{
+	struct damon_ctx *ctx;
+	struct damon_target *t;
+	struct damon_region *r;
+	struct damon_probe *p;
+	struct damos scheme = {};
+	struct damos_filter *addr_filter, *probe_filter, *ops_filter;
+	int err = -1;
+
+	ctx = damon_new_ctx();
+	if (!ctx)
+		kunit_skip(test, "ctx alloc fail");
+	ctx->attrs.sample_interval = 1;
+	ctx->attrs.aggr_interval = 10;
+
+	p = damon_new_probe();
+	if (!p) {
+		damon_destroy_ctx(ctx);
+		kunit_skip(test, "probe alloc fail");
+	}
+	p->weight = 2;
+	damon_add_probe(ctx, p);
+
+	t = damon_new_target();
+	if (!t) {
+		damon_destroy_ctx(ctx);
+		kunit_skip(test, "target alloc fail");
+	}
+	damon_add_target(ctx, t);
+
+	r = damon_new_region(PAGE_SIZE, PAGE_SIZE * 2);
+	if (!r) {
+		damon_destroy_ctx(ctx);
+		kunit_skip(test, "region alloc fail");
+	}
+	r->probe_hits[0] = 1;
+	damon_add_region(r, t);
+
+	INIT_LIST_HEAD(&scheme.core_filters);
+	INIT_LIST_HEAD(&scheme.ops_filters);
+
+	/* No probe filters installed: pass by default. */
+	KUNIT_EXPECT_TRUE(test, damos_probe_filters_pass(ctx, t, r, &scheme));
+
+	/*
+	 * Non-probe core filters (e.g., addr) are ignored even when they match
+	 * and would reject the region.
+	 */
+	addr_filter = damos_new_filter(DAMOS_FILTER_TYPE_ADDR, true, false);
+	if (!addr_filter) {
+		damon_destroy_ctx(ctx);
+		kunit_skip(test, "addr filter alloc fail");
+	}
+	addr_filter->addr_range = (struct damon_addr_range){
+		.start = 0, .end = PAGE_SIZE * 4,
+	};
+	KUNIT_EXPECT_TRUE(test,
+			  damos_filter_match(ctx, t, r, addr_filter,
+					     ctx->min_region_sz, &err));
+	KUNIT_EXPECT_EQ(test, err, 0);
+	damos_add_filter(&scheme, addr_filter);
+	KUNIT_EXPECT_TRUE(test, damos_probe_filters_pass(ctx, t, r, &scheme));
+
+	/* Out-of-range region (wsum=2) fails allow [5, 10] filter. */
+	probe_filter = damos_new_filter(DAMOS_FILTER_TYPE_PROBE_HITS_WSUM,
+					true, true);
+	if (!probe_filter) {
+		damos_destroy_filter(addr_filter);
+		damon_destroy_ctx(ctx);
+		kunit_skip(test, "probe filter alloc fail");
+	}
+	probe_filter->range_min = 5;
+	probe_filter->range_max = 10;
+	damos_add_filter(&scheme, probe_filter);
+	KUNIT_EXPECT_FALSE(test, damos_probe_filters_pass(ctx, t, r, &scheme));
+
+	/* An unrelated ops filter must not admit the out-of-range region. */
+	ops_filter = damos_new_filter(DAMOS_FILTER_TYPE_ANON, true, true);
+	if (!ops_filter) {
+		damos_destroy_filter(probe_filter);
+		damos_destroy_filter(addr_filter);
+		damon_destroy_ctx(ctx);
+		kunit_skip(test, "ops filter alloc fail");
+	}
+	damos_add_filter(&scheme, ops_filter);
+	KUNIT_EXPECT_FALSE(test, damos_probe_filters_pass(ctx, t, r, &scheme));
+
+	/* In-range region (wsum=6) passes allow [5, 10] filter. */
+	r->probe_hits[0] = 3;
+	KUNIT_EXPECT_TRUE(test, damos_probe_filters_pass(ctx, t, r, &scheme));
+
+	damos_destroy_filter(ops_filter);
+	damos_destroy_filter(probe_filter);
+	damos_destroy_filter(addr_filter);
+	damon_destroy_ctx(ctx);
+}
+#endif
+
 static unsigned long damos_test_apply_scheme_stub(struct damon_ctx *c,
 		struct damon_target *t, struct damon_region *r,
 		struct damos *s, unsigned long *sz_filter_passed)
@@ -2572,6 +2672,9 @@ static struct kunit_case damon_test_cases[] = {
 	KUNIT_CASE(damos_test_age_ms_filter_is_core),
 	KUNIT_CASE(damos_test_age_ms_filter_interval_changes),
 	KUNIT_CASE(damos_test_filter_out),
+#if defined(CONFIG_NUMA) && defined(CONFIG_DAMON_PADDR)
+	KUNIT_CASE(damos_test_probe_filters_pass),
+#endif
 	KUNIT_CASE(damos_test_apply_scheme_quota_sz),
 	KUNIT_CASE(damon_test_feed_loop_next_input),
 	KUNIT_CASE(damon_test_set_filters_default_reject),
-- 
2.54.0 (Apple Git-157)

