Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542202;
	b=V9GQzUuuVSq4cID/f1JwgN5n0+h6jXHAH3q6N6FwT4SPaw+KvGERZ6t+UikQcLZmC+ob
	 wVLJ0+Wo6Yg7+wJt/PZ3OoRj0IYsOIQrWY/Gm9VxPTUCNi7/8OTJSJuxbjTq8tJ6+2Wj4
	 7aHrGehJQ78UaLokhCAtSlM9YwNnbc7k22c5mwVgc7sw4Tqhxq8F8RKzyUUT0VinZp/ed
	 FUYo8WD7dsSNEPlgl4BzZSNAo5jMwuAoA0rHnZNm2Zu0q/y58rLmhfPL6r4zD9X8aElUP
	 HRFF6RTj/G1OgU1+FCG2PVKIKiulmMC2sJIyV/CAE2CliISROdTLhEcebLjWxVnYisA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542202;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3GElYuRd5mqyg7/awWvZ1E1fgdOFu5hYZjYqq9jZxUw=;
	b=RBxSJDUfYuSBCxBc+lVNu6u+Fdpe3yeJ3G4L0RMUu6eAbQ2GpJRUwVzGXA0f501hXc3L
	 LnlpUL+dmhb+S++p0jp7j+hZ5aNSCkirFD9j8nQRz0XT59FeDAm1IMLIxTL/l2G6Yqi3z
	 8ciS07Mx9Dut0OWtmyJmhV0mEFGibVJpG2XT/R9vTLUFiU4PYTsUReDGc0l7HqcAXHMzw
	 +DqUkwGWQkvTneE5faz4xUkyqvWg2mMsTXKTshDr8oh8tkoj5cuJpUSyoOFM9iPVNB9x6
	 +5GY169/V6/ohh93ay+6obopDk7BXwmNTMj1ytiZ7HpwDA0Y0C4gecP+EGzWN1HiGkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4gJEngP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D38CD606A333
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 21:16:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4gJEngP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4E461F000D9;
	Thu, 17 Dec 2026 21:16:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797542202;
	bh=3GElYuRd5mqyg7/awWvZ1E1fgdOFu5hYZjYqq9jZxUw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z4gJEngPlzakxgveqDpjjupSd4SgLBq730pIZTIX8kJ9dJkhfF6mxYt0cif0SCBzR
	 rP6qFNwCFJmagFrH7aIhb6eNvhnTWHvCxYu9ekB0DmcLAn3Kt0P1GQ+rnttJCwa1Jl
	 whf7zHl0otP2iWRrM/HozH4VZVzmHenplr0TRQdE6OIePi+uPT8MsyOwiCe8ulkL7e
	 l5qD2pVO9ktCUVoFvZO1IJt0zEk+ZPM8ykHWtYbcH5fMDEBYWjBZdw360UqFRedSEW
	 E3Jnp/4mwaBZmUzgBMHm+qHYTpF0qF6C5O/irMJGgQRHcD0K1vVbmzTgIZvRGXT5mN
	 w4Drs+HnNXqpA==
Message-ID: <sashiko-outbox-276228@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 3/6] mm/damon: add perf physical address sample
 producer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ravi Jonnalagadda" <ravis.opensrc@gmail.com>, sj@kernel.org, akpm@linux-foundation.org, dave@stgolabs.net
Cc: damon@lists.linux.dev, linux-mm@kvack.org, gourry@gourry.net, rientjes@google.com, weixugc@google.com, corbet@lwn.net, bijan311@gmail.com, ajayjoshi@micron.com, honggyu.kim@sk.com, yunjeong.mun@sk.com, akinobu.mita@gmail.com, lianux.mm@gmail.com, kunwu.chan@gmail.com, jic23@kernel.org
In-Reply-To: <20261217210002.42911-4-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
 <20261217210002.42911-4-ravis.opensrc@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:16:41 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] mm/damon: recursive cpus_read_lock() deadlock in
  damon_perf_producer_arm()
- [High] mm/damon: damon_perf_producer_arm() fails on hybrid and
  subset-cpumask PMUs
- [Medium] mm/damon: unsynchronized e->pmu dereference in
  damon_perf_producer_arm()
- [Medium] mm/damon: unrestricted cfg->type causes kprobe/uprobe union
  type confusion
- [Medium] mm/damon: missing capability and LSM checks in
  damon_perf_producer_arm()
- [Medium] mm/damon: NMI atomic contention and false sharing in perf
  producer
- [Medium] mm/damon: unbounded per-CPU drain starves CPUs and hogs
  system_percpu_wq
- [Medium] mm/damon: damon_perf_producer_arm() silently arms AUX-only
  ITRACE PMUs
- [Medium] mm/damon: hardcoded 20ms drain interval blinds default 5ms
  sampling
- [Medium] mm/damon: order-5 kzalloc_node() in dps_alloc_rings() wastes
  64 KiB/CPU
- [Low] mm/damon: missing locking and lifecycle docs for
  damon_perf_producer APIs
- [Low] mm/damon: redundant perf_event_disable() doubles IPIs in
  dps_release_events()
--

commit a67d7d3d262ffb9f1f50c52dd93807ae92061a7e
Author: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

mm/damon: add perf physical address sample producer

This commit adds a perf-based hardware memory access sample producer for
DAMON under CONFIG_DAMON_PERF_SOURCE.  It collects physical address
samples in per-CPU SPSC rings from a perf overflow handler and drains
them periodically into damon_submit_report().

> diff --git a/include/linux/damon.h b/include/linux/damon.h
> index fd439ef2de92d..9d51a10c60b2c 100644
> --- a/include/linux/damon.h
> +++ b/include/linux/damon.h

[ ... ]

> +#ifdef CONFIG_DAMON_PERF_SOURCE
> +int damon_perf_producer_arm(struct damon_perf_producer **prod,
> +			    const struct damon_perf_producer_cfg *cfg,
> +			    u64 producer_id);
> +void damon_perf_producer_disarm(struct damon_perf_producer **prod);
> +void damon_perf_producer_get_stats(struct damon_perf_producer *prod,
> +				   struct damon_perf_producer_stats *stats);

[Severity: Low]
Should these three new public functions document their locking, context,
and lifetime contracts?

None of them take an internal lock protecting *prod, so callers must
externally serialize damon_perf_producer_arm(),
damon_perf_producer_disarm(), and damon_perf_producer_get_stats() to avoid
leaks, double frees, or use-after-free.  It would also help to note that
arm and disarm may sleep while get_stats does not, and that *prod must be
initialized to NULL before arming.

> diff --git a/mm/damon/perf_source.c b/mm/damon/perf_source.c
> new file mode 100644
> index 0000000000000..774d642d75251
> --- /dev/null
> +++ b/mm/damon/perf_source.c

[ ... ]

> +	phys =3D dps_sample_addr(data);
> +	if (!phys) {
> +		atomic_long_inc(&p->no_addr);
> +		return;
> +	}

[Severity: Medium]
Will atomic_long_inc(&p->no_addr) cause heavy cacheline bouncing in NMI
context on large systems?

In struct damon_perf_producer, no_addr and no_ring share the same 64-byte
cacheline as submit_ok, submit_busy, and submit_inval.  Every sample that
fails perf_virt_to_phys() bounces this cacheline across all sampling CPUs
while dps_drain_one_cpu() also performs per-sample atomic increments on
submit_* despite having a single consumer.

Similarly, struct dps_ring packs producer-written head, hwm, and dropped
onto the same cacheline as consumer-written tail, causing false sharing
between the NMI producer and drain_work.  Moving no_addr/no_ring to
per-CPU counters, batching submit_* updates per drain, and separating
head and tail by cacheline would avoid this contention.

[ ... ]

> +	while (tail !=3D head) {
> +		unsigned long start =3D r->entries[tail].phys_addr & PAGE_MASK;
> +		struct damon_report report =3D {
> +			.type =3D DAMON_REPORT_TYPE_HW_SAMPLE,
> +			.size =3D 0,
> +			.producer_id =3D p->producer_id,
> +			.addr_range =3D {
> +				.start =3D start,
> +				.end =3D start + PAGE_SIZE,
> +			},
> +			.cpu =3D r->entries[tail].cpu,
> +			.is_write =3D r->entries[tail].is_write,
> +		};
> +		int rc =3D damon_submit_report(&report);
> +
> +		if (rc =3D=3D 0)
> +			atomic_long_inc(&p->submit_ok);
> +		else if (rc =3D=3D -EBUSY)
> +			atomic_long_inc(&p->submit_busy);
> +		else
> +			atomic_long_inc(&p->submit_inval);
> +
> +		tail =3D (tail + 1) % DPS_RING_SIZE;
> +		drained++;
> +	}
> +	/* Pairs with smp_load_acquire(&r->tail) in dps_perf_overflow(). */
> +	smp_store_release(&r->tail, tail);
> +	return drained;
> +}
> +
> +static void dps_drain_work_fn(struct work_struct *work)
> +{
> +	struct damon_perf_producer *p =3D
> +		container_of(to_delayed_work(work),
> +			     struct damon_perf_producer, drain_work);
> +	int cpu;
> +
> +	for_each_possible_cpu(cpu)
> +		dps_drain_one_cpu(p, cpu);

[Severity: Medium]
Can dps_drain_work_fn() starve lower-numbered CPUs and hog
system_percpu_wq on high-core-count machines?

Each drain iterates for_each_possible_cpu() in fixed ascending order with
no batch cap or cond_resched(), and dps_drain_one_cpu() submits up to
4095 samples per CPU before advancing r->tail.  With full rings on a
128-CPU host, one pass can run over 500,000 damon_submit_report() calls
without yielding.

Because damon_report_queue only holds 1000 entries, submitting more than
1000 samples in one pass overwrites earlier CPUs' samples before kdamond
can read them.  Deferring smp_store_release(&r->tail, tail) until the
loop ends also keeps a full ring appearing full to the NMI handler,
increasing r->dropped.

[ ... ]

> +static void dps_release_events(struct damon_perf_producer *p)
> +{
> +	int cpu;
> +
> +	if (!p->events)
> +		return;
> +	for_each_possible_cpu(cpu) {
> +		struct perf_event *e =3D p->events[cpu];
> +
> +		if (!e)
> +			continue;
> +		perf_event_disable(e);
> +		perf_event_release_kernel(e);
> +		p->events[cpu] =3D NULL;
> +	}

[Severity: Low]
Is perf_event_disable(e) redundant right before
perf_event_release_kernel(e)?

perf_event_disable() sends a synchronous IPI without detaching the event,
and perf_event_release_kernel() then sends a second synchronous IPI via
perf_remove_from_context(), which already disables the event in
__perf_remove_from_context().  Dropping perf_event_disable() halves the
cross-CPU IPIs on teardown.

[ ... ]

> +static int dps_validate_cfg(const struct damon_perf_producer_cfg *cfg)
> +{
> +	if (cfg->sample_phys_addr !=3D 1 || cfg->freq > 1 ||
> +	    cfg->precise_ip > 3 || cfg->exclude_kernel > 1 ||
> +	    cfg->exclude_hv > 1 || cfg->single_instance > 1)
> +		return -EINVAL;
> +	if (cfg->freq) {
> +		if (!cfg->sample_freq ||
> +		    cfg->sample_freq > sysctl_perf_event_sample_rate)
> +			return -EINVAL;
> +	} else {
> +		if (cfg->sample_period < DPS_MIN_SAMPLE_PERIOD ||
> +		    (cfg->sample_period & (1ULL << 63)))
> +			return -EINVAL;
> +	}
> +	return 0;
> +}
> +
> +static void dps_init_attr(struct perf_event_attr *attr,
> +			  const struct damon_perf_producer_cfg *cfg)
> +{
> +	memset(attr, 0, sizeof(*attr));
> +	attr->size =3D sizeof(*attr);
> +	attr->type =3D cfg->type;
> +	attr->config =3D cfg->config;
> +	attr->config1 =3D cfg->config1;
> +	attr->config2 =3D cfg->config2;

[Severity: Medium]
Does leaving cfg->type unrestricted allow union type confusion with
kprobe and uprobe PMUs?

dps_init_attr() copies numeric config1 and config2 verbatim into struct
perf_event_attr, where they share a union with kprobe_func, uprobe_path,
and kprobe_addr.  When cfg->type selects the dynamic kprobe or uprobe
PMU, perf_kprobe_init() and perf_uprobe_init() cast config1 to a __user
pointer in current->mm via strndup_user(), or pass config2 as a raw
kernel address to create_local_trace_kprobe().

[ ... ]

> +	cpus_read_lock();

[Severity: High]
Can holding cpus_read_lock() across perf_event_create_kernel_counter()
and perf_event_release_kernel() deadlock with CPU hotplug?

cpu_hotplug_lock is a non-recursive percpu_rw_semaphore, and several perf
initialization paths acquire it internally (for example,
PERF_TYPE_SOFTWARE calls static_key_slow_inc(), and PERF_ATTACH_SCHED_CB
events take perf_sched_mutex before static_branch_enable()):

CPU0                                  CPU1
----                                  ----
cpus_read_lock()
                                      cpus_write_lock() (waits on CPU0)
perf_event_create_kernel_counter()
  perf_swevent_init()
    static_key_slow_inc()
      cpus_read_lock() (waits on CPU1)

 *** DEADLOCK ***

This triggers a lockdep splat and deadlocks permanently if a hotplug
writer arrives between the outer and inner read lock.
perf_event_create_kernel_counter() already serializes against CPU offline
via ctx->mutex and cpuctx->online, so holding cpus_read_lock() around it
is not safe.

> +	if (p->single_instance) {
> +		struct perf_event *e;
> +
> +		cpu =3D cpumask_first(cpu_online_mask);
> +		if (cpu >=3D nr_cpu_ids) {
> +			err =3D -ENODEV;
> +		} else {
> +			e =3D perf_event_create_kernel_counter(&attr, cpu, NULL,
> +							     dps_perf_overflow,
> +							     p);

[Severity: Medium]
Does damon_perf_producer_arm() bypass perf capability and LSM checks?

SYSCALL_DEFINE5(perf_event_open) enforces
security_perf_event_open(PERF_SECURITY_OPEN), perf_allow_kernel() for
PERF_SAMPLE_PHYS_ADDR and !exclude_kernel, and perf_allow_cpu() for
per-CPU counters.  perf_event_create_kernel_counter() omits all of those
checks, and selinux_perf_event_alloc() only records current_sid() without
checking policy, so exposing this helper through sysfs lets a UID-0
process without CAP_PERFMON or denied perf_event access under SELinux
open physical-address counters.

> +			if (IS_ERR(e)) {
> +				err =3D PTR_ERR(e);
> +			} else if (e->pmu->capabilities &
> +				   PERF_PMU_CAP_NO_INTERRUPT) {

[Severity: Medium]
Can e->pmu->capabilities race with perf_pmu_unregister() and cause a NULL
pointer dereference or use-after-free?

perf_event_create_kernel_counter() drops pmus_srcu before returning e, so
neither pmus_srcu nor ctx->mutex protects e->pmu here (or in the per-CPU
loop below):

CPU0                                  CPU1
damon_perf_producer_arm()
  perf_event_create_kernel_counter()
    /* drops pmus_srcu on return */
                                      perf_pmu_unregister()
                                        synchronize_srcu(&pmus_srcu)
                                        __pmu_detach_event()
                                          event->pmu =3D NULL
                                        perf_pmu_free(pmu)
  e->pmu->capabilities                <-- NULL deref / use-after-free

For a removable or device-backed PMU, this can oops.  Checking
e->pmu->capabilities while holding pmus_srcu or event->ctx->mutex (with a
NULL check on e->pmu) avoids the race.

[ ... ]

> +	} else {
> +		for_each_online_cpu(cpu) {
> +			struct perf_event *e;
> +
> +			e =3D perf_event_create_kernel_counter(&attr, cpu, NULL,
> +							     dps_perf_overflow,
> +							     p);
> +			if (IS_ERR(e)) {
> +				err =3D PTR_ERR(e);
> +				break;
> +			}

[Severity: High]
Will damon_perf_producer_arm() fail on hybrid and subset-cpumask PMUs?

On Intel hybrid CPUs and ARM big.LITTLE SoCs, x86_pmu_event_init() and
armpmu_event_init() return -ENOENT for online CPUs outside
pmu->supported_cpus.  Breaking out of for_each_online_cpu() on -ENOENT
rolls back every already-armed counter instead of skipping unsupported
CPUs.

Likewise, the single_instance path above only tries
cpumask_first(cpu_online_mask), so it fails unconditionally for any PMU
whose supported CPUs do not include CPU 0 (such as cpu_atom or a
secondary-cluster PMU).

> +			if (e->pmu->capabilities & PERF_PMU_CAP_NO_INTERRUPT) {
> +				perf_event_release_kernel(e);
> +				err =3D -EOPNOTSUPP;
> +				break;
> +			}

[Severity: Medium]
Will this check silently arm AUX-only PMUs such as ARM SPE, Intel PT, or
Intel BTS?

Those PMUs advertise PERF_PMU_CAP_ITRACE | PERF_PMU_CAP_EXCLUSIVE without
PERF_PMU_CAP_NO_INTERRUPT.  Because kernel counters have no AUX ring
buffer, arm_spe_pmu_start() fails arm_spe_perf_aux_output_begin() and
stops immediately without ever calling dps_perf_overflow(), yet arming
returns success and pins the exclusive hardware until disarmed.

Rejecting PERF_PMU_CAP_ITRACE (or a non-NULL e->pmu->setup_aux) with
-EOPNOTSUPP in both paths would prevent silent zero-sample arming.

> diff --git a/mm/damon/perf_source.h b/mm/damon/perf_source.h
> new file mode 100644
> index 0000000000000..31f50508b1917
> --- /dev/null
> +++ b/mm/damon/perf_source.h

[ ... ]

> +#define DPS_RING_SIZE		4096
> +#define DPS_DRAIN_INTERVAL_MS	20

[Severity: Medium]
Does hardcoding DPS_DRAIN_INTERVAL_MS to 20 ms blind DAMON's default 5 ms
sampling interval?

dps_drain_work_fn() submits samples every 20 ms and damon_submit_report()
stamps report->jiffies at drain time, while damon_pa_filter_match() only
queries the last sample_interval (default 5 ms in damon_new_ctx()).  As a
result, all drained reports age out after ~5 ms and roughly 3 out of 4
sampling intervals see zero hardware samples unless sample_interval is
manually raised to at least 20 ms.

[ ... ]

> +struct dps_ring {
> +	struct dps_ring_entry entries[DPS_RING_SIZE];
> +	unsigned int head;
> +	unsigned int tail;
> +	unsigned int hwm;
> +	unsigned long dropped;
> +};

[Severity: Medium]
Does putting the metadata fields inline after entries[4096] double the
per-CPU memory allocation?

On 64-bit systems, struct dps_ring_entry is 16 bytes, making
entries[4096] exactly 64 KiB; the 24 bytes of head, tail, hwm, and
dropped push sizeof(struct dps_ring) to 65560 bytes.  kzalloc_node() in
dps_alloc_rings() rounds that up to an order-5 (128 KiB) allocation per
CPU, wasting ~64 KiB per CPU and risking fragmentation-induced -ENOMEM
failures (above PAGE_ALLOC_COSTLY_ORDER) while holding cpus_read_lock().

Separating the metadata from the entries array or shrinking the entry
layout to fit within a power-of-two order would avoid the waste.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217210002.4291=
1-1-ravis.opensrc@gmail.com?part=3D3
