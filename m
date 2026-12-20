Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795464;
	b=g6DNsL6uhRkbpBbOEnGgZ6UMiDe7iYru7kwXBsE5fh642zoS5McqTjkTihE/D21JyzUK
	 ncmeTrA5ZWEdQ5H3/YZ3ai7db9/rm4bqtW1jt1ORKF0GDeKnEfgLQFiHX/zbfL/oVm4I9
	 X7BkWP32y980b7EZIhHTZ49JvQLqGGpbjBI2acWtApY88fJYFcy0LTkojEfBduiLU/A2S
	 P+hOBatt5Isce8xvAiVyP3MqvNeoxPSAOpbg5NYCQuSCADTEgrI8hOL95UZ+7vSIFh0/r
	 kwaDrap31FWUbZe3oExhUtBiGsEPsYemsncniLniL8oFDAhkCZE2yOCvYq1YJ/YGGTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EiC2dNTk65MCqpFJSTokP+14spWqTM1JWgocmTk64OU=;
	b=a43iWe10s2wMOpxchGtJyudgYu4Hv+8CRtJXAkAhBBUUKIfIqD0j4HvoYd9IImm6dgHr
	 8ojq4xQGtWvqpyQhH5MHUhxTxhqXDoQgoQSWgHP5VizIHDS/sr0lBsz+/fafzXrUX+t8k
	 5k+7KojIUumPpSkcJ1GwvpLNz+p5hwNoMXm9yGZ+nNzMuF0vMvYMaAJX6gbl4jDuK8ND0
	 KpXVeIJ3sd+szF9Xb8VkUgWl9eO5VslYmbT2Sf6IcJ327VDslz20UXd5SSx5NvpcBQtRr
	 Lccipuilw2Mxs6uEJOn0UpRCG8oz7X8/wuOsLCFN/pyHRINKLufXTpKlNa1qXm7TqBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmsK0Ul4;
	arc=none smtp.remote-ip=74.125.224.134
Received: from mail-yx2-f6.google.com (mail-yx2-f6.google.com [74.125.224.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A726606A33A
	for <damon@lists.linux.dev>; Sun, 20 Dec 2026 19:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A726606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmsK0Ul4
Received: by mail-yx2-f6.google.com with SMTP id 956f58d0204a3-681f6965f59so73658d50.1
        for <damon@lists.linux.dev>; Sun, 20 Dec 2026 11:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795462; x=1798400262; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EiC2dNTk65MCqpFJSTokP+14spWqTM1JWgocmTk64OU=;
        b=GmsK0Ul4Ep8yglopPdYFdXv4fdSbSqW6a+YIRDKSz7HW/3NGllgmAcCGAvMu/fauPl
         Ns04DvJkWog/nLgpu1BQ5WBYd91iJdlXchRGtSvhjdG/JvRK0laCMrH2JsQtL3SvfUHK
         W9Xy1KsgqIvwRNLsVNgFNDlCpf1U9y14gFaBMfSQevhBrbg6vHFOiAC25h8M3l4rTbk8
         yD8/EYD4A6tXeI5zDPQjRbeURhAXnFJvMqYqR3gV3X6pAIDb97jyi7VXWnFnyhvOirlY
         8kzXkHYnLq84fGm6tUNCDOjmj8v3EZ2XSLINgHyqiiXjpMzfj2RANkiHymrVjtVqaxBl
         fOOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795462; x=1798400262;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EiC2dNTk65MCqpFJSTokP+14spWqTM1JWgocmTk64OU=;
        b=0nmewjQTrjPlUIrZGB5W9P2326SLztAxLQm/0qAlEpTzDcnfs/rwv2+QugBMQ98FFN
         KkWAlQMNhnj/s9B37P9Ol29agDowa/lO4bMJnyE/NZbfivRiwoOZVSionLY3zKjLdoeC
         CIrJzO2kNobTWk7fmeH8t8DlSQpo+pUj2wxApUmNr/8WI1NLGBI6AYm+2+jFWHIVE5BH
         YWkPHv35KVI2Z1nbXvDTFs5GbYaZi1i7VCgoZRIcTR8Sr8t9CN+Q+nkIhVNnNZPwhIOo
         XJQcp67UvltVGfFaeUBl0dICpslAGKh+VhWrB2mVxgiVRoDD86aMHuIULJbA9ZMPESRQ
         eFxA==
X-Gm-Message-State: AB4q+uELf5kKBgiTA9DSouF13sC5fUzIB8p/7OhMDE70d9A5OE6EsSPA
	pnqkrVyGT1pFhCDFfsnapY93LYHy4pv6S+9yLTxQrZ6MXkM9RB3o4MA=
X-Gm-Gg: AZFdTZeBTOxNAUj6qQlJYQ2Nk1DQ16mUEAa26+YjkVMxNKzGq6HhyrZSA4LaZKV0l8k
	nY9wuGzOln6n9ADlj47T2iww2QKJEgNh+HKCjiMfuZaI4cnyIY7sVsLYTKiHP+yZps2MMOx3Jx9
	p05GlaC8gf9C0nhbouheZpbOotkOfZf5Wd10TD8vhfyVBbilT/U+5eIMPywg7Rvzetxj5KBTjF4
	EupPINEFN78TKxGsKTmlaxPO6+WFa/F/wxSRJqdnJyX1uOM+J64h55JbY8XV05GwsZMnO+Mcv6T
	lewEFFz6P3AxUo+fP5+72WDeZuUhXSxx1h0bgK8TU0xPq3Og0LL/832GC2yf7nngPi2alSnf8Yq
	rjD5TPHTNbPRd3IINs5hcA/YesdpOxGJao8T9tbFNgSOm6exb0U2gkPIrWiGNWqojKNWzjfgrIL
	mw7Wg/Ismuz+PCs6ADXyLgXynn6rRgVNSiKnYM2ocVNo5wsXVhjkRkJdqyxIFrXhGmbEjO3j83j
	AG+ITDsrN2n9msMwQFWZHrpB3dBKXvWrpS8D2/zgyr49xXpphcgm+NoBguviQcZCs9PnZ3WF8y/
	FbXs12Cs/eBF/TK6y1WqAbEQ8fbRp9sKt7ANYaNwzJUSThlZIaXcVp0rvmk7FTn+EJRe7fahqJo
	ZFfKlCziMVXtwWz8pwA==
X-Received: by 2002:a05:690e:43d4:b0:679:c6ba:920f with SMTP id 956f58d0204a3-681d9ec1bb1mr662524d50.18.1797795462378;
        Sun, 20 Dec 2026 11:37:42 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm1933359d50.13.2026.12.20.11.37.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:41 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org,
	dave@stgolabs.net
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	gourry@gourry.net,
	rientjes@google.com,
	weixugc@google.com,
	corbet@lwn.net,
	bijan311@gmail.com,
	ajayjoshi@micron.com,
	honggyu.kim@sk.com,
	yunjeong.mun@sk.com,
	akinobu.mita@gmail.com,
	lianux.mm@gmail.com,
	kunwu.chan@gmail.com,
	jic23@kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [RFC PATCH v6 2/9] mm/damon: add hardware-sampled memory access reports
Date: Sun, 20 Dec 2026 11:37:26 -0800
Message-ID: <20261220193733.65292-3-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220193733.65292-1-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
 <20261220193733.65292-1-ravis.opensrc@gmail.com>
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

The report queue currently supports user-supplied
address ranges with no way to tag reports by
producer or match hardware-sampled physical byte
ranges against a whole DAMON region.

Add DAMON_REPORT_TYPE_HW_SAMPLE and an optional
producer_id on struct damon_report. The matcher
uses only address bounds, type, producer ID and
time, so reports carry no byte size, CPU, TID or
store fields.

Add damon_report_exist_for_producer(): a zero
producer ID matches any producer, a non-zero ID
matches only that producer, for both report types.
Wire physical and virtual address report_made
probes to pass filter->report_producer_id.  The
physical address probe matches hw_sample reports
against the region's physical byte range,
saturating an overflowing range end at U64_MAX
and treating an overflowing start as no match.

Zero-initialize new probe filters and user
reports. Keep single-address user_report matching,
guarded against wrapping at U64_MAX. Add KUnit
tests covering producer_id filtering, hw_sample
reports not matching user_report queries, and
physical byte range conversion and overflow.

Drop damon_report_exist(), which has no remaining
callers.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 include/linux/damon.h        | 38 ++++++++++++++++++-----
 mm/damon/core.c              | 54 +++++++++++++++++++++------------
 mm/damon/paddr.c             | 47 ++++++++++++++++++++++------
 mm/damon/sysfs.c             |  5 +--
 mm/damon/tests/core-kunit.h  | 59 +++++++++++++++++++++++++++++++-----
 mm/damon/tests/paddr-kunit.h | 27 +++++++++++++++++
 mm/damon/vaddr.c             |  8 +++--
 7 files changed, 189 insertions(+), 49 deletions(-)

diff --git a/include/linux/damon.h b/include/linux/damon.h
index 93adff192b2a..cca4d5ac8c0c 100644
--- a/include/linux/damon.h
+++ b/include/linux/damon.h
@@ -819,21 +819,38 @@ struct damon_intervals_goal {
  *
  * @DAMON_REPORT_TYPE_NONE:		Not a real report.
  * @DAMON_REPORT_TYPE_USER_REPORT:	User-generated report.
+ * @DAMON_REPORT_TYPE_HW_SAMPLE:	Hardware-sampled memory access report.
  */
 enum damon_report_type {
 	DAMON_REPORT_TYPE_NONE,
 	DAMON_REPORT_TYPE_USER_REPORT,
+	DAMON_REPORT_TYPE_HW_SAMPLE,
+};
+
+/**
+ * struct damon_report_range - Address range carried by a report.
+ * @start:	Start address.
+ * @end:		End address.
+ *
+ * Half-open byte range for hardware samples, logical range
+ * for user reports.
+ */
+struct damon_report_range {
+	u64 start;
+	u64 end;
 };
 
 /**
  * struct damon_report - Data attribute report information.
  *
- * @type:	Type of the report.
  * @addr_range:	The address range of the memory to report for.
+ * @producer_id:	Monotonic producer identifier (0 when untagged).
+ * @type:	Type of the report.
  */
 struct damon_report {
+	struct damon_report_range addr_range;
+	u64 producer_id;
 	enum damon_report_type type;
-	struct damon_addr_range addr_range;
 /* private: */
 	/* when this report is generated */
 	unsigned long jiffies;
@@ -895,8 +912,10 @@ enum damon_filter_type {
  * @memcg_id:	Memcg id of the question if @type is DAMON_FILTER_MEMCG.
  * @range_min:	Minimum value of range arguments.
  * @range_max:	Maximum value of range arguments.
- * @report_type:	Type of the report, if @type is
- *			DAMON_FILTER_TYPE_REPORT_MADE..
+ * @report_type:		Type of the report, if @type is
+ *				DAMON_FILTER_TYPE_REPORT_MADE.
+ * @report_producer_id:		Optional producer identifier to match (0 for
+ *				any producer).
  */
 struct damon_filter {
 	enum damon_filter_type type;
@@ -908,7 +927,10 @@ struct damon_filter {
 			unsigned long range_min;
 			unsigned long range_max;
 		};
-		enum damon_report_type report_type;
+		struct {
+			enum damon_report_type report_type;
+			u64 report_producer_id;
+		};
 	};
 /* private: */
 	/* Siblings list. */
@@ -1361,9 +1383,9 @@ int damon_call(struct damon_ctx *ctx, struct damon_call_control *control);
 int damos_walk(struct damon_ctx *ctx, struct damos_walk_control *control);
 
 int damon_submit_report(struct damon_report *report);
-bool damon_report_exist(enum damon_report_type report_type,
-		struct damon_addr_range *addr_range,
-		unsigned long jiffies_old);
+bool damon_report_exist_for_producer(enum damon_report_type report_type,
+		const struct damon_report_range *addr_range,
+		unsigned long jiffies_old, u64 producer_id);
 
 void damon_report_access(struct damon_access_report *report);
 #ifdef CONFIG_MMU
diff --git a/mm/damon/core.c b/mm/damon/core.c
index b78bf1ef4986..ef3ab68bfaf3 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -182,7 +182,7 @@ struct damon_filter *damon_new_filter(enum damon_filter_type type,
 {
 	struct damon_filter *filter;
 
-	filter = kmalloc_obj(*filter);
+	filter = kzalloc_obj(*filter);
 	if (!filter)
 		return NULL;
 	filter->type = type;
@@ -1934,6 +1934,7 @@ static int damon_commit_filter(struct damon_filter *dst,
 		break;
 	case DAMON_FILTER_TYPE_REPORT_MADE:
 		dst->report_type = src->report_type;
+		dst->report_producer_id = src->report_producer_id;
 		break;
 	default:
 		break;
@@ -1980,6 +1981,8 @@ static int damon_commit_filters(struct damon_probe *dst,
 			break;
 		case DAMON_FILTER_TYPE_REPORT_MADE:
 			new_filter->report_type = src_filter->report_type;
+			new_filter->report_producer_id =
+				src_filter->report_producer_id;
 			break;
 		default:
 			break;
@@ -2729,6 +2732,7 @@ static int damon_submit_report_to(struct damon_report_queue *queue,
 	dst_report->type = report->type;
 	dst_report->addr_range = report->addr_range;
 	dst_report->jiffies = report->jiffies;
+	dst_report->producer_id = report->producer_id;
 	raw_write_seqcount_end(&dst_report->seq);
 	atomic_set_release(&queue->tail, (int)next_tail);
 	/* cmpxchg is known to be faster than xchg */
@@ -2751,7 +2755,31 @@ int damon_submit_report(struct damon_report *report)
 
 static bool damon_report_exist_in(struct damon_report_queue *queue,
 		enum damon_report_type report_type,
-		struct damon_addr_range *addr_range, unsigned long jiffies_old)
+		const struct damon_report_range *addr_range,
+		unsigned long jiffies_old, u64 producer_id);
+
+/**
+ * damon_report_exist_for_producer() - Find if a matching report exists.
+ *
+ * @report_type:	Type of the report.
+ * @addr_range:		Address range of the report.
+ * @jiffies_old:	Oldest jiffies to find the report for.
+ * @producer_id:	Producer ID to match, or 0 for any producer.
+ *
+ * Returns true if a matching report is found, false otherwise.
+ */
+bool damon_report_exist_for_producer(enum damon_report_type report_type,
+		const struct damon_report_range *addr_range,
+		unsigned long jiffies_old, u64 producer_id)
+{
+	return damon_report_exist_in(&damon_report_queue, report_type,
+			addr_range, jiffies_old, producer_id);
+}
+
+static bool damon_report_exist_in(struct damon_report_queue *queue,
+		enum damon_report_type report_type,
+		const struct damon_report_range *addr_range,
+		unsigned long jiffies_old, u64 producer_id)
 {
 	unsigned int idx, nr_read, seq, size;
 	bool found = false;
@@ -2764,8 +2792,9 @@ static bool damon_report_exist_in(struct damon_report_queue *queue,
 	idx = (unsigned int)atomic_read_acquire(&queue->tail) % size;
 	for (nr_read = 0; nr_read < size; nr_read++) {
 		enum damon_report_type r_type;
-		struct damon_addr_range r_range;
+		struct damon_report_range r_range;
 		unsigned long r_jiffies;
+		u64 r_producer_id;
 
 		if (idx)
 			idx--;
@@ -2777,6 +2806,7 @@ static bool damon_report_exist_in(struct damon_report_queue *queue,
 		r_type = queue->reports[idx].type;
 		r_range = queue->reports[idx].addr_range;
 		r_jiffies = queue->reports[idx].jiffies;
+		r_producer_id = queue->reports[idx].producer_id;
 		if (read_seqcount_retry(&queue->reports[idx].seq, seq))
 			continue;
 
@@ -2786,6 +2816,8 @@ static bool damon_report_exist_in(struct damon_report_queue *queue,
 			break;
 		if (r_type != report_type)
 			continue;
+		if (producer_id && r_producer_id != producer_id)
+			continue;
 		if (addr_range->end <= r_range.start ||
 			r_range.end <= addr_range->start)
 			continue;
@@ -2795,22 +2827,6 @@ static bool damon_report_exist_in(struct damon_report_queue *queue,
 	return found;
 }
 
-/**
- * damon_report_exist() - Find if a report of a given condition exists.
- *
- * @report_type:	Type of the report.
- * @addr_range:		Address range of the report.
- * @jiffies_old:	Oldest jiffies to find the report for.
- *
- * Returns true if the report is found, false otherwise.
- */
-bool damon_report_exist(enum damon_report_type report_type,
-		struct damon_addr_range *addr_range, unsigned long jiffies_old)
-{
-	return damon_report_exist_in(&damon_report_queue, report_type,
-			addr_range, jiffies_old);
-}
-
 /*
  * Reset the aggregated monitoring results ('nr_accesses' of each region).
  */
diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index b544665c6cfb..6e6cb3836d90 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -198,11 +198,28 @@ static void damon_pa_prep_probes(struct damon_ctx *ctx, bool set_samples)
 	}
 }
 
+/*
+ * Convert a region range in core address units to the physical
+ * byte range that hw_sample reports carry.  Return false when the
+ * start overflows; saturate an overflowing end.
+ */
+static bool damon_pa_hw_sample_range(struct damon_region *r,
+		unsigned long addr_unit, struct damon_report_range *range)
+{
+	if (check_mul_overflow((u64)r->ar.start, addr_unit, &range->start))
+		return false;
+	if (check_mul_overflow((u64)r->ar.end, addr_unit, &range->end))
+		range->end = U64_MAX;
+	return true;
+}
+
 static bool damon_pa_filter_match(struct damon_filter *filter,
-		struct folio *folio, phys_addr_t pa, struct damon_ctx *ctx)
+		struct folio *folio, struct damon_region *r,
+		phys_addr_t pa, struct damon_ctx *ctx)
 {
 	bool matched = false;
-	struct damon_addr_range addr_range;
+	struct damon_report_range addr_range;
+	unsigned long oldest;
 
 	switch (filter->type) {
 	case DAMON_FILTER_TYPE_PGIDLE_UNSET:
@@ -218,11 +235,20 @@ static bool damon_pa_filter_match(struct damon_filter *filter,
 			matched = damon_folio_young(folio) == false;
 		break;
 	case DAMON_FILTER_TYPE_REPORT_MADE:
-		addr_range.start = damon_pa_core_addr(pa, ctx->addr_unit);
-		addr_range.end = addr_range.start + 1;
-		matched = damon_report_exist(filter->report_type, &addr_range,
-				jiffies -
-				usecs_to_jiffies(ctx->attrs.sample_interval));
+		if (filter->report_type == DAMON_REPORT_TYPE_HW_SAMPLE) {
+			if (!damon_pa_hw_sample_range(r, ctx->addr_unit,
+							&addr_range))
+				return !filter->matching;
+		} else {
+			addr_range.start = damon_pa_core_addr(pa, ctx->addr_unit);
+			if (addr_range.start == U64_MAX)
+				return !filter->matching;
+			addr_range.end = addr_range.start + 1;
+		}
+		oldest = jiffies - usecs_to_jiffies(ctx->attrs.sample_interval);
+		matched = damon_report_exist_for_producer(filter->report_type,
+				&addr_range, oldest,
+				filter->report_producer_id);
 		break;
 	default:
 		return damon_ops_filter_match(filter, folio);
@@ -231,13 +257,14 @@ static bool damon_pa_filter_match(struct damon_filter *filter,
 }
 
 static bool damon_pa_filter_pass(struct folio *folio, struct damon_probe *p,
-		phys_addr_t pa, struct damon_ctx *ctx)
+		struct damon_region *r, phys_addr_t pa,
+		struct damon_ctx *ctx)
 {
 	struct damon_filter *f;
 	bool pass = true;
 
 	damon_for_each_filter(f, p) {
-		if (damon_pa_filter_match(f, folio, pa, ctx)) {
+		if (damon_pa_filter_match(f, folio, r, pa, ctx)) {
 			pass = f->allow;
 			break;
 		}
@@ -267,7 +294,7 @@ static unsigned int damon_pa_apply_probes(struct damon_ctx *ctx,
 					ctx->addr_unit);
 			folio = damon_get_folio(PHYS_PFN(pa));
 			damon_for_each_probe(p, ctx) {
-				if (damon_pa_filter_pass(folio, p, pa, ctx))
+				if (damon_pa_filter_pass(folio, p, r, pa, ctx))
 					r->probe_hits[i]++;
 				i++;
 			}
diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index 0381a19b6dd3..107e39993276 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -3180,7 +3180,7 @@ static ssize_t producer_state_store(struct kobject *kobj,
 {
 	struct damon_sysfs_producer *producer = container_of(kobj,
 			struct damon_sysfs_producer, kobj);
-	struct damon_report report;
+	struct damon_report report = {};
 	int err;
 
 	if (sysfs_streq(buf, "on")) {
@@ -3193,7 +3193,8 @@ static ssize_t producer_state_store(struct kobject *kobj,
 		if (producer->report_type != DAMON_REPORT_TYPE_USER_REPORT)
 			return -EINVAL;
 		report.type = DAMON_REPORT_TYPE_USER_REPORT;
-		report.addr_range = producer->addr_range;
+		report.addr_range.start = producer->addr_range.start;
+		report.addr_range.end = producer->addr_range.end;
 		err = damon_submit_report(&report);
 		if (err)
 			return err;
diff --git a/mm/damon/tests/core-kunit.h b/mm/damon/tests/core-kunit.h
index 69e1cf83c55b..ced32b2bd548 100644
--- a/mm/damon/tests/core-kunit.h
+++ b/mm/damon/tests/core-kunit.h
@@ -2563,8 +2563,8 @@ static void damon_test_report_queue(struct kunit *test)
 		.type = DAMON_REPORT_TYPE_USER_REPORT,
 		.addr_range = { .start = 0, .end = 1 },
 	};
-	struct damon_addr_range first = report.addr_range;
-	struct damon_addr_range *last = &report.addr_range;
+	struct damon_report_range first = report.addr_range;
+	struct damon_report_range *last = &report.addr_range;
 	unsigned long first_at, last_at;
 	unsigned int i;
 
@@ -2572,7 +2572,7 @@ static void damon_test_report_queue(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, damon_submit_report_to(&queue, &report),
 			-EINVAL);
 	KUNIT_EXPECT_FALSE(test, damon_report_exist_in(&queue, report.type,
-			&first, 0));
+			&first, 0, 0));
 
 	queue.reports = kunit_kzalloc(test,
 			4 * sizeof(*queue.reports), GFP_KERNEL);
@@ -2584,9 +2584,9 @@ static void damon_test_report_queue(struct kunit *test)
 	KUNIT_ASSERT_EQ(test, damon_submit_report_to(&queue, &report), 0);
 	first_at = report.jiffies;
 	KUNIT_EXPECT_TRUE(test, damon_report_exist_in(&queue, report.type,
-			&first, first_at));
+			&first, first_at, 0));
 	KUNIT_EXPECT_FALSE(test, damon_report_exist_in(&queue, report.type,
-			&first, first_at + 1));
+			&first, first_at + 1, 0));
 	for (i = 0; i < queue.size; i++) {
 		report.addr_range.start = 10 + i;
 		report.addr_range.end = 11 + i;
@@ -2595,9 +2595,9 @@ static void damon_test_report_queue(struct kunit *test)
 	}
 	last_at = report.jiffies;
 	KUNIT_EXPECT_FALSE(test, damon_report_exist_in(&queue, report.type,
-			&first, first_at));
+			&first, first_at, 0));
 	KUNIT_EXPECT_TRUE(test, damon_report_exist_in(&queue, report.type,
-			last, last_at));
+			last, last_at, 0));
 
 	atomic_set(&queue.lock, 1);
 	KUNIT_EXPECT_EQ(test, damon_submit_report_to(&queue, &report),
@@ -2605,6 +2605,50 @@ static void damon_test_report_queue(struct kunit *test)
 	atomic_set(&queue.lock, 0);
 }
 
+static void damon_test_report_queue_hw_sample(struct kunit *test)
+{
+	struct damon_report_queue queue = {};
+	struct damon_report hw = {
+		.type = DAMON_REPORT_TYPE_HW_SAMPLE,
+		.addr_range = { .start = 0x100000, .end = 0x101000 },
+		.producer_id = 7,
+	};
+	struct damon_report user = {
+		.type = DAMON_REPORT_TYPE_USER_REPORT,
+		.addr_range = { .start = 0x100000, .end = 0x101000 },
+		.producer_id = 9,
+	};
+	struct damon_report_range range = { .start = 0x100800, .end = 0x102000 };
+	struct damon_report_range cold = { .start = 0x200000, .end = 0x201000 };
+	unsigned long oldest = jiffies - HZ;
+	int i;
+
+	queue.reports = kunit_kzalloc(test,
+			4 * sizeof(*queue.reports), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, queue.reports);
+	for (i = 0; i < 4; i++)
+		seqcount_init(&queue.reports[i].seq);
+	queue.size = 4;
+
+	KUNIT_ASSERT_EQ(test, 0, damon_submit_report_to(&queue, &hw));
+	KUNIT_EXPECT_TRUE(test, damon_report_exist_in(&queue,
+			DAMON_REPORT_TYPE_HW_SAMPLE, &range, oldest, 0));
+	KUNIT_EXPECT_TRUE(test, damon_report_exist_in(&queue,
+			DAMON_REPORT_TYPE_HW_SAMPLE, &range, oldest, 7));
+	KUNIT_EXPECT_FALSE(test, damon_report_exist_in(&queue,
+			DAMON_REPORT_TYPE_HW_SAMPLE, &range, oldest, 8));
+	KUNIT_EXPECT_FALSE(test, damon_report_exist_in(&queue,
+			DAMON_REPORT_TYPE_HW_SAMPLE, &cold, oldest, 0));
+	KUNIT_EXPECT_FALSE(test, damon_report_exist_in(&queue,
+			DAMON_REPORT_TYPE_USER_REPORT, &range, oldest, 0));
+
+	KUNIT_ASSERT_EQ(test, 0, damon_submit_report_to(&queue, &user));
+	KUNIT_EXPECT_TRUE(test, damon_report_exist_in(&queue,
+			DAMON_REPORT_TYPE_USER_REPORT, &range, oldest, 9));
+	KUNIT_EXPECT_FALSE(test, damon_report_exist_in(&queue,
+			DAMON_REPORT_TYPE_USER_REPORT, &range, oldest, 7));
+}
+
 static struct kunit_case damon_test_cases[] = {
 	KUNIT_CASE(damon_test_target),
 	KUNIT_CASE(damon_test_regions),
@@ -2654,6 +2698,7 @@ static struct kunit_case damon_test_cases[] = {
 	KUNIT_CASE(damon_test_phys_addr),
 	KUNIT_CASE(damon_test_phys_addr_over_4g),
 	KUNIT_CASE(damon_test_report_queue),
+	KUNIT_CASE(damon_test_report_queue_hw_sample),
 	{},
 };
 
diff --git a/mm/damon/tests/paddr-kunit.h b/mm/damon/tests/paddr-kunit.h
index 0f17c819e141..2102212942bb 100644
--- a/mm/damon/tests/paddr-kunit.h
+++ b/mm/damon/tests/paddr-kunit.h
@@ -31,9 +31,36 @@ static void damon_test_pa_addr_over_4g(struct kunit *test)
 #endif
 }
 
+static void damon_test_pa_hw_sample_range(struct kunit *test)
+{
+	struct damon_region r = { .ar = { .start = 0x100, .end = 0x101 } };
+	struct damon_report_range range;
+
+	KUNIT_EXPECT_TRUE(test,
+			damon_pa_hw_sample_range(&r, SZ_4K, &range));
+	KUNIT_EXPECT_EQ(test, range.start, 0x100000ULL);
+	KUNIT_EXPECT_EQ(test, range.end, 0x101000ULL);
+
+#ifdef CONFIG_64BIT
+	r.ar.start = U64_MAX / SZ_4K + 1;
+	r.ar.end = r.ar.start + 1;
+	KUNIT_EXPECT_FALSE(test,
+			damon_pa_hw_sample_range(&r, SZ_4K, &range));
+
+	r.ar.start = 0x100;
+	r.ar.end = U64_MAX / SZ_4K + 1;
+	KUNIT_EXPECT_TRUE(test,
+			damon_pa_hw_sample_range(&r, SZ_4K, &range));
+	KUNIT_EXPECT_EQ(test, range.end, U64_MAX);
+#else
+	kunit_info(test, "overflow checks skipped: 32-bit\n");
+#endif
+}
+
 static struct kunit_case damon_paddr_test_cases[] = {
 	KUNIT_CASE(damon_test_pa_core_addr),
 	KUNIT_CASE(damon_test_pa_addr_over_4g),
+	KUNIT_CASE(damon_test_pa_hw_sample_range),
 	{},
 };
 
diff --git a/mm/damon/vaddr.c b/mm/damon/vaddr.c
index 426e10e2f148..02f4570ae02b 100644
--- a/mm/damon/vaddr.c
+++ b/mm/damon/vaddr.c
@@ -543,7 +543,7 @@ static bool damon_va_filter_match(struct damon_filter *filter,
 		struct damon_ctx *ctx)
 {
 	bool matched = false;
-	struct damon_addr_range addr_range;
+	struct damon_report_range addr_range;
 
 	switch (filter->type) {
 	case DAMON_FILTER_TYPE_PGIDLE_UNSET:
@@ -563,9 +563,11 @@ static bool damon_va_filter_match(struct damon_filter *filter,
 	case DAMON_FILTER_TYPE_REPORT_MADE:
 		addr_range.start = addr;
 		addr_range.end = addr_range.start + 1;
-		matched = damon_report_exist(filter->report_type, &addr_range,
+		matched = damon_report_exist_for_producer(filter->report_type,
+				&addr_range,
 				jiffies - usecs_to_jiffies(
-					ctx->attrs.sample_interval));
+					ctx->attrs.sample_interval),
+				filter->report_producer_id);
 		break;
 	default:
 		return damon_ops_filter_match(filter, folio);
