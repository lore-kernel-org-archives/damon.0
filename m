Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541964;
	b=wbJRnZ33b66aaKdcSqOiJw8IuWh1XlNc32f8gZqBkRJVxLGIKygE4jfljEslpidoA58i
	 pNJ6PbpX4oqgtijLVp0PzbcXcYTeioc2iyRXMwESdBR5bTks8gg3TbLUfgH0UTm2yMg8m
	 F/kikoVka4So+3GEumYri6D/0X+sKFMy6guR+CjjZAv9Z0VAPGofqbkQ7YiiksVU2tAA+
	 I4dpPSpduoYB55hx6+qcipVNccY3vzi2LzF+IOGAxXcPT+TPt+Oh4KT0WMJeOCaahp7vY
	 avX40lS2TiisfOml0TGAq4BrYGuhco44CfpBHkJFIZ/suzQYPz3By+fLeCEH1QSobig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541964;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jloLUcukkwx2dGUQsDuqvSKHOlLu8Y2w8mvCtxaahLY=;
	b=ZSfbjxBlUxKHFim2TfqzB9M6Sh370mdbialNZFbEpKFVXQ6/Ex7aTHeXcM9ndDTCm1zK
	 ZrkGm3TmF7NiQLRxUUgDzrdy6vBb5YHlq3GgcXanla3P8p3TJbUzbtcA1QsftQbfM5a2K
	 E+p+Ncbn5PeNs2/9h36OHfvXYBexvwFWgTaVUoP8vCeQTf87ZqB7YWb3+V8yz7F5NFPjn
	 hOK7FBnUrVRLLygD8ehe+ojuVTJgO/LVfeE+bzxsZePti45v5q9R4Vf0g9udutN77QvCU
	 eW4RF+bl7j8DY3GPNEBKP5KushXSZbhkGTi49pa53VGHy+nxNlyAntXD2U3CrqwdMsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSIQI3OQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7047F606A31D
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 21:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSIQI3OQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95F2F1F000D9;
	Thu, 17 Dec 2026 21:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797541964;
	bh=jloLUcukkwx2dGUQsDuqvSKHOlLu8Y2w8mvCtxaahLY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VSIQI3OQQDv8c0g1FBBSKvnPYA3s7FfFaR7s/XBow6HNx0P5wPhr8WSi4DHbjugHB
	 Fy9xT2KWMtfj7W6DnoGEMM/e8+B7BGTo5a9GmUn/ymPXfsK+MrFBsg7ADmJnIKZUeq
	 hboXYnYJvrtCqktg0N0GCBq/tCVWDwOQMvROXKwDJrPNNPM/FKp5QiPHUAPjQ1UvLE
	 yX7I3TP+4SCLXLttqXu//v7sDVbece5TqOxv/XRgmssnc00YNReyA2DcvYQpzVut9l
	 9In0/UROjWohXyhP5M1mDgdhiaxFQviWdTVJoWwhH3kJYvTdxaGbhNh+mblkH2PzOP
	 k1UVateOpVs4A==
Message-ID: <sashiko-outbox-276226@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 6/6] mm/damon/sysfs: arm and disarm hw_sample
 perf producers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ravi Jonnalagadda" <ravis.opensrc@gmail.com>, sj@kernel.org, akpm@linux-foundation.org, dave@stgolabs.net
Cc: damon@lists.linux.dev, linux-mm@kvack.org, gourry@gourry.net, rientjes@google.com, weixugc@google.com, corbet@lwn.net, bijan311@gmail.com, ajayjoshi@micron.com, honggyu.kim@sk.com, yunjeong.mun@sk.com, akinobu.mita@gmail.com, lianux.mm@gmail.com, kunwu.chan@gmail.com, jic23@kernel.org
In-Reply-To: <20261217210002.42911-7-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
 <20261217210002.42911-7-ravis.opensrc@gmail.com>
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
Date: Thu, 17 Dec 2026 21:12:43 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] mm/damon: recursive cpus_read_lock() and AB-BA deadlock in
  damon_perf_producer_arm()
- [Medium] mm/damon: NMI cacheline bouncing and unbatched atomics in
  perf producer
- [Medium] mm/damon: missing perf capability and LSM checks in
  producer_state_store()
- [Medium] mm/damon: unvalidated perf_event type aliases kprobe/uprobe
  user pointers
- [Medium] mm/damon: global damon_sysfs_lock held across submit and perf
  arm/disarm
- [Medium] mm/damon: order-5 kzalloc_node() per-CPU ring allocation in
  dps_alloc_rings()
- [Low] mm/damon/sysfs: unlocked reads in report_type_show() and
  producer_state_show()
--

commit e5e244cfa68c8e5d1e43445c6dd802e64643f6a8
Author: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

mm/damon/sysfs: arm and disarm hw_sample perf producers

This commit allows selecting hw_sample in report_type_store() and wires
producer_state_store() to arm and disarm perf producers under
damon_sysfs_lock.  It also disarms perf producers on release and rejects
nr_producers resizes while any hw_sample producer is armed.

> diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
> index 1c6f5981c086e..b1293424a5f60 100644
> --- a/mm/damon/sysfs.c
> +++ b/mm/damon/sysfs.c
> @@ -3452,18 +3452,23 @@ static ssize_t report_type_store(struct kobject *=
kobj,
>  	ssize_t ret =3D -EINVAL;
>  	int i;
> =20
> +	if (!mutex_trylock(&damon_sysfs_lock))
> +		return -EBUSY;
> +	if (producer->enabled) {
> +		mutex_unlock(&damon_sysfs_lock);
> +		return -EBUSY;
> +	}
>  	for (i =3D 0; i < ARRAY_SIZE(damon_sysfs_report_type_names); i++) {
>  		const struct damon_sysfs_report_type_name *type_name;
> =20
>  		type_name =3D &damon_sysfs_report_type_names[i];
>  		if (sysfs_streq(buf, type_name->name)) {
> -			if (type_name->type !=3D DAMON_REPORT_TYPE_USER_REPORT)
> -				break;
>  			producer->report_type =3D type_name->type;
>  			ret =3D count;
>  			break;
>  		}
>  	}
> +	mutex_unlock(&damon_sysfs_lock);
>  	return ret;
>  }

[Severity: Low]
Can report_type_show() race with report_type_store() and return a spurious
-EINVAL?

Now that report_type_store() can toggle between user_report and hw_sample
under damon_sysfs_lock, report_type_show() still reads producer->report_type
on each loop iteration without damon_sysfs_lock or READ_ONCE().  A concurre=
nt
transition from hw_sample to user_report can miss both entries and fall
through to -EINVAL, in addition to a KCSAN data race.

Similarly, producer_state_show() reads producer->enabled without
damon_sysfs_lock or READ_ONCE() while producer_state_store() updates it und=
er
the lock.

> @@ -3482,27 +3487,46 @@ static ssize_t producer_state_store(struct kobjec=
t *kobj,
>  	struct damon_sysfs_producer *producer =3D container_of(kobj,
>  			struct damon_sysfs_producer, kobj);
>  	struct damon_report report =3D {};
> -	int err;
> +	int err =3D 0;
> +
> +	if (!mutex_trylock(&damon_sysfs_lock))
> +		return -EBUSY;
> =20
>  	if (sysfs_streq(buf, "on")) {
> -		producer->enabled =3D true;
> +		if (producer->report_type =3D=3D DAMON_REPORT_TYPE_HW_SAMPLE) {
> +			struct damon_perf_producer_cfg *cfg =3D
> +				&producer->perf_event->cfg;
> +
> +			if (producer->enabled || producer->perf)
> +				err =3D -EBUSY;
> +			else
> +				err =3D damon_perf_producer_arm(&producer->perf,
> +							      cfg,
> +							      producer->producer_id);

[Severity: High]
Can arming an hw_sample producer recursively acquire cpu_hotplug_lock and
trigger an ABBA deadlock?

dps_validate_cfg() does not restrict cfg->type, so userspace can stage a
PERF_TYPE_SOFTWARE, PERF_TYPE_TRACEPOINT, or PERF_ATTACH_SCHED_CB event.
damon_perf_producer_arm() holds cpus_read_lock() across
perf_event_create_kernel_counter() (and perf_event_release_kernel() when
PERF_PMU_CAP_NO_INTERRUPT is set), which re-enters the non-recursive
cpu_hotplug_lock via static_key_enable()/static_key_slow_inc():

CPU0                                  CPU1
----                                  ----
damon_perf_producer_arm()
  cpus_read_lock()
  perf_event_create_kernel_counter()
    perf_trace_init()
      mutex_lock(&event_mutex)
                                      cpu_down()
                                        cpus_write_lock()
      tracepoint_probe_register()
        static_key_enable()
          cpus_read_lock()            <-- self-deadlock

This also creates ABBA lock-ordering inversions between cpu_hotplug_lock and
event_mutex, tracepoints_mutex, and perf_sched_mutex.
perf_event_create_kernel_counter() already serializes against CPU hotplug v=
ia
cpuctx->ctx.mutex and cpuctx->online, so perf_event_create_kernel_counter()
and perf_event_release_kernel() should not be called under cpus_read_lock().

[Severity: Medium]
Does arming an hw_sample producer bypass perf capability,
sysctl_perf_event_paranoid, and LSM checks?

damon_perf_producer_arm() sets PERF_SAMPLE_PHYS_ADDR with user-controlled
exclude_kernel and calls perf_event_create_kernel_counter().  Unlike
perf_event_open(2), that internal helper skips security_perf_event_open(),
perf_allow_kernel(), and perf_allow_cpu(), allowing a process with write
access to DAMON sysfs to create system-wide kernel-address perf counters
without CAP_PERFMON, CAP_SYS_ADMIN, or SELinux perf_event permissions.

Enforcing security_perf_event_open(PERF_SECURITY_OPEN), perf_allow_kernel(),
and perf_allow_cpu() before creating the counters would match
perf_event_open(2).

[Severity: Medium]
Can staging a dynamic kprobe or uprobe PMU type cause
perf_event_create_kernel_counter() to dereference perf_event/config1 as a
user pointer?

dps_validate_cfg() does not validate cfg->type, and dps_init_attr() copies
type and config1 verbatim into struct perf_event_attr.  When cfg->type
matches the kprobe or uprobe PMU, perf_kprobe_init() and perf_uprobe_init()
pass the union-aliased config1 value to strndup_user() in the current task.

Besides the confused-deputy user pointer dereference, this faults user memo=
ry
and performs VFS lookups while holding damon_sysfs_lock, cpus_read_lock(),
and pmus_srcu, allowing a slow or userfaultfd-backed address to stall CPU
hotplug and all DAMON sysfs operations.  dps_validate_cfg() should validate
cfg->type and reject non-hardware or probe PMUs before arming.

[Severity: Medium]
Does dps_alloc_rings() intentionally request an order-5 (128 KiB) physically
contiguous allocation per CPU?

In struct dps_ring, entries[4096] is 65536 bytes on 64-bit, and the trailing
head, tail, hwm, and dropped fields push sizeof(struct dps_ring) to 65560
bytes.  dps_alloc_rings() allocates each per-CPU ring with kzalloc_node()
under damon_sysfs_lock and cpus_read_lock(), rounding up to order 5 (above
PAGE_ALLOC_COSTLY_ORDER), wasting ~64 KiB per CPU and risking direct
compaction stalls or -ENOMEM on fragmented systems.

Since struct dps_ring is never DMA-mapped, using kvzalloc_node()/kvfree() (=
or
keeping the total struct size within 64 KiB) avoids order-5 allocations and
halves memory consumption.

[Severity: Medium]
Will cross-CPU NMI atomics and false sharing in struct damon_perf_producer
and struct dps_ring hurt multi-core sampling scalability?

struct damon_perf_producer packs submit_ok, submit_busy, submit_inval,
no_addr, and no_ring contiguously on shared cachelines, and
dps_perf_overflow() executes atomic_long_inc(&p->no_addr) directly from
NMI/IRQ context whenever a sample lacks a physical address, bouncing that
cacheline across all active CPUs.

dps_drain_one_cpu() also performs an unbatched atomic_long_inc() on
submit_ok, submit_busy, or submit_inval for every drained entry instead of
accumulating locally per CPU pass.  In struct dps_ring, NMI-written head,
hwm, and dropped share a 64-byte cacheline with worker-written tail, causing
false sharing between the sampling CPU and the drain worker.

> +			if (!err)
> +				producer->enabled =3D true;
> +		} else {
> +			producer->enabled =3D true;
> +		}
>  	} else if (sysfs_streq(buf, "off")) {
> +		damon_perf_producer_disarm(&producer->perf);
>  		producer->enabled =3D false;
>  	} else if (sysfs_streq(buf, "submit")) {
> -		if (!producer->enabled)
> -			return -EINVAL;
> -		if (producer->report_type !=3D DAMON_REPORT_TYPE_USER_REPORT)
> -			return -EINVAL;
> -		report.type =3D DAMON_REPORT_TYPE_USER_REPORT;
> -		report.producer_id =3D producer->producer_id;
> -		report.addr_range =3D producer->addr_range;
> -		err =3D damon_submit_report(&report);
> -		if (err)
> -			return err;
> +		if (!producer->enabled ||
> +		    producer->report_type !=3D DAMON_REPORT_TYPE_USER_REPORT) {
> +			err =3D -EINVAL;
> +		} else {
> +			report.type =3D DAMON_REPORT_TYPE_USER_REPORT;
> +			report.producer_id =3D producer->producer_id;
> +			report.addr_range =3D producer->addr_range;
> +			err =3D damon_submit_report(&report);
> +		}
>  	} else {
> -		return -EINVAL;
> +		err =3D -EINVAL;
>  	}
> -	return count;
> +
> +	mutex_unlock(&damon_sysfs_lock);
> +	return err ? err : count;
>  }

[Severity: Medium]
Does holding the global damon_sysfs_lock across submit and perf arm/disarm
cause avoidable -EBUSY failures and stalls across unrelated DAMON sysfs
operations?

producer_state_store() previously handled submit without damon_sysfs_lock,
relying on damon_submit_report()'s internal lock.  Acquiring damon_sysfs_lo=
ck
via mutex_trylock() now causes user_report submissions to fail with -EBUSY
whenever any kdamond holds the global lock for blocking state_store()
commands or periodic damon_sysfs_repeat_call_fn() refreshes.

Conversely, holding damon_sysfs_lock across damon_perf_producer_arm() and
damon_perf_producer_disarm() stalls unrelated DAMON sysfs handlers with
-EBUSY for the full duration of per-CPU perf event IPIs, ring allocations,
cancel_delayed_work_sync(), and ring drains.  Using per-producer
synchronization for state transitions and perf setup/teardown would avoid
contending with unrelated kdamond sysfs operations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217210002.4291=
1-1-ravis.opensrc@gmail.com?part=3D6
