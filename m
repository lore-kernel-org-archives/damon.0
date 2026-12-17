Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541218;
	b=IkOg7RNBRXbUDssNaSb80JMn17IBftj4n1HSjgOpzb50z2XdoDTgjQ/MDWyPAoFAE+UM
	 EW8XOxfy7ixaAfRRu03TERI5YTvm5esVjhe4rGMMYz777UkPMhAsFKEsA/0Vf/Wj/aiiM
	 4BreXrhaiSU/7qq5wtjmk0PiamrL99KDJuqOlQz9rFNsjs4+X//eRjC3ZGBKlkaxv4s73
	 SkaBj9dHdXv33DMxr24FBegVG0ZqBr76CqszMc9eJf6LvoLLl4/zpn7NxbEWMRwtMLjOx
	 cxdooXB+cbnnmespxNEMXJZF7mWBVsFcI8k4vkn/c5uCbmwKvOONEwG2XtXiQ8NO9ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9xV8p41f3nCYuAgxWHObZixj0tWLf+a5R8zgIYrEGBw=;
	b=kko+YnGvY0ODvNV/7uTW/xMZFH9c9q4mgGV3E0rHlc/7TFpmyhEIHKSG8rwbl0JKBMOv
	 fkPzfGqPNJY7eDcqv5BZUI//vefBd+XIVBefmTleOepz5IZnLp/QU1jH+LIytsRuMoPx6
	 QR2QhZYx+0Ctv8m37/ZqId2vZ4vcbKZazozPiGqsUTDBM+w0yyS3VhebkyMOZ7xD17ADi
	 w8scwRUDKursJzXHNsvc4J/JjQjdfOlCZGQFdtLx/gN7LcpTIJPKRwzPV3kdtGs1NgVOJ
	 DkdTxkArdmvEKRuj4djqTHEfsf7IWwfvWkvL85Xx2JY9Bwxh0EySJXV6/oxd1Wx/m9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q99Pqs6+;
	arc=none smtp.remote-ip=74.125.224.137
Received: from mail-yx2-f9.google.com (mail-yx2-f9.google.com [74.125.224.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74944606A337
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 21:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74944606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q99Pqs6+
Received: by mail-yx2-f9.google.com with SMTP id 00721157ae682-8b507dc8215so1838197b3.1
        for <damon@lists.linux.dev>; Thu, 17 Dec 2026 13:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541217; x=1798146017; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9xV8p41f3nCYuAgxWHObZixj0tWLf+a5R8zgIYrEGBw=;
        b=Q99Pqs6+RNZMxPTSyEKWblkfpCZ45csyfX5Cjg5i6+UZQ+cdbnAFG7IJKQno0aKFQZ
         X2MfhtOL7zPIU3OY7/z7nn84FuopQZBcecHD2Zl8naCmGRAbzGIGVe+0phy46bKHdXe8
         rtNA1FWH5Xo5Z800+OZXQ3Dc/unGf0aG148QgYmSO4nD5ZSHlDnDjdjTZzfbslyPwnP/
         S6ZEgfbJUhY3Ifj0pe9abLJmKAsfQFAx+sVeycFBSEaDb++uBixH3uLkkX4CUCUomPvX
         0ELA2VD+0wBwqMjTtt0aKIg2s3qTjxP2zl6gZjd7j/dJYE+hJchiPxIWrDNwVsbqG9ke
         txUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541217; x=1798146017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9xV8p41f3nCYuAgxWHObZixj0tWLf+a5R8zgIYrEGBw=;
        b=ptpvWnGQOKWn/YvzUDADUQ9LpVBJEUyNrdnYm8DOOFLNxYhOyt2a7WVg2JtkK+opRr
         rbzESq0bohzADd4mtnUOcZpZcGV33nhjtOZVgEavq51YyKIR4dr8D2cSr9FK0C/u79sb
         mQTCe5u7UI4MKdt3/LrComSKlWK8qjcWa+9tsB5nDRQk5MHT97eKFpSOuc3+ec7bdHD8
         mIyzECEY7LEvB+5GuIEYkKKNMWBRfuPNGV8UfbNBCJcuyJ3aYZa3G9WE+/peOfPUpelS
         +UVqY7vPPTyUxbIW08xDZojSpFe5LPtZ2SVTGDtkDxTT04PI1wCMy3a5oXXcKhWFchmq
         dt8w==
X-Gm-Message-State: AB4q+uH8z97obxrNZONgdzEEQGKIRYvHFS0CFTAPQaD7sezaaoX1JTAp
	NLzrbQDd0qtBVsA1pw2JwC0+yqoiiuKGDbPnTcGACwkLGiE7CCVKRBQ=
X-Gm-Gg: AZFdTZfnw1C5jpcd4Si7FJ/eROiuCE8WerTEy0Mh1dRs+MCVue25/NFGN0RxP+1H1+n
	Mdoy5+VVEBIeBvMR7dJneJQIViZp3544rCEFKQ7CdBMxLmxsiJn38lMyU9ebqzrCbnI7cCWIfsP
	OPyF+fT5DyNovug0vhE9j3gbCN7HW0G3yErB4g5xSOyKwAb8JXiks2i780AQnDR2eqyKBOsxMTL
	A9ZnqPN3+oldXzt0i5LzgjxWFntZ+PpHzaOfuQEKtI+9xQ7hfh1e3Hw8q+ercu9P8rN938q7YpP
	cujFKbsn0Tpd23ByHACmj2w2N/cH7/Ok8ZR9iV4PhW06wwstyKlzAssFQqnli6rL/URBEBGQJZ5
	T4/rv7KT6uXPt+GtZV8SzHY5z7NuoVNOu646cq7nRkPOfO+3r/HOKHydPS8xEixLc/UDgqvdk9z
	XM+PrFYks2yolM4FrJQ45Ku1E4vus2kTVvQK1qU9+FQO6DpMl7zNUwlklDqgcqR8sB57ZS2RrYr
	hz+9k65IIwzmeJ6qWb+7kV8eNpQgTv7ro2BJ2TFZQEaE0V1/EnEQH8Go0rLPbpYo2jw8rP974zi
	0G9mCEk9I+cDRKdpmovFC1ROyioo4O9Vy7cxFYB95gqtgNsrY0BAXK58o1PLwpYM4y+3k4I9MmD
	sx7+L/ohPuXb8B16KY6mv3qN8Y2aqrSm1wzYUXIE=
X-Received: by 2002:a05:690e:134b:b0:680:a869:9b0a with SMTP id 956f58d0204a3-680bd5bd6e6mr1282261d50.94.1797541217316;
        Thu, 17 Dec 2026 13:00:17 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8430aaasm44253857b3.9.2026.12.17.13.00.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 13:00:16 -0800 (PST)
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
Subject: [RFC PATCH v5 5/6] mm/damon/sysfs: expose perf_event config and stats under producers
Date: Thu, 17 Dec 2026 13:00:01 -0800
Message-ID: <20261217210002.42911-6-ravis.opensrc@gmail.com>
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

To configure hardware-sampled perf producers through DAMON's existing
reports/producers/<P>/ hierarchy, userspace needs sysfs files for
staging perf_event_attr fields and inspecting runtime producer stats.

Add a perf_event/ subdirectory under each producer directory with
attributes mirroring struct damon_perf_producer_cfg and a read-only
stats file (serialized under damon_sysfs_lock, rejecting edits with
-EBUSY while the producer is enabled).  Manage subdirectory setup and
teardown with producer creation and removal, and document the
attributes in sysfs-kernel-mm-damon.

Co-developed-by: Akinobu Mita <akinobu.mita@gmail.com>
Signed-off-by: Akinobu Mita <akinobu.mita@gmail.com>
Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 .../ABI/testing/sysfs-kernel-mm-damon         |  24 ++
 mm/damon/sysfs.c                              | 254 +++++++++++++++++-
 2 files changed, 277 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-mm-damon b/Documentation/ABI/testing/sysfs-kernel-mm-damon
index 5ac010e5d935..41a335537852 100644
--- a/Documentation/ABI/testing/sysfs-kernel-mm-damon
+++ b/Documentation/ABI/testing/sysfs-kernel-mm-damon
@@ -747,6 +747,30 @@ Description:	A file for requesting actions including enablement and
 		disablement of the producer.  Refer to
 		Documentation/admin-guide/mm/damon/usage.rst for more details.
 
+What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/perf_event/{type,config,config1,config2,sample_period,freq,sample_freq,sample_phys_addr,precise_ip,wakeup_events,exclude_kernel,exclude_hv,single_instance}
+Date:		Dec 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	Perf event attributes staged for an 'hw_sample' report
+		producer.  Writable only while the producer is off (-EBUSY
+		otherwise).  Fields mirror struct perf_event_attr, plus
+		'single_instance' (1 to open one counter for a system-wide
+		PMU, 0 for per-online-CPU counters).  Leaving wakeup_events
+		at 0 arms with wakeup_events=1 and watermark=0 so Intel
+		PEBS delivers samples through the overflow handler.
+		Per-CPU mode covers CPUs online at arm time; newly onlined
+		CPUs require disarm and re-arm, while offlined CPUs drop out
+		of cpus_armed.  single_instance mode allocates per-possible-CPU
+		rings so PMU migration across CPUs does not drop samples.
+		Arming requires CONFIG_DAMON_PERF_SOURCE.
+
+What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/perf_event/stats
+Date:		Dec 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	Read-only summary of hardware sample producer submission,
+		missing-address (no_addr), unmapped-CPU (no_ring), ring
+		drop, high-water-mark, and live armed-CPU (cpus_armed)
+		counters.
+
 What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/addr_start
 Date:		Nov 2026
 Contact:	SJ Park <sj@kernel.org>
diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index a870c5e8fd6c..1c6f5981c086 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -3151,7 +3151,15 @@ static const struct kobj_type damon_sysfs_kdamonds_ktype = {
 	.default_groups = damon_sysfs_kdamonds_groups,
 };
 
-/* producer dir */
+/* producer perf_event dir */
+
+struct damon_sysfs_producer;
+
+struct damon_sysfs_perf_event {
+	struct kobject kobj;
+	struct damon_sysfs_producer *producer;
+	struct damon_perf_producer_cfg cfg;
+};
 
 struct damon_sysfs_producer {
 	struct kobject kobj;
@@ -3159,10 +3167,217 @@ struct damon_sysfs_producer {
 	bool enabled;
 	u64 producer_id;
 	struct damon_addr_range addr_range;
+	struct damon_perf_producer *perf;
+	struct damon_sysfs_perf_event *perf_event;
 };
 
 static atomic64_t damon_sysfs_next_producer_id = ATOMIC64_INIT(0);
 
+struct damon_sysfs_perf_event_attr {
+	struct kobj_attribute attr;
+	size_t offset;
+	bool is_u64;
+};
+
+static ssize_t perf_event_attr_show(struct kobject *kobj,
+				    struct kobj_attribute *attr, char *buf)
+{
+	struct damon_sysfs_perf_event *pe = container_of(kobj,
+			struct damon_sysfs_perf_event, kobj);
+	struct damon_sysfs_perf_event_attr *pattr = container_of(attr,
+			struct damon_sysfs_perf_event_attr, attr);
+	void *field = (char *)&pe->cfg + pattr->offset;
+	ssize_t len;
+
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	if (pattr->is_u64)
+		len = sysfs_emit(buf, "%llu\n", *(u64 *)field);
+	else
+		len = sysfs_emit(buf, "%u\n", *(u32 *)field);
+	mutex_unlock(&damon_sysfs_lock);
+	return len;
+}
+
+static ssize_t perf_event_attr_store(struct kobject *kobj,
+				     struct kobj_attribute *attr,
+				     const char *buf, size_t count)
+{
+	struct damon_sysfs_perf_event *pe = container_of(kobj,
+			struct damon_sysfs_perf_event, kobj);
+	struct damon_sysfs_perf_event_attr *pattr = container_of(attr,
+			struct damon_sysfs_perf_event_attr, attr);
+	void *field = (char *)&pe->cfg + pattr->offset;
+	int err;
+
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	if (pe->producer->enabled) {
+		mutex_unlock(&damon_sysfs_lock);
+		return -EBUSY;
+	}
+	if (pattr->is_u64)
+		err = kstrtou64(buf, 0, field);
+	else
+		err = kstrtou32(buf, 0, field);
+	mutex_unlock(&damon_sysfs_lock);
+	return err ? err : count;
+}
+
+static ssize_t stats_show(struct kobject *kobj, struct kobj_attribute *attr,
+			  char *buf)
+{
+	struct damon_sysfs_perf_event *pe = container_of(kobj,
+			struct damon_sysfs_perf_event, kobj);
+	struct damon_perf_producer_stats stats;
+
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	damon_perf_producer_get_stats(pe->producer->perf, &stats);
+	mutex_unlock(&damon_sysfs_lock);
+
+	return sysfs_emit(buf,
+			  "submit_ok=%ld submit_busy=%ld submit_inval=%ld no_addr=%ld no_ring=%ld\n"
+			  "ring_dropped=%lu ring_hwm_max=%lu cpus_armed=%d\n",
+			  stats.submit_ok, stats.submit_busy,
+			  stats.submit_inval, stats.no_addr, stats.no_ring,
+			  stats.ring_dropped, stats.ring_hwm_max,
+			  stats.cpus_armed);
+}
+
+static struct damon_sysfs_perf_event_attr damon_sysfs_perf_event_attrs[] = {
+	{
+		.attr = __ATTR(type, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, type),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(config, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, config),
+		.is_u64 = true,
+	},
+	{
+		.attr = __ATTR(config1, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, config1),
+		.is_u64 = true,
+	},
+	{
+		.attr = __ATTR(config2, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, config2),
+		.is_u64 = true,
+	},
+	{
+		.attr = __ATTR(sample_period, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg,
+				   sample_period),
+		.is_u64 = true,
+	},
+	{
+		.attr = __ATTR(freq, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, freq),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(sample_freq, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, sample_freq),
+		.is_u64 = true,
+	},
+	{
+		.attr = __ATTR(sample_phys_addr, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg,
+				   sample_phys_addr),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(precise_ip, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, precise_ip),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(wakeup_events, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg,
+				   wakeup_events),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(exclude_kernel, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg,
+				   exclude_kernel),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(exclude_hv, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, exclude_hv),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(single_instance, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg,
+				   single_instance),
+		.is_u64 = false,
+	},
+};
+
+static struct kobj_attribute damon_sysfs_perf_event_stats_attr =
+		__ATTR_RO_MODE(stats, 0400);
+
+static struct attribute *damon_sysfs_perf_event_group_attrs[] = {
+	&damon_sysfs_perf_event_attrs[0].attr.attr,
+	&damon_sysfs_perf_event_attrs[1].attr.attr,
+	&damon_sysfs_perf_event_attrs[2].attr.attr,
+	&damon_sysfs_perf_event_attrs[3].attr.attr,
+	&damon_sysfs_perf_event_attrs[4].attr.attr,
+	&damon_sysfs_perf_event_attrs[5].attr.attr,
+	&damon_sysfs_perf_event_attrs[6].attr.attr,
+	&damon_sysfs_perf_event_attrs[7].attr.attr,
+	&damon_sysfs_perf_event_attrs[8].attr.attr,
+	&damon_sysfs_perf_event_attrs[9].attr.attr,
+	&damon_sysfs_perf_event_attrs[10].attr.attr,
+	&damon_sysfs_perf_event_attrs[11].attr.attr,
+	&damon_sysfs_perf_event_attrs[12].attr.attr,
+	&damon_sysfs_perf_event_stats_attr.attr,
+	NULL,
+};
+ATTRIBUTE_GROUPS(damon_sysfs_perf_event_group);
+
+static void damon_sysfs_perf_event_release(struct kobject *kobj)
+{
+	kfree(container_of(kobj, struct damon_sysfs_perf_event, kobj));
+}
+
+static const struct kobj_type damon_sysfs_perf_event_ktype = {
+	.release = damon_sysfs_perf_event_release,
+	.sysfs_ops = &kobj_sysfs_ops,
+	.default_groups = damon_sysfs_perf_event_group_groups,
+};
+
+static struct damon_sysfs_perf_event *
+damon_sysfs_perf_event_alloc(struct damon_sysfs_producer *producer)
+{
+	struct damon_sysfs_perf_event *pe;
+
+	pe = kzalloc_obj(*pe);
+	if (!pe)
+		return NULL;
+	pe->producer = producer;
+	return pe;
+}
+
+/* producer dir */
+
 static struct damon_sysfs_producer *damon_sysfs_producer_alloc(void)
 {
 	struct damon_sysfs_producer *producer;
@@ -3175,6 +3390,34 @@ static struct damon_sysfs_producer *damon_sysfs_producer_alloc(void)
 	return producer;
 }
 
+static int damon_sysfs_producer_add_dirs(struct damon_sysfs_producer *producer)
+{
+	struct damon_sysfs_perf_event *pe;
+	int err;
+
+	pe = damon_sysfs_perf_event_alloc(producer);
+	if (!pe)
+		return -ENOMEM;
+
+	err = kobject_init_and_add(&pe->kobj, &damon_sysfs_perf_event_ktype,
+				   &producer->kobj, "perf_event");
+	if (err) {
+		kobject_put(&pe->kobj);
+		return err;
+	}
+	producer->perf_event = pe;
+	return 0;
+}
+
+static void damon_sysfs_producer_rm_dirs(struct damon_sysfs_producer *producer)
+{
+	if (!producer->perf_event)
+		return;
+	kobject_del(&producer->perf_event->kobj);
+	kobject_put(&producer->perf_event->kobj);
+	producer->perf_event = NULL;
+}
+
 static ssize_t producer_id_show(struct kobject *kobj,
 				struct kobj_attribute *attr, char *buf)
 {
@@ -3354,6 +3597,7 @@ static void damon_sysfs_producers_rm_dirs(
 	int i;
 
 	for (i = 0; i < producers->nr; i++) {
+		damon_sysfs_producer_rm_dirs(producers_arr[i]);
 		kobject_del(&producers_arr[i]->kobj);
 		kobject_put(&producers_arr[i]->kobj);
 	}
@@ -3394,6 +3638,14 @@ static int damon_sysfs_producers_add_dirs(
 			return err;
 		}
 
+		err = damon_sysfs_producer_add_dirs(producer);
+		if (err) {
+			kobject_del(&producer->kobj);
+			kobject_put(&producer->kobj);
+			damon_sysfs_producers_rm_dirs(producers);
+			return err;
+		}
+
 		producers_arr[i] = producer;
 		producers->nr++;
 	}
-- 
2.54.0 (Apple Git-157)

