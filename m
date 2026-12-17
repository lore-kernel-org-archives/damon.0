Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541888;
	b=V1R//RGxyOuYeb34ID8bNOCcatOnFn8pA8387p6E3tGomBavpqCFZgSmy2sr7+WNr7hJ
	 RojZrtT6vPDNG8O409gO9ZKvpeAEMN7OlWGnOlUdBCJ+aRkbWaaBLWEAYnXDx6bD6b6MJ
	 Dz2birfIpBE85wRqWmakX6uBCoD0R+0SOGZrlEJXEotrHgtdNwpAaJFdEy6v+WO3A5GB6
	 oOkOkCGPNfZKmQpSm4U3uYZWllqqqQ9yEBcIJdznjuwKY7TkCZjHetkJuVNmERjzJ/Rt7
	 1/Dhby6Mb5oxutaLhrUa0n207vpfHKn6q+r5G/Y1KMQuyyOahyBgvbhmRawn3JZuMtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541888;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0eUbH9dxX7qXUlxBoy7Md9dfUW/PX1evNEufgB+Vby8=;
	b=s+/7dLExVvy87fj0Zv2TSq9Ug6G2m6fmQDvHg0rFiL+9dOEwNXNYfYU74keZjQa0ONI3
	 P9bi3dp+xfhFkcTvGJKLfSHV+ew6h4STIyW9sBAZ1fPASS+st1gjIHebsahRmz4cLm78B
	 U8cgOVXZtIANgkyvqhqHZ52EvCDpyh/Jcjy6sjW40f8hppsC5fiWg7gWkBD6oXIfQf2Lc
	 xVtvXNUDuY6JdOlVhQcdTiz2wOz93QlGkXlDoFqdZBr1dTZ2En9L8iWJbAFxzFPBXADiT
	 IOks9rFOn5YvbOim/97+gRolDkJvr7MlbnVAfHIyuWNI6GbpZ5IwrGiV03CigVCWGUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHLOPrO+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E783606A31D
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 21:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHLOPrO+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A04661F000D9;
	Thu, 17 Dec 2026 21:11:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797541888;
	bh=0eUbH9dxX7qXUlxBoy7Md9dfUW/PX1evNEufgB+Vby8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JHLOPrO+TaaoBllFcbSBxd9jryuwG3Mdl13P1GVCOJAMbXYgEzdWmVcuK9KMRV8bH
	 UIwxwAjaU0aAa3PeGMRW2wmMQQ43kkBVashRxkZKiuXVzfiHVxkzTdcdgDF0ta6Bx6
	 vSRyT4bHxHET9UZCQX4juO7ucHugY2qm/NXe9VYIvz8i+G5g9qBjrx9vgqkD9aQLs5
	 tiG9u060KYNVOyJzsuEv4rl6pFNW29KPPdKRBFr1QkEX8p8cobZkzjclHDNgAKzzCc
	 rmWUXK7x0mC34K8KURyqL810p3xHLoWFKUPtchjw4KkfeefkF4OfSMBKQ4hh+JZKhX
	 H8StDlSdjCjow==
Message-ID: <sashiko-outbox-276225@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 1/6] mm/damon/core: publish report queue slot
 before advancing tail
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ravi Jonnalagadda" <ravis.opensrc@gmail.com>, sj@kernel.org, akpm@linux-foundation.org, dave@stgolabs.net
Cc: damon@lists.linux.dev, linux-mm@kvack.org, gourry@gourry.net, rientjes@google.com, weixugc@google.com, corbet@lwn.net, bijan311@gmail.com, ajayjoshi@micron.com, honggyu.kim@sk.com, yunjeong.mun@sk.com, akinobu.mita@gmail.com, lianux.mm@gmail.com, kunwu.chan@gmail.com, jic23@kernel.org
In-Reply-To: <20261217210002.42911-2-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
 <20261217210002.42911-2-ravis.opensrc@gmail.com>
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
Date: Thu, 17 Dec 2026 21:11:27 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm/damon: queue->size guard fails to protect NULL or uninit
  reports
- [Low] mm/damon: missing Fixes trailers for report queue concurrency
  bug fixes
--

commit 9cde8357f694f0ab75b173e9d16cfd4236d1ef0e
Author: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

> mm/damon/core: publish report queue slot before advancing tail
>
> damon_submit_report() stamps report->jiffies before acquiring
> queue->lock and increments queue->tail before writing the slot, while
> damon_report_exist() walks backwards without a lock and reads the slot
> fields after read_seqcount_retry().  Once the ring wraps, a concurrent
> reader can start on the oldest slot being overwritten and stop early on
> the stale timestamp, or observe torn fields if the slot is recycled.
>
> Stamp report->jiffies inside the queue->lock critical section, write the
> slot inside raw_write_seqcount_begin/end(), and advance queue->tail
> with atomic_set_release() after the write completes.  In
> damon_report_exist(), read queue->tail with atomic_read_acquire() and
> snapshot the slot fields into locals before read_seqcount_retry().
>
> Also return early when queue->size is zero so callers cannot divide by
> zero before queue initialization.
>
> Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

[Severity: Low]
This fixes concurrency bugs in damon_submit_report() and
damon_report_exist().  Should this include Fixes tags?

  Fixes: 00ddb525d45b ("mm/damon/core: introduce damon_submit_report()")
  Fixes: 9a4b9d065801 ("mm/damon/core: use damon_report->seq from damon_rep=
ort_exist()")
  Fixes: 69f4e0096203 ("mm/damon/core: make report_queue->tail atomic_t")
  Fixes: a0785a457720 ("mm/damon/core: make damon_report_exist() lock-free")

> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index f0506aa22b28f..911d7737c7b5b 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c
> @@ -2710,21 +2710,34 @@ int damon_submit_report(struct damon_report *repo=
rt)
>  	struct damon_report_queue *queue;
>  	struct damon_report *dst_report;
>  	int lock_old_val;
> -	unsigned int tail;
> +	unsigned int slot, next_tail;
> =20
>  	queue =3D &damon_report_queue;
> -	report->jiffies =3D jiffies;
> +	if (!queue->size)
> +		return -EINVAL;

[Severity: Medium]
Can this guard (and the matching check in damon_report_exist()) still let
callers dereference a NULL or uninitialized queue->reports?

damon_init() sets damon_report_queue.size before allocating
damon_report_queue.reports and before initializing each slot's type and
seqcount, and it leaves size non-zero if allocation fails:

mm/damon/core.c:damon_init() {
    ...
	damon_report_queue.size =3D 1000;
	damon_report_queue.reports =3D kmalloc_objs(*damon_report_queue.reports,
			1000, GFP_KERNEL);
	if (!damon_report_queue.reports) {
		pr_err("report queue alloc fail\n");
		kmem_cache_destroy(damon_region_cache);
		damon_region_cache =3D NULL;
		return -ENOMEM;
	}
    ...
}

A caller running after an allocation failure, or concurrently during
damon_init() (such as from an IRQ or NMI context), sees a non-zero
queue->size and hits a NULL pointer dereference or uninitialized slot
fields.  Publishing damon_report_queue.size with smp_store_release() after
the slot initialization loop completes, paired with smp_load_acquire() into
a local variable in both functions, would close both the error-path and
ordering windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217210002.4291=
1-1-ravis.opensrc@gmail.com?part=3D1
