Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541212;
	b=i6HY+zCzCEIkUPjZr4Wf96BE8CylK56ewP9knGkYY2idlKRlD/wElz+ghraM92y6MIK4
	 m761qw7agLwlye6Y6CMisZAnef2Nm3uoc3Cfm3rW0TwR8ExTdC8yQh4+2pufBnJUX1MwK
	 Hcdkt3VbnF4sHSOk2FBxEX8/5f3ppn+r7uneX4l3bGEH//pryeTPNdFMwVXVdklmDQ5jn
	 czm5RRmiB13+ioVAxmUvFMSoNeCaW4jy2jtq+e2pakOeEUThQMLk6wWFBtUUYQe5HIOgU
	 +YYBG+ocPsK+/ufDxOXOvS6DOofunteeB7rgBrJICu23nPlbYaivqTOZztCHdMKYHUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nFrBIZJaz1h3geQ/Uil3o1tQsmr2DZr0ELCeED6AubM=;
	b=QcVbECikCrGz6Dsua/CPjZwnCJ9n0gzt9HZd/M0hxZt4FNqmt5kFV27z3XMjuVkplpBE
	 r3zVrb9wcxBkwmZMe/msv7CyEzeFGfLANFBLKpxz6D3zFmwRil+ZO+U6gQfqVeOgdrQlu
	 DMyRy8CtM67ZY+x6q4AmoBR5FI70e+oVmmySCby9uGHBhp9ig0Hab75sKRrNrH/+o+OH2
	 UnZFrdBjQlTmBOQrGqeakf4Kwmghqs8mWLrZQRUlFZSp0T0FjVt694+Nko9U145mV0ryF
	 xQC3TaisrTPMiiMc9KSF9T4wCy/z8pD/BUpY4y4IiC8xzTiyiF0jHmNn7b1kwK+uQLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWtRRvzk;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FBBF606A33C
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 21:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FBBF606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWtRRvzk
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7d1c50fddso2590547b3.0
        for <damon@lists.linux.dev>; Thu, 17 Dec 2026 13:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541210; x=1798146010; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nFrBIZJaz1h3geQ/Uil3o1tQsmr2DZr0ELCeED6AubM=;
        b=GWtRRvzkfZkHpEePyjRzn9Z200ftDwLUuE5a59twmq1mJkD4XpGOwEY1MpdYJ4sZgQ
         6nHxyZSsI4KcMhuMc7Jjzi4POajzGCWAb2pbs3lFkSfIG1Wy01n4DlYCX3l/fju+ZiHJ
         A8Kt9Z1YVnFaaKzvJKb/jCa/A9uxuzB7s9nN19DIpyCJ4yazXXH+vn0Abc48apNbzD1I
         2R95xdHoo+z+ahzaD1SilCpFp4XwGaA1uTfGP9eGtVrCeQKqobAFwxODgPNaAImmNA0s
         rbUpqwXikK7phfdgXOks/aTbVGLi7WxveOIt7iUkxorhfi1G6S55/8srr2LTjctXWp7e
         YqIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541210; x=1798146010;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nFrBIZJaz1h3geQ/Uil3o1tQsmr2DZr0ELCeED6AubM=;
        b=O3/USZ6YmZsVVUUuNqiSOpbHV8sv1537IFviQshloXFz6sq7eak7+7U4IxQtU1IkYb
         Xv7yd4BWwTaFOre8g8VTRaj3TTyCxCSx8C03WBf1ytgWURkRkxDfZItIhPz9YIgQIqFZ
         WTmy6NeZK88i241oS+de+o4LgWMEjYxQkdQNo3HQIHNrZv+NnEQjkzKlE13BPuJiNs/c
         JSmlDO3xFwIYvTvQ7GXdf5uXYKoP1XArG5bTLEBgwrSzax5546WNgmgB5W4s0SoRj7AX
         NZe/h6igPYxKZzPuDWZEcn4vWfAH6bVbOZYFdObkNRCINiW1OWPHL99B+i2YcVZqsljs
         Pb6w==
X-Gm-Message-State: AB4q+uHquwE/C1+DCNSh5QnsLGR9ITw1K/uE75yCzxhvbqG+7xvFgjK0
	VmZvatkCGmC29g8y0yP4RN2S41PSSl5+JqNNMuWd9wR4Fc8UYoK/1YA=
X-Gm-Gg: AZFdTZcFIpIKwYmOBqj2kt8L9NJTlnQfpJO8B7WyBOU0sQPnIHh58r/vuE/Kv3onVK7
	+NZfqGS+qkBArfFjBIEY0asyBM+h85k7uUJfmHSFqcJf93Fs2ZTIhGDfRPNqrBJze4740T1w8ll
	gHVSft79ByofElICkyAPBJ7lQL0EtQHh6eAHL5DN48FFiOKCuGxYT4XSxbNwxGYEG36TngzwjUX
	iEPuZwrfY5AqeR+ov0Swx9BBESwuPJuIRmA9FmDPB1whBlm7OKAW8Flz+X1hjDHn1vvTeIU+BLG
	jNuRMqs6PBPrix/EBnxs1QKzKCBcko4IxnuXQnwle0GOOz/Fj+PGl+ZW4mQMjKcb8tVxAQAKbg7
	07CI4U/W5Oz4NNvckRHXfoe/MUINXB0gvvjUqJcgC8k5d+5+wj/CzrdupHMM5femozHdqe4FSKb
	x6gbAje4M4Pl6sU4p+J51NgIcPCpb5S6jG1TtwEB/NLt1rW9YMFQ9Aw2wJWVBaFH9lqqjHPVgyM
	VFmmVFrxTAqzT9cjsyNU7rdAfi/p/NzSMNA+fmVQt+AjcK7uKmvxema8Ex31X01iaeFlTSjL3Ih
	HuiFKc4hLZxD2vgSPARijnHQMZ9m2vSCiD8D/taY2HKTwA69QQf5eEOksjyTBBBKLIZkPQPWrIO
	W+0X8J2Mgx9FyX6rUZw==
X-Received: by 2002:a05:690c:c4e6:b0:8b7:31bd:5d80 with SMTP id 00721157ae682-8b7d89b96c3mr14569657b3.24.1797541210027;
        Thu, 17 Dec 2026 13:00:10 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8430aaasm44253857b3.9.2026.12.17.13.00.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 13:00:09 -0800 (PST)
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
Subject: [RFC PATCH v5 2/6] mm/damon: add hardware-sampled memory access reports
Date: Thu, 17 Dec 2026 12:59:58 -0800
Message-ID: <20261217210002.42911-3-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217210002.42911-1-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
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

The report queue currently supports user-supplied address ranges with no
way to tag reports by producer or match hardware-sampled physical byte
ranges against a whole DAMON region.

Add DAMON_REPORT_TYPE_HW_SAMPLE along with optional producer_id and
sample metadata (size, cpu, tid, is_write) on struct damon_report.  Add
damon_report_exist_for_producer() to match optional non-zero producer
IDs, and wire physical address report_made probes to pass
filter->report_producer_id and match hw_sample reports against the
region's physical byte range [r_start, r_end).

Zero-initialize new probe filters and user reports, keep existing
single-address user_report matching unchanged, and add a paddr KUnit
test covering non-unit addr_unit overlap, producer_id filtering, and
bidirectional hw_sample/user_report isolation.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 Documentation/mm/damon/design.rst |   5 ++
 include/linux/damon.h             |  26 +++++++-
 mm/damon/core.c                   |  40 ++++++++++--
 mm/damon/paddr.c                  |  44 ++++++++++---
 mm/damon/sysfs.c                  |   8 ++-
 mm/damon/tests/paddr-kunit.h      | 105 ++++++++++++++++++++++++++++++
 6 files changed, 211 insertions(+), 17 deletions(-)

diff --git a/Documentation/mm/damon/design.rst b/Documentation/mm/damon/design.rst
index 7c3fcd094d39..cd8f9808af40 100644
--- a/Documentation/mm/damon/design.rst
+++ b/Documentation/mm/damon/design.rst
@@ -468,6 +468,11 @@ Below report types are supported.
   address range of the memory to report for.  This type of report is not
   automatically generated and submitted to DAMON.  The user should manually
   generate and submit each report using the interface.
+- ``hw_sample``: Hardware-sampled memory access report.  Its range uses
+  physical byte addresses.  Producers can tag reports with a producer ID
+  and include access size, CPU, thread ID, and whether the access was a
+  store.  A physical address probe can match recent overlapping reports,
+  optionally restricted to a specific producer ID.
 
 The data attribute probe supports the reports.  The probes can be configured to
 hit for a given memory region if a specific type of valid reports that are
diff --git a/include/linux/damon.h b/include/linux/damon.h
index 93adff192b2a..fd439ef2de92 100644
--- a/include/linux/damon.h
+++ b/include/linux/damon.h
@@ -819,10 +819,12 @@ struct damon_intervals_goal {
  *
  * @DAMON_REPORT_TYPE_NONE:		Not a real report.
  * @DAMON_REPORT_TYPE_USER_REPORT:	User-generated report.
+ * @DAMON_REPORT_TYPE_HW_SAMPLE: Hardware-sampled memory access report.
  */
 enum damon_report_type {
 	DAMON_REPORT_TYPE_NONE,
 	DAMON_REPORT_TYPE_USER_REPORT,
+	DAMON_REPORT_TYPE_HW_SAMPLE,
 };
 
 /**
@@ -830,10 +832,20 @@ enum damon_report_type {
  *
  * @type:	Type of the report.
  * @addr_range:	The address range of the memory to report for.
+ * @size:	Access byte size when known (0 when unknown).
+ * @producer_id:	Monotonic producer identifier (0 when untagged).
+ * @cpu:	CPU of the sample (0 when unavailable).
+ * @tid:	Thread ID of the sample (0 when unavailable).
+ * @is_write:	True if the sample is known to describe a store.
  */
 struct damon_report {
 	enum damon_report_type type;
 	struct damon_addr_range addr_range;
+	unsigned long size;
+	u64 producer_id;
+	unsigned int cpu;
+	pid_t tid;
+	bool is_write;
 /* private: */
 	/* when this report is generated */
 	unsigned long jiffies;
@@ -895,8 +907,10 @@ enum damon_filter_type {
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
@@ -908,7 +922,10 @@ struct damon_filter {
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
@@ -1364,6 +1381,9 @@ int damon_submit_report(struct damon_report *report);
 bool damon_report_exist(enum damon_report_type report_type,
 		struct damon_addr_range *addr_range,
 		unsigned long jiffies_old);
+bool damon_report_exist_for_producer(enum damon_report_type report_type,
+		struct damon_addr_range *addr_range,
+		unsigned long jiffies_old, u64 producer_id);
 
 void damon_report_access(struct damon_access_report *report);
 #ifdef CONFIG_MMU
diff --git a/mm/damon/core.c b/mm/damon/core.c
index 911d7737c7b5..c458b88c1654 100644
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
@@ -2736,6 +2739,11 @@ int damon_submit_report(struct damon_report *report)
 	dst_report->type = report->type;
 	dst_report->addr_range = report->addr_range;
 	dst_report->jiffies = report->jiffies;
+	dst_report->size = report->size;
+	dst_report->producer_id = report->producer_id;
+	dst_report->cpu = report->cpu;
+	dst_report->tid = report->tid;
+	dst_report->is_write = report->is_write;
 	raw_write_seqcount_end(&dst_report->seq);
 	atomic_set_release(&queue->tail, (int)next_tail);
 	/* cmpxchg is known to be faster than xchg */
@@ -2744,16 +2752,18 @@ int damon_submit_report(struct damon_report *report)
 }
 
 /**
- * damon_report_exist() - Find if a report of a given condition exists.
+ * damon_report_exist_for_producer() - Find if a matching report exists.
  *
  * @report_type:	Type of the report.
  * @addr_range:		Address range of the report.
  * @jiffies_old:	Oldest jiffies to find the report for.
+ * @producer_id:	Producer ID to match, or 0 for any producer.
  *
- * Returns true if the report is found, false otherwise.
+ * Returns true if a matching report is found, false otherwise.
  */
-bool damon_report_exist(enum damon_report_type report_type,
-		struct damon_addr_range *addr_range, unsigned long jiffies_old)
+bool damon_report_exist_for_producer(enum damon_report_type report_type,
+		struct damon_addr_range *addr_range,
+		unsigned long jiffies_old, u64 producer_id)
 {
 	struct damon_report_queue *queue;
 	unsigned int idx, nr_read, seq;
@@ -2768,6 +2778,7 @@ bool damon_report_exist(enum damon_report_type report_type,
 		enum damon_report_type r_type;
 		struct damon_addr_range r_range;
 		unsigned long r_jiffies;
+		u64 r_producer_id;
 
 		if (idx)
 			idx--;
@@ -2779,6 +2790,7 @@ bool damon_report_exist(enum damon_report_type report_type,
 		r_type = queue->reports[idx].type;
 		r_range = queue->reports[idx].addr_range;
 		r_jiffies = queue->reports[idx].jiffies;
+		r_producer_id = queue->reports[idx].producer_id;
 		if (read_seqcount_retry(&queue->reports[idx].seq, seq))
 			continue;
 
@@ -2788,6 +2800,8 @@ bool damon_report_exist(enum damon_report_type report_type,
 			break;
 		if (r_type != report_type)
 			continue;
+		if (producer_id && r_producer_id != producer_id)
+			continue;
 		if (addr_range->end <= r_range.start ||
 				r_range.end <= addr_range->start)
 			continue;
@@ -2797,6 +2811,22 @@ bool damon_report_exist(enum damon_report_type report_type,
 	return found;
 }
 
+/**
+ * damon_report_exist() - Find if a report of a given condition exists.
+ *
+ * @report_type:	Type of the report.
+ * @addr_range:		Address range of the report.
+ * @jiffies_old:	Oldest jiffies to find the report for.
+ *
+ * Returns true if the report is found, false otherwise.
+ */
+bool damon_report_exist(enum damon_report_type report_type,
+		struct damon_addr_range *addr_range, unsigned long jiffies_old)
+{
+	return damon_report_exist_for_producer(report_type, addr_range,
+					       jiffies_old, 0);
+}
+
 /*
  * Reset the aggregated monitoring results ('nr_accesses' of each region).
  */
diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index b544665c6cfb..015f5b0d6f3b 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -199,7 +199,8 @@ static void damon_pa_prep_probes(struct damon_ctx *ctx, bool set_samples)
 }
 
 static bool damon_pa_filter_match(struct damon_filter *filter,
-		struct folio *folio, phys_addr_t pa, struct damon_ctx *ctx)
+				  struct folio *folio, struct damon_region *r,
+				  phys_addr_t pa, struct damon_ctx *ctx)
 {
 	bool matched = false;
 	struct damon_addr_range addr_range;
@@ -218,11 +219,37 @@ static bool damon_pa_filter_match(struct damon_filter *filter,
 			matched = damon_folio_young(folio) == false;
 		break;
 	case DAMON_FILTER_TYPE_REPORT_MADE:
-		addr_range.start = damon_pa_core_addr(pa, ctx->addr_unit);
-		addr_range.end = addr_range.start + 1;
-		matched = damon_report_exist(filter->report_type, &addr_range,
+		if (filter->report_type == DAMON_REPORT_TYPE_HW_SAMPLE) {
+			if (r) {
+				phys_addr_t r_start, r_end;
+
+				r_start = damon_phys_addr(r->ar.start,
+							  ctx->addr_unit);
+				r_end = damon_phys_addr(r->ar.end,
+							ctx->addr_unit);
+				if (r_start >= ULONG_MAX)
+					return !filter->matching;
+				addr_range.start = r_start;
+				addr_range.end = min_t(phys_addr_t, r_end,
+						       ULONG_MAX);
+				if (addr_range.end <= addr_range.start)
+					return !filter->matching;
+			} else {
+				if (pa >= ULONG_MAX)
+					return !filter->matching;
+				addr_range.start = pa;
+				addr_range.end = addr_range.start + 1;
+			}
+		} else {
+			addr_range.start = damon_pa_core_addr(pa,
+							      ctx->addr_unit);
+			addr_range.end = addr_range.start + 1;
+		}
+		matched = damon_report_exist_for_producer(filter->report_type,
+				&addr_range,
 				jiffies -
-				usecs_to_jiffies(ctx->attrs.sample_interval));
+				usecs_to_jiffies(ctx->attrs.sample_interval),
+				filter->report_producer_id);
 		break;
 	default:
 		return damon_ops_filter_match(filter, folio);
@@ -231,13 +258,14 @@ static bool damon_pa_filter_match(struct damon_filter *filter,
 }
 
 static bool damon_pa_filter_pass(struct folio *folio, struct damon_probe *p,
-		phys_addr_t pa, struct damon_ctx *ctx)
+				 struct damon_region *r, phys_addr_t pa,
+				 struct damon_ctx *ctx)
 {
 	struct damon_filter *f;
 	bool pass = true;
 
 	damon_for_each_filter(f, p) {
-		if (damon_pa_filter_match(f, folio, pa, ctx)) {
+		if (damon_pa_filter_match(f, folio, r, pa, ctx)) {
 			pass = f->allow;
 			break;
 		}
@@ -267,7 +295,7 @@ static unsigned int damon_pa_apply_probes(struct damon_ctx *ctx,
 					ctx->addr_unit);
 			folio = damon_get_folio(PHYS_PFN(pa));
 			damon_for_each_probe(p, ctx) {
-				if (damon_pa_filter_pass(folio, p, pa, ctx))
+				if (damon_pa_filter_pass(folio, p, r, pa, ctx))
 					r->probe_hits[i]++;
 				i++;
 			}
diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index 0381a19b6dd3..246a01e831fb 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -1191,6 +1191,10 @@ damon_sysfs_report_type_names[] = {
 		.type = DAMON_REPORT_TYPE_USER_REPORT,
 		.name = "user_report",
 	},
+	{
+		.type = DAMON_REPORT_TYPE_HW_SAMPLE,
+		.name = "hw_sample",
+	},
 };
 
 static ssize_t filter_report_type_show(struct kobject *kobj,
@@ -3158,6 +3162,8 @@ static ssize_t report_type_store(struct kobject *kobj,
 
 		type_name = &damon_sysfs_report_type_names[i];
 		if (sysfs_streq(buf, type_name->name)) {
+			if (type_name->type != DAMON_REPORT_TYPE_USER_REPORT)
+				break;
 			producer->report_type = type_name->type;
 			ret = count;
 			break;
@@ -3180,7 +3186,7 @@ static ssize_t producer_state_store(struct kobject *kobj,
 {
 	struct damon_sysfs_producer *producer = container_of(kobj,
 			struct damon_sysfs_producer, kobj);
-	struct damon_report report;
+	struct damon_report report = {};
 	int err;
 
 	if (sysfs_streq(buf, "on")) {
diff --git a/mm/damon/tests/paddr-kunit.h b/mm/damon/tests/paddr-kunit.h
index 0f17c819e141..6617f15ab751 100644
--- a/mm/damon/tests/paddr-kunit.h
+++ b/mm/damon/tests/paddr-kunit.h
@@ -31,9 +31,114 @@ static void damon_test_pa_addr_over_4g(struct kunit *test)
 #endif
 }
 
+static void damon_test_pa_hw_sample_filter(struct kunit *test)
+{
+	struct damon_ctx *ctx = damon_new_ctx();
+	struct damon_probe *probe;
+	struct damon_filter *filter;
+	struct damon_region hot_r = {
+		.ar = { .start = SZ_1M / SZ_4K, .end = SZ_2M / SZ_4K },
+	};
+	struct damon_region cold_r = {
+		.ar = { .start = SZ_2M / SZ_4K, .end = SZ_4M / SZ_4K },
+	};
+	struct damon_region iso_hw_r = {
+		.ar = {
+			.start = SZ_1M + SZ_128K,
+			.end = SZ_1M + SZ_128K + SZ_4K,
+		},
+	};
+	struct damon_region iso_user_r = {
+		.ar = { .start = SZ_8M, .end = SZ_8M + SZ_4K },
+	};
+	struct damon_report report = {
+		.type = DAMON_REPORT_TYPE_HW_SAMPLE,
+		.addr_range = {
+			.start = SZ_1M + SZ_128K,
+			.end = SZ_1M + SZ_128K + SZ_4K,
+		},
+		.size = SZ_4K,
+		.producer_id = 7,
+		.cpu = 1,
+		.tid = 42,
+		.is_write = true,
+	};
+	struct damon_report user_report = {
+		.type = DAMON_REPORT_TYPE_USER_REPORT,
+		.addr_range = { .start = SZ_8M, .end = SZ_8M + SZ_4K },
+		.producer_id = 9,
+	};
+
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+	ctx->addr_unit = SZ_4K;
+	ctx->attrs.sample_interval = 1000000;
+
+	probe = damon_new_probe();
+	KUNIT_ASSERT_NOT_NULL(test, probe);
+	filter = damon_new_filter(DAMON_FILTER_TYPE_REPORT_MADE, true, true);
+	KUNIT_ASSERT_NOT_NULL(test, filter);
+	filter->report_type = DAMON_REPORT_TYPE_HW_SAMPLE;
+	damon_add_filter(probe, filter);
+	damon_add_probe(ctx, probe);
+
+	KUNIT_ASSERT_EQ(test, damon_submit_report(&report), 0);
+	/* Region overlap matches even when sampling_addr points elsewhere. */
+	KUNIT_EXPECT_TRUE(test,
+			  damon_pa_filter_pass(NULL, probe, &hot_r, SZ_1M,
+					       ctx));
+	/* Matching producer_id passes; mismatched producer_id is rejected. */
+	filter->report_producer_id = 7;
+	KUNIT_EXPECT_TRUE(test,
+			  damon_pa_filter_pass(NULL, probe, &hot_r, SZ_1M,
+					       ctx));
+	filter->report_producer_id = 8;
+	KUNIT_EXPECT_FALSE(test,
+			   damon_pa_filter_pass(NULL, probe, &hot_r, SZ_1M,
+						ctx));
+	filter->report_producer_id = 0;
+	/* Unreported region is rejected. */
+	KUNIT_EXPECT_FALSE(test,
+			   damon_pa_filter_pass(NULL, probe, &cold_r, SZ_2M,
+						ctx));
+
+	/*
+	 * Pure report-type isolation: use addr_unit == 1 so both hw_sample
+	 * and user_report look up identical numerical ranges.
+	 */
+	ctx->addr_unit = 1;
+	KUNIT_EXPECT_TRUE(test,
+			  damon_pa_filter_pass(NULL, probe, &iso_hw_r,
+					       SZ_1M + SZ_128K, ctx));
+	filter->report_type = DAMON_REPORT_TYPE_USER_REPORT;
+	KUNIT_EXPECT_FALSE(test,
+			   damon_pa_filter_pass(NULL, probe, &iso_hw_r,
+						SZ_1M + SZ_128K, ctx));
+
+	KUNIT_ASSERT_EQ(test, damon_submit_report(&user_report), 0);
+	KUNIT_EXPECT_TRUE(test,
+			  damon_pa_filter_pass(NULL, probe, &iso_user_r,
+					       SZ_8M, ctx));
+	filter->report_producer_id = 9;
+	KUNIT_EXPECT_TRUE(test,
+			  damon_pa_filter_pass(NULL, probe, &iso_user_r,
+					       SZ_8M, ctx));
+	filter->report_producer_id = 10;
+	KUNIT_EXPECT_FALSE(test,
+			   damon_pa_filter_pass(NULL, probe, &iso_user_r,
+						SZ_8M, ctx));
+	filter->report_producer_id = 0;
+	filter->report_type = DAMON_REPORT_TYPE_HW_SAMPLE;
+	KUNIT_EXPECT_FALSE(test,
+			   damon_pa_filter_pass(NULL, probe, &iso_user_r,
+						SZ_8M, ctx));
+
+	damon_destroy_ctx(ctx);
+}
+
 static struct kunit_case damon_paddr_test_cases[] = {
 	KUNIT_CASE(damon_test_pa_core_addr),
 	KUNIT_CASE(damon_test_pa_addr_over_4g),
+	KUNIT_CASE(damon_test_pa_hw_sample_filter),
 	{},
 };
 
-- 
2.54.0 (Apple Git-157)

