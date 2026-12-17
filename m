Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541216;
	b=ICmTU4XzAZpK5a/Ynj2ukE2byMo2DHJQujHGK0ks06/HyE5eO3xzuGbwt5P3VMQ5brma
	 kMg5OxLCeSPyrlEjP2Wcm+m/oyFjt4sV/ymIV8ZLEYqMZ9caHVQzax94CUwylEvIrikT6
	 tMRpzASHHflMf6bExnefgEIhO3OnB5yn9EBnQ+arfDOuUQKlrUTtBq7CgMw1czpkoGz6l
	 uWaW1qd5XlhfuCSyxVKTkD43hUPvQeDu9tZ51zK2SLMuRuNZzJVkeLb6VEIB4+W8uEMVi
	 d/qMtaadWylI3Ur95BOpHyD81oTsQZM4Xr09OYoPTSb7C0pLc1Jw4JOzXi2EMfy2d3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qxokySaI6oHczEmvIw1yXVvxqTD4H5QgYt8KWIx7hgc=;
	b=Acw456zXpndOOJLKfRnwIcsmh583jM7uFm5ZtWcVqZbAIBoF6yYGc3HIWWNc6cop0WHf
	 wJzX88dlAbG+3CrYrtflN2JElBZ7jGzMlIPQpp1mCjnvM7iY/nhPWzOoh9mGzZ6TiCdyF
	 tdfl9L+0AoBuwJ2ASE2mY90x4cqNGLrBcsN+TrTu8fmnCyGVAIMA0VD2WOiMUDXgZuPaX
	 84pCqrgKRdj8hyFbSny8ditDe3SlvCZBoe8RCFykFxDLyiVzJapU/2bUTE+guKUiyM752
	 26xCqPhJZ/DWWZZ3hc1wQ2UWYyKqeKmsHukyzQQKOTV1sRghavrVSkwInPoZ6Nj8Ogg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ybcizpEO;
	arc=none smtp.remote-ip=74.125.224.133
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4A8606A33C
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 21:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE4A8606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ybcizpEO
Received: by mail-yx2-f5.google.com with SMTP id 00721157ae682-8b7d067fa27so2221097b3.0
        for <damon@lists.linux.dev>; Thu, 17 Dec 2026 13:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541215; x=1798146015; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qxokySaI6oHczEmvIw1yXVvxqTD4H5QgYt8KWIx7hgc=;
        b=ybcizpEONnUtFh7vRkpGy2CdPk4ClyoYYSgs6vSIF0syQcHlhwdx3zCRnW5VUOMFoI
         bG+FPCHr/NF76gg2CCk4KNIXr2hoWMDIjc6v5CPE6iqtuqWrCrJSt6AARujFpPuVdDWH
         ZLfv9W1pgX42bXYSTNz2pwyKiqHnzRYTv7ze9tkPpgx0KnCC5W4U3bunNZk7iQKKEiGu
         QxMMSolaX9kJtSNlrluSwhnCmVkzBipcgAzanlnqoW6br7TjMMEGHyVlXOjOIFNq26P4
         3VGvhuvtM6maRix3ZF27fXs+lxGCi68IR3R6hlGgDxu1erG2Me9i7yFHe3z97WO8RjrU
         0HqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541215; x=1798146015;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qxokySaI6oHczEmvIw1yXVvxqTD4H5QgYt8KWIx7hgc=;
        b=hRupRy5exuB7ZhIsOsRma/4ySkKxR89VJkJqi1sRHc0J504eGNY81L+eNjMT5kbTFn
         SJ7ehpX0TYzhloxKOssvJQSCFd6S1U36wdMCPoWcT00GerkjyE1XIZhVAKAbN6bH92we
         vUk1tc1lPy2S1TKh6mccYak4ll/Molq+VqF9Bg35KpW1jTpxh4BJ6vJz7vxf68zwdAtf
         fNMliEfPrLJC1XfxuJyZt1g1b39ZCNNPZm0ctf7zwRhiBSesUv1EJKA5jz5hOv07JjmZ
         46OpmNNKQqoS1N7WZ+vlV7FbVAYvf38bvvsphSIKoD9V0fmirJKW8bSFgToB/vOqm7/T
         QEbg==
X-Gm-Message-State: AB4q+uFrY5sWJ0M9T74Qb/NljK6hIED1lzp5OI+E9iUfsY7JfX+OmGJD
	b3r+2esMq161vHfeyJZzTMFft/pIae51gxW7adg5CyG177G3HEjPnxY=
X-Gm-Gg: AZFdTZdN8Bgqmmp7qyhnLS8JQ5ZmflMS6TXe8q/TXMK8edkkNaiUWRB4m8zQZrcLf1U
	6HPHKpGdjswh39k6HwNKfRRrTE6M28U2rgSPOLgFg3saIl0O++jx3kIHqDLnd29GFxKq1Idj6La
	42OUWg9SpVOVHrgk9vPnwqCjaI6HgOoSplcnjImvNaWN8lIcBwTeSccCfhzMOZ+SmBEg9MHrYVX
	hX++JxASEfwbnsMKHDaSXBYAyHk1fJ0mj/ww7Dlar8LJuJGcH+Cwg2HtCkD9rHMtQweCuGcdT/d
	IJDzvNhkA0YMWzdNZPy1ZO5LBgPdrIBMyH5MABiOsg/DleZboECGFqzNBcxnoSgSfr7IbJAqlbD
	RP15nZc9C0kRbagN7EtcN+KCe7IZ/TPXUhI8VX1qZp9kdy1xfopRAd0n1UNINFybuJYR2v00lhE
	7Dycxa35qBuZlH/LNRR733oUwR6z7+PlscWL9mXVUFi9zOGEz6ug5bIxUc6oM5iNjOIblWOBWUj
	zOKXStFIjN3RlLRKShLX4jHHn7lwIJ8bp7jYRobPdBJNtgwdutMWv2mYjY8K6Z3DI+1QxT7BQ1m
	4oH8DMxESjQQp841ny2h3+GEUS3am8CmmtWqKmRQkcqG5eJyihInVbHpFqZZxW3yeRVzfhsP4g+
	29vLe1n4CxAWphfQZcuUzgtf46qsNyipDwkNT/U8=
X-Received: by 2002:a05:690c:c0c3:b0:8b4:f7fc:6352 with SMTP id 00721157ae682-8b7d8a2dd0amr12268057b3.69.1797541214847;
        Thu, 17 Dec 2026 13:00:14 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8430aaasm44253857b3.9.2026.12.17.13.00.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 13:00:14 -0800 (PST)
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
Subject: [RFC PATCH v5 4/6] mm/damon/sysfs: add producer_id and report_made filter_producer_id
Date: Thu, 17 Dec 2026 13:00:00 -0800
Message-ID: <20261217210002.42911-5-ravis.opensrc@gmail.com>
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

When multiple report producers share the global report queue, probes
filtering only on report_type cannot distinguish which producer emitted
a report, and recreating producer directories could reuse slot indices.

Assign a monotonic non-zero read-only producer_id to each sysfs
producer directory instance, tag submitted user reports with it, and
expose filter_producer_id on report_made probe filters (serialized
under damon_sysfs_lock, with 0 matching any producer).  Document both
attributes in sysfs-kernel-mm-damon.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 .../ABI/testing/sysfs-kernel-mm-damon         | 17 ++++++
 mm/damon/sysfs.c                              | 56 +++++++++++++++++++
 2 files changed, 73 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-kernel-mm-damon b/Documentation/ABI/testing/sysfs-kernel-mm-damon
index 125b615e32ec..5ac010e5d935 100644
--- a/Documentation/ABI/testing/sysfs-kernel-mm-damon
+++ b/Documentation/ABI/testing/sysfs-kernel-mm-damon
@@ -240,6 +240,16 @@ Description:	If 'report_made' is written to the 'type' file, writing to and
 		reading from this file sets and gets the 'report_type' of the
 		reports that this filter is working for.
 
+What:		/sys/kernel/mm/damon/admin/kdamonds/<K>/contexts/<C>/monitoring_attrs/probes/<P>/filters/<F>/filter_producer_id
+Date:		Dec 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	If 'report_made' is written to the 'type' file, writing a
+		non-zero integer selects only reports tagged with that
+		monotonic producer_id.  0 matches any producer of the
+		selected report type.  Only physical address ('paddr')
+		operations evaluate this field; virtual address operations
+		ignore it.
+
 What:		/sys/kernel/mm/damon/admin/kdamonds/<K>/contexts/<C>/targets/nr_targets
 Date:		Mar 2022
 Contact:	SJ Park <sj@kernel.org>
@@ -717,6 +727,13 @@ Description:	Writing a number 'N' to this file creates the number of
 		directories for controlling each DAMON report producers
 		named '0' to 'N-1' under the 'producers/' directory.
 
+What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/producer_id
+Date:		Dec 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	Read-only monotonic non-zero identifier assigned to this
+		producer directory instance.  Never reused when directories
+		are recreated.
+
 What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/report_type
 Date:		Nov 2026
 Contact:	SJ Park <sj@kernel.org>
diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index 246a01e831fb..a870c5e8fd6c 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -978,6 +978,7 @@ struct damon_sysfs_filter {
 	unsigned long range_min;
 	unsigned long range_max;
 	enum damon_report_type report_type;
+	u64 report_producer_id;
 };
 
 static struct damon_sysfs_filter *damon_sysfs_filter_alloc(void)
@@ -1235,6 +1236,38 @@ static ssize_t filter_report_type_store(struct kobject *kobj,
 	return ret;
 }
 
+static ssize_t filter_producer_id_show(struct kobject *kobj,
+				       struct kobj_attribute *attr, char *buf)
+{
+	struct damon_sysfs_filter *filter = container_of(kobj,
+			struct damon_sysfs_filter, kobj);
+	ssize_t len;
+
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	len = sysfs_emit(buf, "%llu\n", filter->report_producer_id);
+	mutex_unlock(&damon_sysfs_lock);
+	return len;
+}
+
+static ssize_t filter_producer_id_store(struct kobject *kobj,
+					struct kobj_attribute *attr,
+					const char *buf, size_t count)
+{
+	struct damon_sysfs_filter *filter = container_of(kobj,
+			struct damon_sysfs_filter, kobj);
+	u64 val;
+	int err = kstrtou64(buf, 0, &val);
+
+	if (err)
+		return err;
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	filter->report_producer_id = val;
+	mutex_unlock(&damon_sysfs_lock);
+	return count;
+}
+
 static void damon_sysfs_filter_release(struct kobject *kobj)
 {
 	struct damon_sysfs_filter *filter = container_of(kobj,
@@ -1265,6 +1298,9 @@ static struct kobj_attribute damon_sysfs_filter_max_attr =
 static struct kobj_attribute damon_sysfs_filter_filter_report_type_attr =
 		__ATTR_RW_MODE(filter_report_type, 0600);
 
+static struct kobj_attribute damon_sysfs_filter_filter_producer_id_attr =
+		__ATTR_RW_MODE(filter_producer_id, 0600);
+
 static struct attribute *damon_sysfs_filter_attrs[] = {
 	&damon_sysfs_filter_type_attr.attr,
 	&damon_sysfs_filter_matching_attr.attr,
@@ -1273,6 +1309,7 @@ static struct attribute *damon_sysfs_filter_attrs[] = {
 	&damon_sysfs_filter_min_attr.attr,
 	&damon_sysfs_filter_max_attr.attr,
 	&damon_sysfs_filter_filter_report_type_attr.attr,
+	&damon_sysfs_filter_filter_producer_id_attr.attr,
 	NULL,
 };
 ATTRIBUTE_GROUPS(damon_sysfs_filter);
@@ -2410,6 +2447,8 @@ static int damon_sysfs_set_filters(struct damon_probe *probe,
 			filter->range_max = sys_filter->range_max;
 		} else if (filter->type == DAMON_FILTER_TYPE_REPORT_MADE) {
 			filter->report_type = sys_filter->report_type;
+			filter->report_producer_id =
+				sys_filter->report_producer_id;
 		}
 		damon_add_filter(probe, filter);
 	}
@@ -3118,9 +3157,12 @@ struct damon_sysfs_producer {
 	struct kobject kobj;
 	enum damon_report_type report_type;
 	bool enabled;
+	u64 producer_id;
 	struct damon_addr_range addr_range;
 };
 
+static atomic64_t damon_sysfs_next_producer_id = ATOMIC64_INIT(0);
+
 static struct damon_sysfs_producer *damon_sysfs_producer_alloc(void)
 {
 	struct damon_sysfs_producer *producer;
@@ -3129,9 +3171,19 @@ static struct damon_sysfs_producer *damon_sysfs_producer_alloc(void)
 	if (!producer)
 		return NULL;
 	producer->report_type = DAMON_REPORT_TYPE_USER_REPORT;
+	producer->producer_id = atomic64_inc_return(&damon_sysfs_next_producer_id);
 	return producer;
 }
 
+static ssize_t producer_id_show(struct kobject *kobj,
+				struct kobj_attribute *attr, char *buf)
+{
+	struct damon_sysfs_producer *producer = container_of(kobj,
+			struct damon_sysfs_producer, kobj);
+
+	return sysfs_emit(buf, "%llu\n", producer->producer_id);
+}
+
 static ssize_t report_type_show(struct kobject *kobj,
 		struct kobj_attribute *attr, char *buf)
 {
@@ -3199,6 +3251,7 @@ static ssize_t producer_state_store(struct kobject *kobj,
 		if (producer->report_type != DAMON_REPORT_TYPE_USER_REPORT)
 			return -EINVAL;
 		report.type = DAMON_REPORT_TYPE_USER_REPORT;
+		report.producer_id = producer->producer_id;
 		report.addr_range = producer->addr_range;
 		err = damon_submit_report(&report);
 		if (err)
@@ -3254,6 +3307,8 @@ static void damon_sysfs_producer_release(struct kobject *kobj)
 	kfree(producer);
 }
 
+static struct kobj_attribute damon_sysfs_producer_id_attr =
+		__ATTR_RO_MODE(producer_id, 0400);
 static struct kobj_attribute damon_sysfs_producer_report_type_attr =
 		__ATTR_RW_MODE(report_type, 0600);
 static struct kobj_attribute damon_sysfs_producer_producer_state_type_attr =
@@ -3264,6 +3319,7 @@ static struct kobj_attribute damon_sysfs_producer_addr_end_type_attr =
 		__ATTR_RW_MODE(addr_end, 0600);
 
 static struct attribute *damon_sysfs_producer_attrs[] = {
+	&damon_sysfs_producer_id_attr.attr,
 	&damon_sysfs_producer_report_type_attr.attr,
 	&damon_sysfs_producer_producer_state_type_attr.attr,
 	&damon_sysfs_producer_addr_start_type_attr.attr,
-- 
2.54.0 (Apple Git-157)

