Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541743;
	b=xztkixkbhltMo1LG7ZsTe0i+wJeFy++prSk0jUJ4FWLesNJJZOKisp6vRiNi0bCA0tiP
	 70V9vNz3zAu6iQyftwfIwSzg3NFHsu5ErTSKJ7bfLJgk0EvQE6Wfa0t4lHaQmVlFLmTth
	 gldX298atlBiinQM8wBUj5XLAf3cOxmV+L/pSWqYIFJPUOSxgitI5wAy812Zfx5cR4/fA
	 4borokWb9G1vAz1sPgRRwMvVdI71umjP1/gEfQ2BteUa3iKpbyDwvGNPwCK5oM1sAk47b
	 eXwrVJm0Vk4sQv4wuQ2/GB7ycTAFDRiFlFbFuGXp6N2uPyF1QuyICB/OZp+MclVgzFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541743;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tZWo1f2q3W4Z+avzuFSxZtdF+Fl727XbUgcvHcuI3Lw=;
	b=Lnr+PgQCGBqp/dmn7st3uZU8v+caQvPw8XcJmlSSX9Mjy9nwy1DPAK5bp3bAlx3qIaoR
	 DP78p+daIat9XsXr5dziGA2ayNVvAbeUCRVD8Q9KVgk+tFxuiCp8n3G8yd8PGBYCA7nAm
	 H5lcZCr/r7xQhS5qXEA9OFO1TEtlU6xYIy9uhb4otZJAP87xWmZAbe1bKGZ47bWPUAVRb
	 LxLwX9Dv/b84KiYWFoQwByw1Vn1QdxGRaSJnIyYOCVu+5WXJDmzDgMWh2pahAeJ/hg/jC
	 Rj48/EyTDHQuUD/SqYnbzkQfdrqE6kU2mjkHUVrNPystx6feHnSTNIKX3jq72MX3tRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aV54bP+w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5620A606A31D
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 21:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aV54bP+w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1C251F000D9;
	Thu, 17 Dec 2026 21:09:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797541742;
	bh=tZWo1f2q3W4Z+avzuFSxZtdF+Fl727XbUgcvHcuI3Lw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aV54bP+wQAqPUs6F6rjo7TnziUYpp3vSD1xtjIZGACafUnqo+jMBMublX3cuy7a1H
	 nGhKwF2TynSqM1wj8AWjSSYd3Fq62yBcVv7H9bGZecPYwWsN7n/qZluxEm7ewQGAob
	 RgKZ0uzkacgJ7dLXrcyf8rHBpokbG4vZKFsXoqbXMj+eJaRLlSSSQOIR27DCeXybrT
	 wN2skW6HQ23nTCG/y1GW6dwU6tYIsO4kH/vj1zcmKXyje6D12t2nZSz1Ny9R3L+5qs
	 Wt0oRkVxx/0JqvoToxBrnd8AtT90SMfmjk/fYAKi80J+aKEsiK8ytdhwWpgYhdECdj
	 KHAGKAWlFuXeg==
Message-ID: <sashiko-outbox-276224@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 5/6] mm/damon/sysfs: expose perf_event config and
 stats under producers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ravi Jonnalagadda" <ravis.opensrc@gmail.com>, sj@kernel.org, akpm@linux-foundation.org, dave@stgolabs.net
Cc: damon@lists.linux.dev, linux-mm@kvack.org, gourry@gourry.net, rientjes@google.com, weixugc@google.com, corbet@lwn.net, bijan311@gmail.com, ajayjoshi@micron.com, honggyu.kim@sk.com, yunjeong.mun@sk.com, akinobu.mita@gmail.com, lianux.mm@gmail.com, kunwu.chan@gmail.com, jic23@kernel.org
In-Reply-To: <20261217210002.42911-6-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
 <20261217210002.42911-6-ravis.opensrc@gmail.com>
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
Date: Thu, 17 Dec 2026 21:09:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mm/damon/sysfs: inaccurate perf_event ABI doc for mandatory
  sample_phys_addr
- [Low] mm/damon/sysfs: multi-line perf_event/stats violates sysfs ABI
  rule
--

commit 21e9075236380894d5edc3da61cdc654ce07d72a
Author: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

mm/damon/sysfs: expose perf_event config and stats under producers

This commit adds a perf_event/ subdirectory under each DAMON report
producer in sysfs for staging perf_event_attr fields and reading runtime
producer statistics, and documents the new attributes in
sysfs-kernel-mm-damon.

> diff --git a/Documentation/ABI/testing/sysfs-kernel-mm-damon b/Documentat=
ion/ABI/testing/sysfs-kernel-mm-damon
> index 5ac010e5d9359..41a3355378522 100644
> --- a/Documentation/ABI/testing/sysfs-kernel-mm-damon
> +++ b/Documentation/ABI/testing/sysfs-kernel-mm-damon
> @@ -747,6 +747,30 @@ Description:	A file for requesting actions including=
 enablement and
>  		disablement of the producer.  Refer to
>  		Documentation/admin-guide/mm/damon/usage.rst for more details.
> =20
> +What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/perf_event/{type=
,config,config1,config2,sample_period,freq,sample_freq,sample_phys_addr,pre=
cise_ip,wakeup_events,exclude_kernel,exclude_hv,single_instance}
> +Date:		Dec 2026
> +Contact:	SJ Park <sj@kernel.org>
> +Description:	Perf event attributes staged for an 'hw_sample' report
> +		producer.  Writable only while the producer is off (-EBUSY
> +		otherwise).  Fields mirror struct perf_event_attr, plus
> +		'single_instance' (1 to open one counter for a system-wide
> +		PMU, 0 for per-online-CPU counters).  Leaving wakeup_events
> +		at 0 arms with wakeup_events=3D1 and watermark=3D0 so Intel
> +		PEBS delivers samples through the overflow handler.
> +		Per-CPU mode covers CPUs online at arm time; newly onlined
> +		CPUs require disarm and re-arm, while offlined CPUs drop out
> +		of cpus_armed.  single_instance mode allocates per-possible-CPU
> +		rings so PMU migration across CPUs does not drop samples.
> +		Arming requires CONFIG_DAMON_PERF_SOURCE.

[Severity: Low]
Is this description accurate for sample_phys_addr?  struct perf_event_attr
has no sample_phys_addr member (physical address sampling is the
PERF_SAMPLE_PHYS_ADDR bit in sample_type).

damon_sysfs_perf_event_alloc() initializes cfg.sample_phys_addr to 0, while
dps_validate_cfg() rejects any value other than 1 with -EINVAL and
dps_init_attr() sets PERF_SAMPLE_PHYS_ADDR unconditionally.  Users following
this doc will hit -EINVAL on arming unless it notes that 1 is required.

[ ... ]

> diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
> index a870c5e8fd6ca..1c6f5981c086e 100644
> --- a/mm/damon/sysfs.c
> +++ b/mm/damon/sysfs.c

[ ... ]

> +static ssize_t stats_show(struct kobject *kobj, struct kobj_attribute *a=
ttr,
> +			  char *buf)
> +{
> +	struct damon_sysfs_perf_event *pe =3D container_of(kobj,
> +			struct damon_sysfs_perf_event, kobj);
> +	struct damon_perf_producer_stats stats;
> +
> +	if (!mutex_trylock(&damon_sysfs_lock))
> +		return -EBUSY;
> +	damon_perf_producer_get_stats(pe->producer->perf, &stats);
> +	mutex_unlock(&damon_sysfs_lock);
> +
> +	return sysfs_emit(buf,
> +			  "submit_ok=3D%ld submit_busy=3D%ld submit_inval=3D%ld no_addr=3D%ld=
 no_ring=3D%ld\n"
> +			  "ring_dropped=3D%lu ring_hwm_max=3D%lu cpus_armed=3D%d\n",
> +			  stats.submit_ok, stats.submit_busy,
> +			  stats.submit_inval, stats.no_addr, stats.no_ring,
> +			  stats.ring_dropped, stats.ring_hwm_max,
> +			  stats.cpus_armed);
> +}

[Severity: Low]
Should perf_event/stats be a stats/ subdirectory with one value per file
instead of emitting eight mixed-type key=3Dvalue pairs across two lines?

Documentation/filesystems/sysfs.rst expects one value per ASCII file rather
than multi-line mixed-type key=3Dvalue output, matching DAMON's existing
schemes/<S>/stats/ layout in mm/damon/sysfs-schemes.c.  Merging a single
multi-line file locks in a sysfs ABI that cannot later be split.

Separately, the perf_event/stats entry in sysfs-kernel-mm-damon omits the
two-line key=3Dvalue format and five of the eight key names (submit_ok,
submit_busy, submit_inval, ring_dropped, and ring_hwm_max).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217210002.4291=
1-1-ravis.opensrc@gmail.com?part=3D5
