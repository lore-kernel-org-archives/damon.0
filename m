Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541214;
	b=oA+BhGVTxfONqhz+YaZJhOh8K5n5ORWjwcE5eUCkHnJnSlxkKy+ocZI0JLHLe5mkmnuV
	 7uKz6z1QX4z1bbOuxYjY2/Q2nta7545oxD6hq6tpF5BG2BT4gnGbNjDQlXXZvy+mj0ljp
	 PTmuvJdrs6GOBZGfPCLfhYMRJfGaXMeiuFXfyu9ybjDmKZvYciVG/D5G4SJ8BEvsxHcmz
	 bH+XcL4MbNHa+cCr/4LcmBgGbz/Hk0G280hVRkwOG/5sl7MQpU4pXNFqD3Z6GlFiAtD3a
	 D2xatpm8iUiwfSTZj2JdhT6cIUUU7MhfiCKXqLNMlyiqH2ifG3IYmRgW9Va9ES8IedQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=upQFE3CKg2KofmWfm0zxFcWs/fH7t/6cpOJAElrbylo=;
	b=IecfgohixLcRCYNA4mPBmKWgJ7p5+L/CLCq6WKCQ5a4MbBscDhDcXF6C4CCI7fifgk5w
	 wtiR6iAnL+8ih8FdunWhRN/gLZiXBTZXAvNQ90dJ/1AVXM0EMllTFXSxSLK/V1baV7/Db
	 giWB9Py1E+XqeHkPYpr2j9sRQLBgWuZb8BNdQLrN0Ix2dVd+ppDW1kTSG6kD4cWYInIY5
	 uQ7IcG7aY3FnM9yxgO12AcDrS4dqzIdvkfm/y33PeFm/lUR2lEL4r/kAA9VO5Dsa1ck4Y
	 m2Yj0VPuGUUxhKQI1tz0W2fvH0P92NdpjTSXHt4k49HVe1f3zygzrOiqeIgbH2F1D2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j2deruIE;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F3D606A33B
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 21:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5F3D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j2deruIE
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b35e6f613dso2628627b3.1
        for <damon@lists.linux.dev>; Thu, 17 Dec 2026 13:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541213; x=1798146013; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=upQFE3CKg2KofmWfm0zxFcWs/fH7t/6cpOJAElrbylo=;
        b=j2deruIEEypNmTJJ4ndf/tI9VoOyfFWcycqau/XiN63DRKLeqQd2CjRVc4Inm9owbJ
         ODApPyRx7We896Z+7+o8UABs30+BThleRdj2P6lbmVSuu5X9bWfl+wFT1CVDb69DaWpv
         TQ9LR52oPa8JcsvvdLajIE6DW8KLv3Fu7p0eWdtXoonxivqEJXzPwgJubxYAozl2AtOQ
         GyLBWgOtuaX/K63Q9IW+0Y4Hfplz9a8XhT/E4gz6JyC7HdRZ//C50n5l87CJEaajhVS1
         C1rtW+ASsSyjqNLHPanVU3j+KQU5ikle1MZMx99PJQoSMG2mIJcIsFpNmRASpMUjoDFj
         +VgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541213; x=1798146013;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=upQFE3CKg2KofmWfm0zxFcWs/fH7t/6cpOJAElrbylo=;
        b=Fs+i1ymVjnEAzem6Bt2OAsCWqyIS3A9aCiSSic/he3US5lEDoNj72svqZkfHg0a+/S
         Id2UwvFO6YX6rdtdgmgFDcAuPynIZdZ4XyvMugN8qyzMf9NbTnxVZIK+Be+fBcfOwNaM
         mU2i4FCaPP0k8t3xHkL4ozpsewMUigJOYYD1aspjmBXFYiBEArTklRAnJ1Xf3Xo0XedQ
         CfwZwn5SEVcqAkgNMhfV0gZq7SKTxmb6U5FHYjkqRs16pe8kTrmYj08q63Fd+Wdks3qo
         C+4QjBfW17kX4FDTffkngnjND18AIlUH834HcAGsnmIx6Kuje+AR+Cj6/tjb+H+wFWo1
         B9ow==
X-Gm-Message-State: AB4q+uGlGWmDAwJDx1FTeeHYDM/eOZu1bG5QrmfQEPrcsktPOIpnC4lk
	M0p5p0A0xffp/8Or5vfreGklA4n9MDLBKDSwXRJlRKH6dVmS5KuMPbk=
X-Gm-Gg: AZFdTZejpxBm7ZstmmcaYdqE/TSQXUiGw6EJHWg0z0g6YYYGy6OXPNN7pdEQbJ5KoH7
	OLjitK1K7euCtD2yEyYf2273Y5LCrOnF/+0jWeFtMy52JuRDREb47JDli5cuLyJyvg/f6lhwrqR
	erxQ0vJmQBvAZoysjjbw/7aTX0NTARUigvW0xbtKpUvOvoGJpTjeMUkVtZBLmH/uoRPbR0rozMb
	+7lHR8ooiEys9mnfYo+bgLb/GBA7yy7AW2rVbrFp1lcLIUhnmnhrgI7NjRU1aF1Lvr9UOvonicr
	QOQ9sSvpkIPl5v+bYXE+e9umu22qeXvTernNc1H9PHrxabEC6GPbeKw8WMJlKfRoMPnGUctP/yZ
	4dBRb53QcVRp7XZtsS3PvP1A+aSOKGKiHMfOySUol6pWSwrniQr+t1SmVHHF48BdAP46VlwzxSq
	eJLeQCqa6eq4bRWRofct/Xs2iFIDEm7NrMy1ygF08pKSPW4nuT8AO3CjIp5GCrToRyu9MHYKy5A
	aZ0p3fVs5pWciehvKA3acDFWU04YxPXWY4ugvs6wZKsaSsLwA5z2oiaEMA15NEsk7iAObfFYMka
	b9DVxoXhGJ2XSdiXRYw6+xGWUSvjcWyHGaeIK86qzejuzzVT5g+C3tPDJjIN/kplMZabzzEM7bM
	81BMZqB1BbPj7xaRWd7ypl6pA0zdmeocnKJEEzTY=
X-Received: by 2002:a05:690c:2613:b0:8b4:e36f:4d55 with SMTP id 00721157ae682-8b7d86a7fb7mr15437997b3.4.1797541212727;
        Thu, 17 Dec 2026 13:00:12 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8430aaasm44253857b3.9.2026.12.17.13.00.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 13:00:12 -0800 (PST)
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
Subject: [RFC PATCH v5 3/6] mm/damon: add perf physical address sample producer
Date: Thu, 17 Dec 2026 12:59:59 -0800
Message-ID: <20261217210002.42911-4-ravis.opensrc@gmail.com>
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

Perf can supply physical addresses for sampled memory accesses directly
from hardware (such as AMD IBS) or by translating sampled linear
addresses (such as Intel PEBS).  Add a per-instance perf sample producer
that batches overflow samples in lock-free per-CPU SPSC rings and drains
them into damon_submit_report() tagged with a monotonic producer ID.
Each report carries a page-granular physical range [phys & PAGE_MASK,
phys & PAGE_MASK + PAGE_SIZE) with report.size = 0 to mark the
per-sample access width as unknown; consumers overlap-match on the
range.

Call perf_prepare_sample() in the overflow handler so derived fields
(PERF_SAMPLE_PHYS_ADDR, PERF_SAMPLE_DATA_SRC) are populated while
preserving PMU-supplied values.  Force wakeup_events >= 1 with
watermark = 0 so Intel PEBS does not qualify for default large-PEBS
batch drains that bypass the kernel overflow callback.

Validate physical-address mode, flags, sample_freq, sample_period, and
reject interruptless PMUs (PERF_PMU_CAP_NO_INTERRUPT) with -EOPNOTSUPP
before enabling.  Hold cpus_read_lock() while opening counters, allocate
rings for all possible CPUs in single_instance mode so PMU migration
stays lock-free in NMI context, track unmapped overflows via no_ring,
track live counters via cpus_armed, and roll back all counters if
any CPU open fails.

Co-developed-by: Akinobu Mita <akinobu.mita@gmail.com>
Signed-off-by: Akinobu Mita <akinobu.mita@gmail.com>
Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 include/linux/damon.h  |  85 +++++++++
 mm/damon/Kconfig       |   9 +
 mm/damon/Makefile      |   1 +
 mm/damon/perf_source.c | 408 +++++++++++++++++++++++++++++++++++++++++
 mm/damon/perf_source.h |  50 +++++
 5 files changed, 553 insertions(+)
 create mode 100644 mm/damon/perf_source.c
 create mode 100644 mm/damon/perf_source.h

diff --git a/include/linux/damon.h b/include/linux/damon.h
index fd439ef2de92..9d51a10c60b2 100644
--- a/include/linux/damon.h
+++ b/include/linux/damon.h
@@ -6,6 +6,7 @@
 #ifndef _DAMON_H_
 #define _DAMON_H_
 
+#include <linux/errno.h>
 #include <linux/math64.h>
 #include <linux/memcontrol.h>
 #include <linux/mutex.h>
@@ -500,6 +501,7 @@ struct damos_filter {
 };
 
 struct damon_ctx;
+struct damon_perf_producer;
 struct damos;
 
 /**
@@ -1274,6 +1276,89 @@ static inline unsigned long damon_sz_region(struct damon_region *r)
 
 #ifdef CONFIG_DAMON
 
+/**
+ * struct damon_perf_producer_cfg - perf_event_attr snapshot for a producer.
+ * @type:			perf_event_attr.type.
+ * @config:			perf_event_attr.config.
+ * @config1:			perf_event_attr.config1.
+ * @config2:			perf_event_attr.config2.
+ * @sample_period:		perf_event_attr.sample_period when @freq is 0.
+ * @sample_freq:		perf_event_attr.sample_freq when @freq is 1.
+ * @sample_phys_addr:		Set to 1 to request physical address samples.
+ * @freq:			Select @sample_freq (1) or @sample_period (0).
+ * @precise_ip:			perf_event_attr.precise_ip (0..3).
+ * @wakeup_events:		perf_event_attr.wakeup_events.
+ * @exclude_kernel:		perf_event_attr.exclude_kernel (0 or 1).
+ * @exclude_hv:			perf_event_attr.exclude_hv (0 or 1).
+ * @single_instance:		Open one counter for a system-wide PMU (0 or 1).
+ */
+struct damon_perf_producer_cfg {
+	u32 type;
+	u64 config;
+	u64 config1;
+	u64 config2;
+	u64 sample_period;
+	u64 sample_freq;
+	u32 sample_phys_addr;
+	u32 freq;
+	u32 precise_ip;
+	u32 wakeup_events;
+	u32 exclude_kernel;
+	u32 exclude_hv;
+	u32 single_instance;
+};
+
+/**
+ * struct damon_perf_producer_stats - Runtime counters for a perf producer.
+ * @submit_ok:		Reports accepted by damon_submit_report().
+ * @submit_busy:	Reports rejected with -EBUSY.
+ * @submit_inval:	Reports rejected with other errors.
+ * @no_addr:		Overflow samples without a usable physical address.
+ * @no_ring:		Overflow samples on a CPU without an allocated ring.
+ * @ring_dropped:	Samples dropped because a per-CPU ring was full.
+ * @ring_hwm_max:	Peak per-CPU ring occupancy.
+ * @cpus_armed:		Number of live (non-offlined) armed perf counters.
+ */
+struct damon_perf_producer_stats {
+	long submit_ok;
+	long submit_busy;
+	long submit_inval;
+	long no_addr;
+	long no_ring;
+	unsigned long ring_dropped;
+	unsigned long ring_hwm_max;
+	int cpus_armed;
+};
+
+#ifdef CONFIG_DAMON_PERF_SOURCE
+int damon_perf_producer_arm(struct damon_perf_producer **prod,
+			    const struct damon_perf_producer_cfg *cfg,
+			    u64 producer_id);
+void damon_perf_producer_disarm(struct damon_perf_producer **prod);
+void damon_perf_producer_get_stats(struct damon_perf_producer *prod,
+				   struct damon_perf_producer_stats *stats);
+#else
+static inline int
+damon_perf_producer_arm(struct damon_perf_producer **prod,
+			const struct damon_perf_producer_cfg *cfg,
+			u64 producer_id)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline void
+damon_perf_producer_disarm(struct damon_perf_producer **prod)
+{
+}
+
+static inline void
+damon_perf_producer_get_stats(struct damon_perf_producer *prod,
+			      struct damon_perf_producer_stats *stats)
+{
+	memset(stats, 0, sizeof(*stats));
+}
+#endif
+
 struct damon_prep *damon_new_prep(enum damon_prep_action action);
 void damon_add_prep(struct damon_probe *p, struct damon_prep *prep);
 
diff --git a/mm/damon/Kconfig b/mm/damon/Kconfig
index 819cc94accf5..2a9d4c0ede4d 100644
--- a/mm/damon/Kconfig
+++ b/mm/damon/Kconfig
@@ -153,4 +153,13 @@ config DAMON_ACMA
 	  min/max memory for the system and maximum memory pressure stall time
 	  ratio.
 
+config DAMON_PERF_SOURCE
+	bool "Perf hardware sample producer"
+	depends on DAMON && PERF_EVENTS
+	help
+	  This builds the perf-based hardware memory access sample producer
+	  for DAMON.  It collects physical memory access samples from
+	  configured perf events and submits them to the DAMON report queue
+	  for use with physical-address monitoring probes.
+
 endmenu
diff --git a/mm/damon/Makefile b/mm/damon/Makefile
index 22494754f41e..1abf6f2a5133 100644
--- a/mm/damon/Makefile
+++ b/mm/damon/Makefile
@@ -9,3 +9,4 @@ obj-$(CONFIG_DAMON_RECLAIM)	+= modules-common.o reclaim.o
 obj-$(CONFIG_DAMON_LRU_SORT)	+= modules-common.o lru_sort.o
 obj-$(CONFIG_DAMON_STAT)	+= modules-common.o stat.o
 obj-$(CONFIG_DAMON_ACMA)	+= modules-common.o acma.o
+obj-$(CONFIG_DAMON_PERF_SOURCE)	+= perf_source.o
diff --git a/mm/damon/perf_source.c b/mm/damon/perf_source.c
new file mode 100644
index 000000000000..774d642d7525
--- /dev/null
+++ b/mm/damon/perf_source.c
@@ -0,0 +1,408 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Collect physical memory access samples from perf for DAMON. */
+#define pr_fmt(fmt) "damon-perf-source: " fmt
+
+#include <linux/atomic.h>
+#include <linux/cpu.h>
+#include <linux/cpumask.h>
+#include <linux/damon.h>
+#include <linux/err.h>
+#include <linux/kernel.h>
+#include <linux/percpu.h>
+#include <linux/perf_event.h>
+#include <linux/slab.h>
+#include <linux/types.h>
+#include <linux/workqueue.h>
+
+#include "perf_source.h"
+
+static unsigned long dps_sample_addr(const struct perf_sample_data *data)
+{
+	if (!(data->sample_flags & PERF_SAMPLE_PHYS_ADDR) ||
+	    data->phys_addr > ULONG_MAX - PAGE_SIZE)
+		return 0;
+	return data->phys_addr;
+}
+
+static bool dps_sample_is_write(const struct perf_sample_data *data)
+{
+	return (data->sample_flags & PERF_SAMPLE_DATA_SRC) &&
+	       (data->data_src.mem_op & PERF_MEM_OP_STORE);
+}
+
+static void dps_perf_overflow(struct perf_event *event,
+			      struct perf_sample_data *data,
+			      struct pt_regs *regs)
+{
+	struct damon_perf_producer *p = event->overflow_handler_context;
+	struct dps_ring *r;
+	unsigned long phys;
+	unsigned int head, next, tail, used;
+
+	if (!p || !p->rings)
+		return;
+
+	/*
+	 * Populate derived sample fields such as PERF_SAMPLE_PHYS_ADDR (for
+	 * PMUs like Intel PEBS that provide linear addresses) and default
+	 * PERF_SAMPLE_DATA_SRC while preserving PMU-supplied values.
+	 */
+	perf_prepare_sample(data, event, regs);
+
+	phys = dps_sample_addr(data);
+	if (!phys) {
+		atomic_long_inc(&p->no_addr);
+		return;
+	}
+
+	r = p->rings[smp_processor_id()];
+	if (!r) {
+		atomic_long_inc(&p->no_ring);
+		return;
+	}
+	head = r->head;
+	next = (head + 1) % DPS_RING_SIZE;
+	/* Pairs with smp_store_release(&r->tail) in dps_drain_one_cpu(). */
+	tail = smp_load_acquire(&r->tail);
+	if (next == tail) {
+		WRITE_ONCE(r->dropped, r->dropped + 1);
+		return;
+	}
+	r->entries[head].is_write = dps_sample_is_write(data);
+	r->entries[head].phys_addr = phys;
+	r->entries[head].cpu = smp_processor_id();
+	/* Pairs with smp_load_acquire(&r->head) in dps_drain_one_cpu(). */
+	smp_store_release(&r->head, next);
+
+	used = (next - tail) % DPS_RING_SIZE;
+	if (used > r->hwm)
+		WRITE_ONCE(r->hwm, used);
+}
+
+static unsigned long dps_drain_one_cpu(struct damon_perf_producer *p, int cpu)
+{
+	struct dps_ring *r = p->rings[cpu];
+	unsigned int head, tail;
+	unsigned long drained = 0;
+
+	if (!r)
+		return 0;
+
+	/* Pairs with smp_store_release(&r->head) in dps_perf_overflow(). */
+	head = smp_load_acquire(&r->head);
+	tail = r->tail;
+
+	while (tail != head) {
+		unsigned long start = r->entries[tail].phys_addr & PAGE_MASK;
+		struct damon_report report = {
+			.type = DAMON_REPORT_TYPE_HW_SAMPLE,
+			.size = 0,
+			.producer_id = p->producer_id,
+			.addr_range = {
+				.start = start,
+				.end = start + PAGE_SIZE,
+			},
+			.cpu = r->entries[tail].cpu,
+			.is_write = r->entries[tail].is_write,
+		};
+		int rc = damon_submit_report(&report);
+
+		if (rc == 0)
+			atomic_long_inc(&p->submit_ok);
+		else if (rc == -EBUSY)
+			atomic_long_inc(&p->submit_busy);
+		else
+			atomic_long_inc(&p->submit_inval);
+
+		tail = (tail + 1) % DPS_RING_SIZE;
+		drained++;
+	}
+	/* Pairs with smp_load_acquire(&r->tail) in dps_perf_overflow(). */
+	smp_store_release(&r->tail, tail);
+	return drained;
+}
+
+static void dps_drain_work_fn(struct work_struct *work)
+{
+	struct damon_perf_producer *p =
+		container_of(to_delayed_work(work),
+			     struct damon_perf_producer, drain_work);
+	int cpu;
+
+	for_each_possible_cpu(cpu)
+		dps_drain_one_cpu(p, cpu);
+
+	if (READ_ONCE(p->armed))
+		schedule_delayed_work(&p->drain_work,
+				      msecs_to_jiffies(DPS_DRAIN_INTERVAL_MS));
+}
+
+static void dps_free_rings(struct damon_perf_producer *p)
+{
+	int cpu;
+
+	if (!p->rings)
+		return;
+	for_each_possible_cpu(cpu)
+		kfree(p->rings[cpu]);
+	kfree(p->rings);
+	p->rings = NULL;
+}
+
+static int dps_alloc_rings(struct damon_perf_producer *p)
+{
+	int cpu;
+
+	p->rings = kcalloc(nr_cpu_ids, sizeof(*p->rings), GFP_KERNEL);
+	if (!p->rings)
+		return -ENOMEM;
+
+	/*
+	 * For single_instance PMUs, allocate rings for all possible CPUs so
+	 * PMU context migration across CPUs never hits a NULL ring while
+	 * keeping each ring lock-free single-producer (the single event fires
+	 * on one CPU at a time).  For per-CPU mode, counters and rings cover
+	 * CPUs online at arm time; newly onlined CPUs require disarm/re-arm,
+	 * and any overflow on an unmapped CPU increments no_ring.
+	 */
+	for_each_possible_cpu(cpu) {
+		if (!p->single_instance && !p->events[cpu])
+			continue;
+		p->rings[cpu] = kzalloc_node(sizeof(*p->rings[cpu]),
+					     GFP_KERNEL, cpu_to_node(cpu));
+		if (!p->rings[cpu]) {
+			dps_free_rings(p);
+			return -ENOMEM;
+		}
+	}
+	return 0;
+}
+
+static void dps_release_events(struct damon_perf_producer *p)
+{
+	int cpu;
+
+	if (!p->events)
+		return;
+	for_each_possible_cpu(cpu) {
+		struct perf_event *e = p->events[cpu];
+
+		if (!e)
+			continue;
+		perf_event_disable(e);
+		perf_event_release_kernel(e);
+		p->events[cpu] = NULL;
+	}
+	kfree(p->events);
+	p->events = NULL;
+}
+
+static int dps_validate_cfg(const struct damon_perf_producer_cfg *cfg)
+{
+	if (cfg->sample_phys_addr != 1 || cfg->freq > 1 ||
+	    cfg->precise_ip > 3 || cfg->exclude_kernel > 1 ||
+	    cfg->exclude_hv > 1 || cfg->single_instance > 1)
+		return -EINVAL;
+	if (cfg->freq) {
+		if (!cfg->sample_freq ||
+		    cfg->sample_freq > sysctl_perf_event_sample_rate)
+			return -EINVAL;
+	} else {
+		if (cfg->sample_period < DPS_MIN_SAMPLE_PERIOD ||
+		    (cfg->sample_period & (1ULL << 63)))
+			return -EINVAL;
+	}
+	return 0;
+}
+
+static void dps_init_attr(struct perf_event_attr *attr,
+			  const struct damon_perf_producer_cfg *cfg)
+{
+	memset(attr, 0, sizeof(*attr));
+	attr->size = sizeof(*attr);
+	attr->type = cfg->type;
+	attr->config = cfg->config;
+	attr->config1 = cfg->config1;
+	attr->config2 = cfg->config2;
+	if (cfg->freq) {
+		attr->freq = 1;
+		attr->sample_freq = cfg->sample_freq;
+	} else {
+		attr->sample_period = cfg->sample_period;
+	}
+	attr->sample_type = PERF_SAMPLE_PHYS_ADDR | PERF_SAMPLE_DATA_SRC;
+	attr->precise_ip = cfg->precise_ip;
+	/*
+	 * Ensure wakeup_events >= 1 with watermark = 0 so Intel PEBS does not
+	 * enable PERF_X86_EVENT_LARGE_PEBS and bypass dps_perf_overflow() via
+	 * direct perf_event_output().
+	 */
+	attr->watermark = 0;
+	attr->wakeup_events = cfg->wakeup_events ? : 1;
+	attr->exclude_kernel = cfg->exclude_kernel;
+	attr->exclude_hv = cfg->exclude_hv;
+	attr->disabled = 1;
+}
+
+int damon_perf_producer_arm(struct damon_perf_producer **prod,
+			    const struct damon_perf_producer_cfg *cfg,
+			    u64 producer_id)
+{
+	struct perf_event_attr attr;
+	struct damon_perf_producer *p;
+	int cpu, armed = 0, err = 0;
+
+	if (*prod)
+		return -EBUSY;
+
+	err = dps_validate_cfg(cfg);
+	if (err)
+		return err;
+
+	p = kzalloc_obj(*p, GFP_KERNEL);
+	if (!p)
+		return -ENOMEM;
+
+	p->producer_id = producer_id;
+	p->single_instance = !!cfg->single_instance;
+	INIT_DELAYED_WORK(&p->drain_work, dps_drain_work_fn);
+
+	p->events = kcalloc(nr_cpu_ids, sizeof(*p->events), GFP_KERNEL);
+	if (!p->events) {
+		err = -ENOMEM;
+		goto err_free_p;
+	}
+
+	dps_init_attr(&attr, cfg);
+
+	cpus_read_lock();
+	if (p->single_instance) {
+		struct perf_event *e;
+
+		cpu = cpumask_first(cpu_online_mask);
+		if (cpu >= nr_cpu_ids) {
+			err = -ENODEV;
+		} else {
+			e = perf_event_create_kernel_counter(&attr, cpu, NULL,
+							     dps_perf_overflow,
+							     p);
+			if (IS_ERR(e)) {
+				err = PTR_ERR(e);
+			} else if (e->pmu->capabilities &
+				   PERF_PMU_CAP_NO_INTERRUPT) {
+				perf_event_release_kernel(e);
+				err = -EOPNOTSUPP;
+			} else {
+				p->single_cpu = (e->cpu >= 0 &&
+						 e->cpu < nr_cpu_ids) ?
+						e->cpu : cpu;
+				p->events[p->single_cpu] = e;
+				armed = 1;
+			}
+		}
+	} else {
+		for_each_online_cpu(cpu) {
+			struct perf_event *e;
+
+			e = perf_event_create_kernel_counter(&attr, cpu, NULL,
+							     dps_perf_overflow,
+							     p);
+			if (IS_ERR(e)) {
+				err = PTR_ERR(e);
+				break;
+			}
+			if (e->pmu->capabilities & PERF_PMU_CAP_NO_INTERRUPT) {
+				perf_event_release_kernel(e);
+				err = -EOPNOTSUPP;
+				break;
+			}
+			p->events[cpu] = e;
+			armed++;
+		}
+	}
+	if (!err && armed)
+		err = dps_alloc_rings(p);
+	if (!err && armed) {
+		WRITE_ONCE(p->armed, true);
+		for_each_possible_cpu(cpu) {
+			if (p->events[cpu])
+				perf_event_enable(p->events[cpu]);
+		}
+	}
+	cpus_read_unlock();
+
+	if (err || !armed) {
+		dps_release_events(p);
+		dps_free_rings(p);
+		err = err ? err : -ENODEV;
+		goto err_free_p;
+	}
+
+	schedule_delayed_work(&p->drain_work,
+			      msecs_to_jiffies(DPS_DRAIN_INTERVAL_MS));
+
+	*prod = p;
+	pr_debug("producer %llu armed on %d CPUs (type=%u config=0x%llx)\n",
+		 producer_id, armed, cfg->type, cfg->config);
+	return 0;
+
+err_free_p:
+	kfree(p);
+	return err;
+}
+
+void damon_perf_producer_disarm(struct damon_perf_producer **prod)
+{
+	struct damon_perf_producer *p = *prod;
+	int cpu;
+
+	if (!p)
+		return;
+	*prod = NULL;
+	WRITE_ONCE(p->armed, false);
+	dps_release_events(p);
+	cancel_delayed_work_sync(&p->drain_work);
+	if (p->rings) {
+		for_each_possible_cpu(cpu)
+			dps_drain_one_cpu(p, cpu);
+		dps_free_rings(p);
+	}
+	kfree(p);
+}
+
+void damon_perf_producer_get_stats(struct damon_perf_producer *prod,
+				   struct damon_perf_producer_stats *stats)
+{
+	int cpu;
+
+	memset(stats, 0, sizeof(*stats));
+	if (!prod)
+		return;
+	stats->submit_ok = atomic_long_read(&prod->submit_ok);
+	stats->submit_busy = atomic_long_read(&prod->submit_busy);
+	stats->submit_inval = atomic_long_read(&prod->submit_inval);
+	stats->no_addr = atomic_long_read(&prod->no_addr);
+	stats->no_ring = atomic_long_read(&prod->no_ring);
+	if (prod->events) {
+		for_each_possible_cpu(cpu) {
+			struct perf_event *e = prod->events[cpu];
+
+			if (e && READ_ONCE(e->state) >=
+			    PERF_EVENT_STATE_INACTIVE)
+				stats->cpus_armed++;
+		}
+	}
+	if (!prod->rings)
+		return;
+	for_each_possible_cpu(cpu) {
+		struct dps_ring *r = prod->rings[cpu];
+		unsigned int hwm;
+
+		if (!r)
+			continue;
+		hwm = READ_ONCE(r->hwm);
+		stats->ring_dropped += READ_ONCE(r->dropped);
+		if (hwm > stats->ring_hwm_max)
+			stats->ring_hwm_max = hwm;
+	}
+}
diff --git a/mm/damon/perf_source.h b/mm/damon/perf_source.h
new file mode 100644
index 000000000000..31f50508b191
--- /dev/null
+++ b/mm/damon/perf_source.h
@@ -0,0 +1,50 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/* Internal definitions for the DAMON perf sample producer. */
+#ifndef _DAMON_PERF_SOURCE_H
+#define _DAMON_PERF_SOURCE_H
+
+#include <linux/atomic.h>
+#include <linux/cpumask.h>
+#include <linux/damon.h>
+#include <linux/perf_event.h>
+#include <linux/types.h>
+#include <linux/workqueue.h>
+
+#define DPS_RING_SIZE		4096
+#define DPS_DRAIN_INTERVAL_MS	20
+#define DPS_MIN_SAMPLE_PERIOD	1000ULL
+
+struct dps_ring_entry {
+	phys_addr_t phys_addr;
+	unsigned int cpu;
+	bool is_write;
+};
+
+/*
+ * Per-CPU SPSC ring: NMI overflow is the single producer and drain_work is
+ * the single consumer.  head advances on produce and tail on drain.
+ */
+struct dps_ring {
+	struct dps_ring_entry entries[DPS_RING_SIZE];
+	unsigned int head;
+	unsigned int tail;
+	unsigned int hwm;
+	unsigned long dropped;
+};
+
+struct damon_perf_producer {
+	u64 producer_id;
+	struct perf_event **events;
+	struct dps_ring **rings;
+	struct delayed_work drain_work;
+	bool armed;
+	bool single_instance;
+	int single_cpu;
+	atomic_long_t submit_ok;
+	atomic_long_t submit_busy;
+	atomic_long_t submit_inval;
+	atomic_long_t no_addr;
+	atomic_long_t no_ring;
+};
+
+#endif /* _DAMON_PERF_SOURCE_H */
-- 
2.54.0 (Apple Git-157)

