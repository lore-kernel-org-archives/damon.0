Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795431;
	b=C+RY4tdjVKE6g83slZbAXbmnFGsPPVXobS3H5EQU1KzeBsXEJYuHFykCx3vOVFQLTsRn
	 GwihoVumC2QFk0y1ohf+nnQvieXZW81BSSNFz1OzG3Cvoy81/3XkOhqm9sHDEVpbdhQhV
	 5PHbEAh9zrjGQigjLNwdnpCdkOCpejfasDUyySVODcYW9FoXIqynCHo49h/s4Uh4xx3o5
	 /HHErfVcH+vI7EspWJ9KJiLDQZq2OzxKSY4WeUnEBwE0/BATVsOfx4XAAioNHodDAdXdv
	 DWuplTHNmzQaK5h+40lNZCTvj6TJWMUavMQoO5aB286bMscdLrhQn88t/ToXCMkHGLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wt2z4W5mAFkvBLxl4ifjHOqgRRJKEWTgz6PWZXYRP48=;
	b=WOmlC7usLST+Fy28hQ7rsSs4qxoiXbzFsynWRbrXBNDMoJWMK8euvDdzWt4aC83ja4b0
	 n/nYQnS2YsEldKKnkvPE3KBuOO6pESBxawJewG5oQ+SolMwsyugupC3h7fCvSFGSKItKX
	 ZaPOR4/0vdy1AmQqcN1yOhxzzvKIWin1kYvutUWpWE9A2jPoEfGYntkS9a0EPqum8Wom6
	 yMCaBItlBjsA69CBK2p2B1ZKqLMRv6+gmEPbsPRd3yFg8XeHx1Jf3wiO51ImOt+Q630TZ
	 T/Tj/K3nim/jhRid7IQR0voMS3ax4kn9hrCS0B9x4m7ginrKZcBj4YpQZWgZiK9NA3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGxGSnhD;
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F867606A31A
	for <damon@lists.linux.dev>; Sun, 20 Dec 2026 19:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F867606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGxGSnhD
Received: by mail-yx2-f2.google.com with SMTP id 00721157ae682-8b8f67cd883so2065187b3.1
        for <damon@lists.linux.dev>; Sun, 20 Dec 2026 11:37:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795429; x=1798400229; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wt2z4W5mAFkvBLxl4ifjHOqgRRJKEWTgz6PWZXYRP48=;
        b=aGxGSnhDGVuTuNjjZOyAdsLTdiOEcuxtaIv3ZuFWYPdC2tJvIv6jVNJV/auB6eUYNd
         gcVDiEi6EJ/9ZG5Q6mlBge0FJoA4wjvXenrtilXq4pmsbxYRNmydWTjxhvfVoE7JFMQG
         UM9WBnBG+EmYAIQnjf96U4sXWpOw31TALT3NzNbKdm1tMnpSMq5pj22o/hFfhIInuE69
         pJsgk9NBbj2yCYMT4KQ27rrYIIIoGKvzwCPvG/aopdUl468rFfE8iBATz3cWV9eDLH14
         ZX4Dvon4abVbI1kOCxRYRbMu8quPRCN6InaJvhamhR9KZPseliW3JBpNS+xwVTcXGHl+
         HQyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795429; x=1798400229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wt2z4W5mAFkvBLxl4ifjHOqgRRJKEWTgz6PWZXYRP48=;
        b=BZHKKt3y20oWr4o0KJs4pgAcPSAdqxBxrmSLISOVExQitHJfVInF0jueYE6THd+sW4
         AE8YRVxIQ48DEhkmZafDuxUXrHQuHP0HVqZha0qy6l3EyQiNbhbFv3wIjE7gvQzV2eJ6
         pWvQK/2CgwAO6Nq9CDHXM5TqhoyEUa0WOIxsTTSmFYdEDjbTZ/rDTwJy1whnmeecjuqK
         V92iT955pooAdN5HKglHPG+9BLVvfms40h4SfnHbY/f1k1ITyKwBzCa+6J7bviHyjiKx
         FQnvEnsQJ1viECgxeq8xdieqd3HVafSScf3tuURKEytyaGq3VV4xramUqHOMEh9ylE5G
         aqBg==
X-Gm-Message-State: AB4q+uEfWrYz6IZxVNy8qmZZDRv088Oz9/7UdIkgzSvDFU89hED6rVLy
	l3R1ITpoKtXGKJ7/P36byQcOKhy5u17dtBQexZwSnon+mzPN8MR9B38=
X-Gm-Gg: AZFdTZewZXMQ2f0UvqUN578IpFyZqghhw2COhAc88oqsF+074b51iVQua2o2FXpxn8i
	m+MiWmba6WXXiBVIDlSO8HYS1j/Ifi7i6KxQDKDhcqbFMe3Rhyc8KLIs4Ue69g3F2oLfTR8cbum
	THqre8PSrOyU/yAM3E+tjevMyIVkNlRYcCLu/cSZkMg2eEJiD4yXj/s+T/zTqVBsfIpx1VEIm0V
	8A4dJxZihWXaxdAGJ+39YcfSGb52iuQl3gOlC14tqUHV09gs7GoxiiPi4yTWwLbhGCEY3FeLVpi
	e0MGyCJnaqSJrJN5HncC0+xdLHAk9EyjsrWQQV/do/bItTqrmnEEifhZAy6zlPDpWkjs9xLhQEj
	FdsWUawtLWWoH6kLCTUD+h+tVOagMZePrHR5P65P6QGLmhh7tJwtcl9bgOsy6E7e9L+dSABrnqT
	9MxCLmqvi/388Ay0FgYQm7pLppA8f/4Fpbl7WlUwyLSb8Ab9IQ0scsjHhERd64ID0hIgbCoK1oG
	mOddQXz/fUQRl/Zy1i6fabZZ7Hmgt0ZugVfOJsYV2odUkeHWIe9hck9imgHevIsmw+plZoNz7mV
	XLsQcS9OxeOVLMYng0bsV8BjD9u2wEp2hH48+GcAPXOaV6/aPdlVDTIh/wglwHAGyZ160ZeJ5ap
	NWTm23KTvgcXhD3IAJJI=
X-Received: by 2002:a05:690c:398:b0:8b9:267:bf65 with SMTP id 00721157ae682-8b90267c13amr2351957b3.41.1797795429348;
        Sun, 20 Dec 2026 11:37:09 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e5c522sm24502227b3.14.2026.12.20.11.37.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:08 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH v2] mm/damon/core: apply non-addr/target core filters to node eligibility
Date: Sun, 20 Dec 2026 11:37:06 -0800
Message-ID: <20261220193706.65209-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217205833.42732-1-ravis.opensrc@gmail.com>
References: <20261217205833.42732-1-ravis.opensrc@gmail.com>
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

node_eligible_mem_bp is the ratio of scheme-eligible memory on a
node to scheme-eligible memory on all nodes. Its access pattern
alone cannot distinguish hot and cold regions when probe weights
are used. An age_ms filter can also describe eligibility when age
is expressed outside the access pattern.

Evaluate core filters alongside the scheme's access pattern,
skipping addr and target. Use the first matching filter's
decision; if none matches, use the opposite of the last
participating filter's allow value. A region passes when there
are no participating filters. Only LRU memory is counted in
both the numerator and the denominator.

Skipping addr and target keeps the denominator independent of
location. Operations-layer filters are excluded from
eligibility. At the action stage they apply only when no core
filter has explicitly allowed the region.

Route the shared basis-point ratio and quota-score
calculations through overflow-safe helpers in the same
patch.

Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
Changes from v1:
- Apply all core filters except addr and target.
- This follows SJ Park's suggestion.
- probe_hits_wsum and age_ms now both participate.
- Update documentation and KUnit tests.
 Documentation/mm/damon/design.rst |  16 +-
 include/linux/damon.h             |  18 ++-
 mm/damon/core.c                   |  88 +++++++++--
 mm/damon/tests/.kunitconfig       |   3 +
 mm/damon/tests/core-kunit.h       | 240 ++++++++++++++++++++++++++++++
 5 files changed, 345 insertions(+), 20 deletions(-)

diff --git a/Documentation/mm/damon/design.rst b/Documentation/mm/damon/design.rst
index ba46e3a4dda7..09b1f149b8e1 100644
--- a/Documentation/mm/damon/design.rst
+++ b/Documentation/mm/damon/design.rst
@@ -862,8 +862,20 @@ auto-tuning mechanism tries to make ``current_value`` of ``complement``-ed
   (1/10,000).
 - ``inactive_mem_bp``: Inactive to active + inactive (LRU) memory size ratio in
   bp (1/10,000).
-- ``node_eligible_mem_bp``: Scheme target access pattern-eligible memory ratio
-  of a node in bp (1/10,000).
+- ``node_eligible_mem_bp``: Ratio of scheme-eligible memory on the specified
+  node to scheme-eligible memory on all nodes, in bp (1/10,000).
+  Only LRU memory is counted, in both the numerator and the
+  denominator. Hugetlb and other non-LRU memory is excluded
+  from both. Eligibility follows the access pattern and core
+  filters other than ``addr`` and ``target``. Operations-layer
+  filters are excluded.
+  The first matching participating filter decides. If none matches,
+  the default is the opposite of the last participating filter's
+  ``allow`` value; ``addr``, ``target`` and operations-layer filters
+  do not set the default. A region passes if no filter participates.
+  This differs from the action stage, where core and
+  operations-layer filters can set the default, and keeps the
+  ratio independent of location.
 - ``hugepage_mem_bp``: Total huge page to total used memory ratio in bp
   (1/10,000).
 
diff --git a/include/linux/damon.h b/include/linux/damon.h
index 5303a4543edf..cb87cc85dc83 100644
--- a/include/linux/damon.h
+++ b/include/linux/damon.h
@@ -184,9 +184,21 @@ enum damos_action {
  * @DAMOS_QUOTA_NODE_MEMCG_FREE_BP:	MemFree ratio of a node for a cgroup.
  * @DAMOS_QUOTA_ACTIVE_MEM_BP:		Active to total LRU memory ratio.
  * @DAMOS_QUOTA_INACTIVE_MEM_BP:	Inactive to total LRU memory ratio.
- * @DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP:	Scheme access pattern-eligible memory
- *					ratio of a node in basis points
- *					(0-10000).
+ * @DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP:	Scheme access pattern and
+ *					core-filter-eligible memory
+ *					ratio of a node in basis
+ *					points (0-10000), excluding
+ *					addr, target and ops filters.
+ *					If no participating filter
+ *					matches, the opposite of the
+ *					last participating filter's
+ *					allow value is the default;
+ *					excluded filters do not set it.
+ *					Only LRU memory is counted
+ *					in both the numerator and
+ *					the denominator; hugetlb and
+ *					other non-LRU memory is
+ *					excluded from both.
  * @DAMOS_QUOTA_HUGEPAGE_MEM_BP:	Huge page to total used memory ratio.
  */
 enum damos_quota_goal_metric {
diff --git a/mm/damon/core.c b/mm/damon/core.c
index ef3ab68bfaf3..5077eaf32a34 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -9,6 +9,7 @@
 #include <linux/delay.h>
 #include <linux/freezer.h>
 #include <linux/kthread.h>
+#include <linux/math64.h>
 #include <linux/memcontrol.h>
 #include <linux/mm.h>
 #include <linux/pid.h>
@@ -3554,6 +3555,39 @@ phys_addr_t damon_phys_addr(unsigned long addr, unsigned long addr_unit)
 	return pa;
 }
 
+/*
+ * Basis points of @part out of @total, capped at 10000.
+ * Full-width multiply/divide keeps the result exact at the
+ * 9999/10000 boundary on 32-bit, where scaling both inputs
+ * down would round an unmet goal up to met.
+ */
+static unsigned long damos_ratio_bp(u64 part, u64 total)
+{
+	if (!total)
+		return 0;
+	if (part >= total)
+		return 10000;
+	return (unsigned long)mul_u64_u64_div_u64(part, 10000, total);
+}
+
+/* Like damos_ratio_bp(), but the result can exceed 10000. */
+static unsigned long damos_ratio_bp_uncapped(u64 part, u64 total)
+{
+	u64 quotient, remainder, scaled_remainder;
+	unsigned long result;
+
+	if (!total)
+		return 0;
+	quotient = div64_u64_rem(part, total, &remainder);
+	if (quotient > ULONG_MAX / 10000)
+		return ULONG_MAX;
+	scaled_remainder = mul_u64_u64_div_u64(remainder, 10000, total);
+	result = (unsigned long)quotient * 10000;
+	if (scaled_remainder > ULONG_MAX - result)
+		return ULONG_MAX;
+	return result + (unsigned long)scaled_remainder;
+}
+
 #ifdef CONFIG_NUMA
 static bool invalid_mem_node(int nid)
 {
@@ -3585,7 +3619,7 @@ static __kernel_ulong_t damos_get_node_mem_bp(
 		numerator = i.totalram - i.freeram;
 	else	/* DAMOS_QUOTA_NODE_MEM_FREE_BP */
 		numerator = i.freeram;
-	return mult_frac(numerator, 10000, i.totalram);
+	return damos_ratio_bp(numerator, i.totalram);
 }
 
 static unsigned long damos_get_node_memcg_used_bp(
@@ -3631,11 +3665,36 @@ static unsigned long damos_get_node_memcg_used_bp(
 		numerator = used_pages;
 	else	/* DAMOS_QUOTA_NODE_MEMCG_FREE_BP */
 		numerator = i.totalram - used_pages;
-	return mult_frac(numerator, 10000, i.totalram);
+	return damos_ratio_bp(numerator, i.totalram);
 }
 
 #ifdef CONFIG_DAMON_PADDR
 
+/*
+ * Address and target filters would bias the ratio across nodes.  Use the
+ * default of the last filter that participates in eligibility.
+ */
+static bool damos_eligible_filters_pass(struct damon_ctx *c,
+					struct damon_target *t,
+					struct damon_region *r, struct damos *s)
+{
+	struct damos_filter *filter;
+	bool pass = true;
+
+	damos_for_each_core_filter(filter, s) {
+		int err = 0;
+
+		if (filter->type == DAMOS_FILTER_TYPE_ADDR ||
+			filter->type == DAMOS_FILTER_TYPE_TARGET)
+			continue;
+		/* Addr filters are skipped, so no split error is possible. */
+		if (damos_filter_match(c, t, r, filter, c->min_region_sz, &err))
+			return filter->allow;
+		pass = !filter->allow;
+	}
+	return pass;
+}
+
 /*
  * damos_calc_eligible_bytes() - Calculate raw eligible bytes per node.
  * @c:		The DAMON context.
@@ -3643,9 +3702,10 @@ static unsigned long damos_get_node_memcg_used_bp(
  * @nid:	The target NUMA node id.
  * @total:	Output for total eligible bytes across all nodes.
  *
- * Iterates through each folio in eligible regions to accurately determine
- * which node the memory resides on. Returns eligible bytes on the specified
- * node and sets *total to the sum across all nodes.
+ * A region is eligible if it matches the access pattern of @s and passes its
+ * core filters other than addr and target.  Walk each folio in eligible regions
+ * to accurately determine which node the memory resides on.  Returns eligible
+ * bytes on the specified node and sets *total to the sum across all nodes.
  *
  * Note: This function requires damon_get_folio() from ops-common.c, which is
  * only available when CONFIG_DAMON_PADDR is enabled. It also requires the
@@ -3665,6 +3725,8 @@ static phys_addr_t damos_calc_eligible_bytes(struct damon_ctx *c,
 
 			if (!damos_access_pattern_eligible(r, s, c))
 				continue;
+			if (!damos_eligible_filters_pass(c, t, r, s))
+				continue;
 
 			/* Convert from core address units to physical bytes */
 			addr = damon_phys_addr(r->ar.start, c->addr_unit);
@@ -3728,12 +3790,7 @@ static unsigned long damos_get_node_eligible_mem_bp(struct damon_ctx *c,
 		return 0;
 
 	node_eligible = damos_calc_eligible_bytes(c, s, nid, &total_eligible);
-
-	if (!(unsigned long)total_eligible)
-		return 0;
-
-	return mult_frac((unsigned long)node_eligible, 10000,
-			(unsigned long)total_eligible);
+	return damos_ratio_bp(node_eligible, total_eligible);
 }
 #else /* CONFIG_DAMON_PADDR */
 static unsigned long damos_get_node_eligible_mem_bp(struct damon_ctx *c,
@@ -3776,8 +3833,8 @@ static unsigned int damos_get_in_active_mem_bp(bool active_ratio)
 		global_node_page_state(NR_LRU_BASE + LRU_INACTIVE_FILE);
 	total = max(active + inactive, 1);
 	if (active_ratio)
-		return mult_frac(active, 10000, total);
-	return mult_frac(inactive, 10000, total);
+		return damos_ratio_bp(active, total);
+	return damos_ratio_bp(inactive, total);
 }
 
 static unsigned int damos_hugepage_mem_bp(void)
@@ -3793,7 +3850,7 @@ static unsigned int damos_hugepage_mem_bp(void)
 	thp = global_node_page_state(NR_ANON_THPS) +
 				global_node_page_state(NR_SHMEM_THPS) +
 				global_node_page_state(NR_FILE_THPS);
-	return mult_frac(thp, 10000, total_pages - free_pages);
+	return damos_ratio_bp(thp, total_pages - free_pages);
 }
 
 static void damos_set_quota_goal_current_value(struct damon_ctx *c,
@@ -3859,7 +3916,8 @@ static unsigned long damos_quota_score(struct damon_ctx *c, struct damos *s)
 	damos_for_each_quota_goal(goal, quota) {
 		damos_set_quota_goal_current_value(c, s, goal);
 		highest_score = max(highest_score,
-				mult_frac(goal->current_value, 10000,
+				damos_ratio_bp_uncapped(
+					goal->current_value,
 					goal->target_value));
 	}
 
diff --git a/mm/damon/tests/.kunitconfig b/mm/damon/tests/.kunitconfig
index 743e61f68775..bcbe80ecdfe1 100644
--- a/mm/damon/tests/.kunitconfig
+++ b/mm/damon/tests/.kunitconfig
@@ -25,3 +25,6 @@ CONFIG_DAMON_PERF_SOURCE_KUNIT_TEST=y
 
 # enable DAMON_DEBUG_SANITY to catch any bug
 CONFIG_DAMON_DEBUG_SANITY=y
+
+# for node eligibility core filter tests
+CONFIG_NUMA=y
diff --git a/mm/damon/tests/core-kunit.h b/mm/damon/tests/core-kunit.h
index ced32b2bd548..a6853b60727f 100644
--- a/mm/damon/tests/core-kunit.h
+++ b/mm/damon/tests/core-kunit.h
@@ -2000,6 +2000,243 @@ static void damos_test_filter_out(struct kunit *test)
 	damos_free_filter(f);
 }
 
+#if defined(CONFIG_NUMA) && defined(CONFIG_DAMON_PADDR)
+static void damos_test_eligible_core_filters(struct kunit *test)
+{
+#if defined(CONFIG_NUMA) && defined(CONFIG_DAMON_PADDR)
+	/* Ratio arithmetic must be exact, including on 32-bit. */
+	KUNIT_EXPECT_EQ(test, damos_ratio_bp(500000, 1000000),
+			5000UL);
+	KUNIT_EXPECT_EQ(test, damos_ratio_bp(0, 1000000), 0UL);
+	KUNIT_EXPECT_EQ(test, damos_ratio_bp(1000000, 1000000),
+			10000UL);
+	KUNIT_EXPECT_EQ(test, damos_ratio_bp(1, 0), 0UL);
+	KUNIT_EXPECT_EQ(test, damos_ratio_bp(0, 0), 0UL);
+	/* Inconsistent counters cap at 10000 bp. */
+	KUNIT_EXPECT_EQ(test, damos_ratio_bp(2000000, 1000000),
+			10000UL);
+	KUNIT_EXPECT_EQ(test,
+			damos_ratio_bp_uncapped(2000000, 1000000),
+			20000UL);
+	KUNIT_EXPECT_EQ(test, damos_ratio_bp_uncapped(1, 0), 0UL);
+	/* Scaling these down would round 9999 bp up to 10000. */
+	KUNIT_EXPECT_EQ(test, damos_ratio_bp(429496, 429497), 9999UL);
+	KUNIT_EXPECT_EQ(test,
+			damos_ratio_bp_uncapped(429496, 429497),
+			9999UL);
+	/* Uncapped score saturates instead of wrapping. */
+	KUNIT_EXPECT_EQ(test,
+			damos_ratio_bp_uncapped(ULONG_MAX, 9999),
+			ULONG_MAX);
+#if defined(CONFIG_64BIT) || defined(CONFIG_PHYS_ADDR_T_64BIT)
+	KUNIT_EXPECT_EQ(test,
+			damos_ratio_bp(3ULL << 32,
+				4ULL << 32),
+			7500UL);
+	KUNIT_EXPECT_EQ(test,
+			damos_ratio_bp(1ULL << 40,
+				3ULL << 40),
+			3333UL);
+#endif
+#endif /* CONFIG_NUMA && CONFIG_DAMON_PADDR */
+
+	struct damon_ctx *ctx;
+	struct damon_target *t;
+	struct damon_region *r;
+	struct damon_probe *p;
+	struct damos scheme = {};
+	struct damos_filter *addr_filter, *probe_filter, *ops_filter;
+	struct damos_filter target_filter = {
+		.type = DAMOS_FILTER_TYPE_TARGET,
+		.matching = true,
+	};
+	struct damos_filter age_filter = {
+		.type = DAMOS_FILTER_TYPE_AGE_MS,
+		.matching = true,
+		.allow = true,
+		.range_min = 20,
+		.range_max = 40,
+	};
+	int err = -1;
+
+	ctx = damon_new_ctx();
+	if (!ctx)
+		kunit_skip(test, "ctx alloc fail");
+	ctx->attrs.sample_interval = 1000;
+	ctx->attrs.aggr_interval = 10000;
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
+	KUNIT_EXPECT_TRUE(test,
+			damos_eligible_filters_pass(ctx, t, r, &scheme));
+
+	/* Address and target filters are ignored. */
+	addr_filter = damos_new_filter(DAMOS_FILTER_TYPE_ADDR, true, false);
+	if (!addr_filter) {
+		damon_destroy_ctx(ctx);
+		kunit_skip(test, "addr filter alloc fail");
+	}
+	addr_filter->addr_range = (struct damon_addr_range){
+		.start = 0, .end = PAGE_SIZE * 4,
+	};
+	KUNIT_EXPECT_TRUE(test, damos_filter_match(ctx, t, r,
+			addr_filter, ctx->min_region_sz, &err));
+	KUNIT_EXPECT_EQ(test, err, 0);
+	damos_add_filter(&scheme, addr_filter);
+	damos_add_filter(&scheme, &target_filter);
+	KUNIT_EXPECT_TRUE(test,
+			damos_eligible_filters_pass(ctx, t, r, &scheme));
+
+	/*
+	 * An ops filter alone must not affect eligibility.
+	 * allow=true discriminates: if it were evaluated as a
+	 * core filter, damos_filter_match() would not match it
+	 * and the default would reject the region.
+	 */
+	ops_filter = damos_new_filter(DAMOS_FILTER_TYPE_ANON, true, true);
+	if (!ops_filter) {
+		damos_destroy_filter(addr_filter);
+		damon_destroy_ctx(ctx);
+		kunit_skip(test, "ops filter alloc fail");
+	}
+	damos_add_filter(&scheme, ops_filter);
+	KUNIT_EXPECT_TRUE(test,
+			damos_eligible_filters_pass(ctx, t, r, &scheme));
+
+	/* Out-of-range region (wsum=2) fails allow [5, 10] filter. */
+	probe_filter = damos_new_filter(DAMOS_FILTER_TYPE_PROBE_HITS_WSUM,
+					true, true);
+	if (!probe_filter) {
+		damos_destroy_filter(ops_filter);
+		damos_destroy_filter(addr_filter);
+		damon_destroy_ctx(ctx);
+		kunit_skip(test, "probe filter alloc fail");
+	}
+	probe_filter->range_min = 5;
+	probe_filter->range_max = 10;
+	damos_add_filter(&scheme, probe_filter);
+	KUNIT_EXPECT_FALSE(test,
+			damos_eligible_filters_pass(ctx, t, r, &scheme));
+
+	/* In-range region (wsum=6) passes allow [5, 10] filter. */
+	r->probe_hits[0] = 3;
+	KUNIT_EXPECT_TRUE(test,
+			damos_eligible_filters_pass(ctx, t, r, &scheme));
+
+	/* Age 30 ms passes when the probe filter does not match. */
+	damos_add_filter(&scheme, &age_filter);
+	r->probe_hits[0] = 1;
+	r->age = 3;
+	KUNIT_EXPECT_TRUE(test,
+			damos_eligible_filters_pass(ctx, t, r, &scheme));
+	r->age = 5;
+	KUNIT_EXPECT_FALSE(test,
+			damos_eligible_filters_pass(ctx, t, r, &scheme));
+
+	age_filter.allow = false;
+	r->age = 3;
+	KUNIT_EXPECT_FALSE(test,
+			damos_eligible_filters_pass(ctx, t, r, &scheme));
+
+	/* A non-matching allow=false filter admits by default. */
+	r->age = 5;
+	KUNIT_EXPECT_TRUE(test,
+			damos_eligible_filters_pass(ctx, t, r, &scheme));
+
+	/* matching=false inverts the age range test. */
+	age_filter.matching = false;
+	age_filter.allow = true;
+	r->age = 3;
+	KUNIT_EXPECT_FALSE(test,
+			damos_eligible_filters_pass(ctx, t, r, &scheme));
+	r->age = 5;
+	KUNIT_EXPECT_TRUE(test,
+			damos_eligible_filters_pass(ctx, t, r, &scheme));
+	age_filter.matching = true;
+
+	/* First matching filter decides. */
+	probe_filter->allow = false;
+	r->probe_hits[0] = 3;
+	r->age = 3;
+	KUNIT_EXPECT_FALSE(test,
+			damos_eligible_filters_pass(ctx, t, r, &scheme));
+	probe_filter->allow = true;
+
+	/* Addr/target last: default still from last participating. */
+	list_del(&addr_filter->list);
+	list_del(&target_filter.list);
+	damos_add_filter(&scheme, addr_filter);
+	damos_add_filter(&scheme, &target_filter);
+	r->probe_hits[0] = 1;
+	r->age = 5;
+	KUNIT_EXPECT_FALSE(test,
+			damos_eligible_filters_pass(ctx, t, r, &scheme));
+	r->probe_hits[0] = 3;
+	r->age = 3;
+
+	/* End to end: 10000 bp when filters pass, else 0. */
+	{
+		/* Eligible bytes count only LRU folios. */
+		struct folio *folio = NULL;
+		unsigned long pfn;
+
+		for (pfn = 0; pfn < max_pfn && !folio; pfn++)
+			folio = damon_get_folio(pfn);
+		if (!folio)
+			kunit_info(test, "e2e ratio check skipped: no LRU folio\n");
+		else {
+			phys_addr_t phys = PFN_PHYS(folio_pfn(folio));
+			int nid = folio_nid(folio);
+
+			scheme.pattern.max_sz_region = ULONG_MAX;
+			scheme.pattern.max_nr_accesses = UINT_MAX;
+			scheme.pattern.max_age_region = UINT_MAX;
+			ctx->ops.id = DAMON_OPS_PADDR;
+			r->ar.start = phys;
+			r->ar.end = phys + PAGE_SIZE;
+			KUNIT_EXPECT_EQ(test, 10000ul,
+				damos_get_node_eligible_mem_bp(ctx,
+					&scheme, nid));
+			probe_filter->allow = false;
+			KUNIT_EXPECT_EQ(test, 0ul,
+				damos_get_node_eligible_mem_bp(ctx,
+					&scheme, nid));
+			probe_filter->allow = true;
+			folio_put(folio);
+		}
+	}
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
@@ -2684,6 +2921,9 @@ static struct kunit_case damon_test_cases[] = {
 	KUNIT_CASE(damos_test_age_ms_filter_is_core),
 	KUNIT_CASE(damos_test_age_ms_filter_interval_changes),
 	KUNIT_CASE(damos_test_filter_out),
+#if defined(CONFIG_NUMA) && defined(CONFIG_DAMON_PADDR)
+	KUNIT_CASE(damos_test_eligible_core_filters),
+#endif
 	KUNIT_CASE(damos_test_apply_scheme_quota_sz),
 	KUNIT_CASE(damon_test_feed_loop_next_input),
 	KUNIT_CASE(damon_test_set_filters_default_reject),
