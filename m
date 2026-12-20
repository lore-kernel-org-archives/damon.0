Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795466;
	b=pyKphFVEZmLc4HR39VqMLz/TeXmPWhhr/gV32vtnjxibM/R2K8Es1OGrkcrmxZiDgQsx
	 JXOhQEGpR7gLrkKQTe0VcmBh1CzXHokuM7TGjp8U33JVcEw/mYLpOVNPCcjzD0fXSaQh6
	 XJ9iuPO962oVTRKFyjiLx43kYPQJfD4UzfaWXuSnW9ykBEDH60d+HYvD7liFTBGZ8YPXH
	 FnldYd06OwH1mVv4hToYzPX6HdidiTl7jYnlaa8b4wVCkkcNjfA8eM2H15X9RiBmaNMPC
	 +A0pvf6fKOgfND2KNsQ0p43InrVGTJqwzHBX+Hu4EW7idTIeVz9Pi9imNFPwny7UrJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hnijPCAG3sCfhR8G3mq2Vc5mrVJZguD22fmiERrVXsU=;
	b=yAtUHmToMGEO+uUul9k4pQ1923B8qTALsUVtt4emNfd3KZnn6XdUXieZatXoDxWzX/Z3
	 3qbjYFXJEF7N0/Ha8Wgjd5tEZO7WJ88vNlmlqWyQiXlfcpK8+lLn84I/z2EWGauUmzoIQ
	 DF3TbYKtG20FdA1FqgXNipQKwBAt5dbHve7pp0kqaLnu/sVvAEdf2wetyFmz2XI/OeVfF
	 d1RxOtFTf7Wl7Hs1WryaF6bA8Tx7PpiR46DQxnZ89BPZu8nnmoNZGW6p8XcT+EeolT4yv
	 zLmF26n4EAK00vLqRqjCFDhzkjc3kTfnIvGt6nh1vjiG37lWQoumKCylRGMGYSwYKZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIYxQwUi;
	arc=none smtp.remote-ip=74.125.224.138
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2FDE606A332
	for <damon@lists.linux.dev>; Sun, 20 Dec 2026 19:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2FDE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIYxQwUi
Received: by mail-yx2-f10.google.com with SMTP id 956f58d0204a3-679b4ca950fso848838d50.1
        for <damon@lists.linux.dev>; Sun, 20 Dec 2026 11:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795465; x=1798400265; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hnijPCAG3sCfhR8G3mq2Vc5mrVJZguD22fmiERrVXsU=;
        b=QIYxQwUiZCIG/zpDm0kHPnmYqO6KIwH/GrrlOPThIgcUygV603DkR3fUjzmBmfyiw8
         uQJxNIdiy+Kdra2YbQBWfetTRL1VplhQDm5oR69SQdEokYt8lFPImw8ylkpCNMBziCP5
         tBA09lgxoVnvaf1k2xNVQx5gMau9NSYdAXhKk5v9OZi/zRlbtOpXNOqorRHc4CLCCvbT
         AoxgSbmZQMm4tx4EZ2BdcIiKvp9FsbWipX+oYNTv+YZtBRj+GSwXp3txpovpBY8vozwh
         kcOtpV0TLAwvpsBOeOoG/zu0HhfVYlOy7Qb++jjE8zUmR5NaoKF1GZ+GBWZprmV3wTOh
         RfJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795465; x=1798400265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hnijPCAG3sCfhR8G3mq2Vc5mrVJZguD22fmiERrVXsU=;
        b=knj5HXIoZCbKhFP3uAxujtsdzXigEEyYkE+eHSyN0tC+rFHENqDrQx+GaEMuxzn5R/
         Hy/niwdV9MvKSAjE4Ks9nRMdlWrN+MdNYrWfcPrcq5aJzT42Y/tFgsiFlFcGNpmYUYf4
         IF+g7Ja6PVQjmttPvoPE165qHFNa7PPCVMBShmzd2jXpuw92cT9YVn6LfJmafWDdlFk5
         SFFKabTFoJbGTD5qDU0uSw2SQR5aiazW9ZcIc+Pew52XOXpoqVBSxIk95caIhIwl/rnb
         fvN8Zx5lSdsEVr9yfQW76ELm1dRMWQNU61zl19FlZ1lopQ/iVNdRJ9NsLZtad4HOwZDt
         SJFg==
X-Gm-Message-State: AB4q+uGzJTODdUviWvJTwkmL/n19CX1fYTeM7i6fI1uF0LlB/V3XgFYk
	fWY2ga4ebdVXMdH1ri287MVgPGvKOtgMJrq88kHmMc1cGI2MeUttqfw=
X-Gm-Gg: AZFdTZcYApN3tEd1/LOzDoD96G82RGnZeYBuMtJ1G5mzDpx3SKdVSWLEorzyQhRzX8Z
	Ond896xk1WwwTcVbxnIuFP2BMZKW4ruvM6rS1zmlSmoGePu1NDLpKIz3ckHOxWjRRqlVZSYFblh
	ifD0FOOHDkMVIrHKvmj/s8EihVfMXSD9dCpwvpZP1rLN6+eTJAdtpLbkxovcdcPIq2G2SEBRfaW
	cLayyeZJtGdE9An2KBcUgf956+ISuBNd8RFapOXFygIsMrfMMdIUh8GbSVVpICtqNK+FJouw8Fv
	5i4lDoibPjFwh7iLfmBbKh2dbAktqr+SCHPq2VJ/USdG/7T2CXoEwtIniW8WivgkjUdH2ECNluZ
	5QpDG7pesALymdOUzXcZjY88RWSqr4ngSAFKarBoJh+T18xh7UMKWG3QV77gkyx9+5eZYHKvK2D
	IoCdku+GTyVvIe0PbS0AiT7sWhNp2Ob2cmkhsk0RX/dm8gL3solBd6sGDX6cXSjOaX9CWmH3ijD
	RnqR/i/TfFPxXqOP+44BDh2aYCFOGPQL7l8Fd6F5IcYVDQ2TxDULLjh84hvW4SDCR5mjjWRw3pO
	5VbbJ5Kdi8TChnvkXiCNO5BuMLv7p49dFIBjkP5XeIDpWX8FdbCRaLR2+Dfy81dlyHYBxDfH5iy
	RFbvxQvK2MFdk/kV83g==
X-Received: by 2002:a05:690e:1407:b0:67e:98f7:209 with SMTP id 956f58d0204a3-681d9edb726mr1421417d50.39.1797795464927;
        Sun, 20 Dec 2026 11:37:44 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm1933359d50.13.2026.12.20.11.37.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:44 -0800 (PST)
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
Subject: [RFC PATCH v6 3/9] perf/core: add a kernel counter for physical address sampling
Date: Sun, 20 Dec 2026 11:37:27 -0800
Message-ID: <20261220193733.65292-4-ravis.opensrc@gmail.com>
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

Userspace normally opens perf events with
perf_event_open(). That path checks permissions
and validates the event attributes.

A kernel consumer may instead receive numeric
attributes through sysfs and create events in
the kernel. It must not bypass those checks.

Add a per-CPU counter helper that:
- checks open, kernel and CPU profiling permissions
- rejects trace probes and unsupported PMUs
- accepts only a disabled PHYS_ADDR sampler
- allows type, config, period or frequency,
  precise_ip, wakeup_events of at least one,
  exclude_kernel/hv
- passes config1/config2 to the PMU as-is,
  without validating their PMU-specific values
- on the software PMU, accepts page faults only
- resolves hybrid extended types, consults PMU filters,
  and returns -ENOENT when the PMU filter rejects the CPU

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 include/linux/perf_event.h |   4 +
 kernel/events/core.c       | 171 ++++++++++++++++++++++++++++++++++---
 2 files changed, 164 insertions(+), 11 deletions(-)

diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index b52348eca6ef..5be012358709 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -1255,6 +1255,10 @@ perf_event_create_kernel_counter(struct perf_event_attr *attr,
 				 perf_overflow_handler_t callback,
 				 void *context);
 
+extern struct perf_event *
+perf_event_create_kernel_phys_counter(struct perf_event_attr *attr, int cpu,
+				perf_overflow_handler_t callback, void *context);
+
 extern void perf_pmu_migrate_context(struct pmu *pmu,
 				     int src_cpu, int dst_cpu);
 extern int perf_event_read_local(struct perf_event *event, u64 *value,
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 5170f67d8aa3..cc0b0fa35fcc 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -11851,20 +11851,16 @@ static void perf_event_free_filter(struct perf_event *event)
 	ftrace_profile_free_filter(event);
 }
 
-/*
- * returns true if the event is a tracepoint, or a kprobe/upprobe created
- * with perf_event_open()
- */
-static inline bool perf_event_is_tracing(struct perf_event *event)
+static inline bool perf_pmu_is_tracing(struct pmu *pmu)
 {
-	if (event->pmu == &perf_tracepoint)
+	if (pmu == &perf_tracepoint)
 		return true;
 #ifdef CONFIG_KPROBE_EVENTS
-	if (event->pmu == &perf_kprobe)
+	if (pmu == &perf_kprobe)
 		return true;
 #endif
 #ifdef CONFIG_UPROBE_EVENTS
-	if (event->pmu == &perf_uprobe)
+	if (pmu == &perf_uprobe)
 		return true;
 #endif
 	return false;
@@ -11879,7 +11875,7 @@ static int __perf_event_set_bpf_prog(struct perf_event *event,
 	if (event->state <= PERF_EVENT_STATE_REVOKED)
 		return -ENODEV;
 
-	if (!perf_event_is_tracing(event))
+	if (!perf_pmu_is_tracing(event->pmu))
 		return perf_event_set_bpf_handler(event, prog, bpf_cookie);
 
 	is_kprobe = event->tp_event->flags & TRACE_EVENT_FL_KPROBE;
@@ -11945,7 +11941,7 @@ void perf_event_free_bpf_prog(struct perf_event *event)
 	if (!event->prog)
 		return;
 
-	if (!perf_event_is_tracing(event)) {
+	if (!perf_pmu_is_tracing(event->pmu)) {
 		perf_event_free_bpf_handler(event);
 		return;
 	}
@@ -12405,7 +12401,7 @@ static int perf_event_set_filter(struct perf_event *event, void __user *arg)
 		return PTR_ERR(filter_str);
 
 #ifdef CONFIG_EVENT_TRACING
-	if (perf_event_is_tracing(event)) {
+	if (perf_pmu_is_tracing(event->pmu)) {
 		ret = perf_allow_kernel();
 		if (!ret) {
 			struct perf_event_context *ctx = event->ctx;
@@ -14616,6 +14612,159 @@ perf_event_create_kernel_counter(struct perf_event_attr *attr, int cpu,
 }
 EXPORT_SYMBOL_GPL(perf_event_create_kernel_counter);
 
+static bool perf_phys_pmu_supported(struct pmu *pmu, u64 config)
+{
+	if (pmu == &perf_swevent &&
+		config != PERF_COUNT_SW_PAGE_FAULTS &&
+		config != PERF_COUNT_SW_PAGE_FAULTS_MIN &&
+		config != PERF_COUNT_SW_PAGE_FAULTS_MAJ)
+		return false;
+	if (pmu->type == PERF_TYPE_BREAKPOINT)
+		return false;
+	/*
+	 * perf_pmu_is_tracing() lives under CONFIG_EVENT_TRACING;
+	 * reject trace probes by type/name so the check also
+	 * holds without it.
+	 */
+	if (pmu->type == PERF_TYPE_TRACEPOINT ||
+	    (pmu->name && (!strcmp(pmu->name, "kprobe") ||
+			   !strcmp(pmu->name, "uprobe"))))
+		return false;
+	return pmu != &perf_cpu_clock && pmu != &perf_task_clock &&
+		!pmu->setup_aux &&
+		!(pmu->capabilities & (PERF_PMU_CAP_NO_INTERRUPT |
+				PERF_PMU_CAP_ITRACE));
+}
+
+/*
+ * Disabled PHYS_ADDR sampler only, wakeup_events >= 1 (zero
+ * can route precise samples to a nonexistent ring), and only
+ * exclude_kernel/hv among exclude flags.  config, config1
+ * and config2 are passed unchecked; reject other fields
+ * perf_event_alloc() would trust.
+ */
+static bool perf_phys_attr_valid(struct perf_event_attr *attr)
+{
+	static_assert(sizeof(*attr) == PERF_ATTR_SIZE_VER10,
+			"update whitelist for new perf_event_attr fields");
+	if (attr->size != sizeof(*attr) || !attr->disabled ||
+		attr->sample_type != PERF_SAMPLE_PHYS_ADDR ||
+		!attr->sample_period || !attr->wakeup_events ||
+		(!attr->freq && (attr->sample_period & (1ULL << 63))))
+		return false;
+	if (attr->freq &&
+		attr->sample_freq > sysctl_perf_event_sample_rate)
+		return false;
+
+	return !attr->read_format && !attr->inherit && !attr->pinned &&
+		!attr->exclusive && !attr->exclude_user &&
+		!attr->exclude_idle && !attr->mmap && !attr->comm &&
+		!attr->inherit_stat && !attr->enable_on_exec &&
+		!attr->task && !attr->watermark && !attr->mmap_data &&
+		!attr->sample_id_all && !attr->exclude_host &&
+		!attr->exclude_guest && !attr->exclude_callchain_kernel &&
+		!attr->exclude_callchain_user && !attr->mmap2 &&
+		!attr->comm_exec && !attr->use_clockid &&
+		!attr->context_switch && !attr->write_backward &&
+		!attr->namespaces && !attr->ksymbol && !attr->bpf_event &&
+		!attr->aux_output && !attr->cgroup && !attr->text_poke &&
+		!attr->build_id && !attr->inherit_thread &&
+		!attr->remove_on_exec && !attr->sigtrap &&
+		!attr->defer_callchain && !attr->defer_output &&
+		!attr->__reserved_1 && !attr->bp_type &&
+		!attr->branch_sample_type && !attr->sample_regs_user &&
+		!attr->sample_stack_user && !attr->clockid &&
+		!attr->sample_regs_intr && !attr->aux_watermark &&
+		!attr->sample_max_stack && !attr->aux_sample_size &&
+		!attr->aux_action && !attr->sig_data && !attr->config3 &&
+		!attr->config4 && !attr->sample_simd_regs_enabled &&
+		!attr->sample_simd_pred_reg_qwords &&
+		!attr->sample_simd_vec_reg_qwords && !attr->__reserved_2 &&
+		!attr->__reserved_4 && !attr->sample_simd_pred_reg_intr &&
+		!attr->sample_simd_pred_reg_user &&
+		!attr->sample_simd_vec_reg_intr &&
+		!attr->sample_simd_vec_reg_user;
+}
+
+/*
+ * Open a disabled per-CPU PHYS_ADDR sampler for userspace;
+ * trace/AUX and non-fault software events are rejected.
+ */
+struct perf_event *
+perf_event_create_kernel_phys_counter(struct perf_event_attr *attr, int cpu,
+				perf_overflow_handler_t callback,
+				void *context)
+{
+	struct perf_event *event;
+	struct pmu *pmu;
+	bool extended_type = false;
+	u32 type;
+	int err;
+
+	if (!attr || !callback || (unsigned int)cpu >= nr_cpu_ids ||
+		!perf_phys_attr_valid(attr))
+		return ERR_PTR(-EINVAL);
+
+	err = security_perf_event_open(PERF_SECURITY_OPEN);
+	if (!err)
+		err = perf_allow_kernel();
+	if (!err)
+		err = perf_allow_cpu();
+	if (err)
+		return ERR_PTR(err);
+
+	type = attr->type;
+	if (type == PERF_TYPE_HARDWARE || type == PERF_TYPE_HW_CACHE) {
+		type = attr->config >> PERF_PMU_TYPE_SHIFT;
+		if (!type)
+			type = PERF_TYPE_RAW;
+		else
+			extended_type = true;
+	}
+
+	guard(srcu)(&pmus_srcu);
+	scoped_guard (rcu)
+		pmu = idr_find(&pmu_idr, type);
+	if ((extended_type || type >= PERF_TYPE_MAX) && !pmu)
+		return ERR_PTR(-ENOENT);
+	if (pmu && !perf_phys_pmu_supported(pmu, attr->config))
+		return ERR_PTR(-EOPNOTSUPP);
+	/*
+	 * An explicitly selected PMU, by type or by the extended type
+	 * encoded in config for a hybrid PMU, must not be armed on a
+	 * CPU its filter rejects: perf would create the event but
+	 * never schedule it there.
+	 */
+	if (pmu && (attr->type == type || extended_type) &&
+		pmu->filter && pmu->filter(pmu, cpu))
+		return ERR_PTR(-ENOENT);
+
+	event = perf_event_create_kernel_counter(attr, cpu, NULL, callback,
+						context);
+	if (IS_ERR(event))
+		return event;
+
+	/*
+	 * Recheck the PMU perf actually attached, which can differ
+	 * from the resolved one after forwarding or fallback.
+	 */
+	if (!perf_phys_pmu_supported(event->pmu, event->attr.config)) {
+		perf_event_release_kernel(event);
+		return ERR_PTR(-EOPNOTSUPP);
+	}
+	if (extended_type && event->pmu != pmu) {
+		perf_event_release_kernel(event);
+		return ERR_PTR(-ENOENT);
+	}
+	if (event->pmu->filter && event->cpu >= 0 &&
+		event->pmu->filter(event->pmu, event->cpu)) {
+		perf_event_release_kernel(event);
+		return ERR_PTR(-ENOENT);
+	}
+
+	return event;
+}
+
 static void __perf_pmu_remove(struct perf_event_context *ctx, struct pmu *pmu,
 			      struct list_head *events)
 {
