Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318267;
	b=CGv9RMW1Ho/Uvmf9icb+u5JfSp7xW4HGQBNCYRCP9Y65QJ1VXgKA+o+zUlFUC6ggOZ+3
	 A2QCbQbScEO8MUsfFcWZM8FeigsuxgZn29P3MmaKI5DDhIo+++k28PjLXoqOPqtB8oOED
	 2mG8FOX8dt0BVYjHcgLTM+zhLH9ykwg2SMWTwDVP3eRGHwPyUR0BuzldsPbQSDDagxeu2
	 KHBFxYQsWkQauemS4nsUUjhzwtoqoiQmlwMJAY9Ab0yHCesO7N5ZK7x+DgR/p9jv47oO4
	 PUKngRzB01Bo2eq9kgoGVk4rnMWYknDIewmC3QuwA3QkeoZKQDxMfgeWBKDrsSdcjhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318267;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=BnLlfe3N69MWTSrKyAk87VsRwBJqHimtIuAcluWur+0=;
	b=U9j4/fRrYcXs+/A8/rjABCqPvueHh7V4f7XzagahFOvWAVc+Vv9/Y+2Sl0lFmItXRgl1
	 //MEBl62rM0gQQsLjHmGMcyXd96Q6MjmDmnNfb4BKh/cd/UDsindvD0+cYesPqkXDG3m0
	 +lu2wKEzDbGhzgjhgETlTXRjfPqvoOk5OPHpSK8wp/grF2aCXU3FzX1juZ+2h0QlJd2dk
	 cuyC1wsXGRL+zMtoiJ8kKMoIjj9mBaGbDyKE6y0Hi95gthndLdqLS8PAMFKXLsLcaLviO
	 BN9rcz5aSsoGIPTN7d+IxmCC7rYYYyq6nrdgiQgpexLxieH8E3QxkcMB48bkwQOclRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsiniJeJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B29A60A2606
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 17:17:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsiniJeJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF13D1F00933;
	Thu,  3 Dec 2026 17:17:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796318266;
	bh=BnLlfe3N69MWTSrKyAk87VsRwBJqHimtIuAcluWur+0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fsiniJeJXRsmtZ362LQQ34vTWYhKcGpQmvDlD3tODbFEwIzQkVhvmQLNHWUqXaNnr
	 tZ9+zwKTAgqzM0KNiZaiFVQFZTwGgTru5IRnfl85UXLI4aQ/ERQghADxow2EU+CzNG
	 dzEFYEIc+5c06bLO6PvuXrrG4ihxwtkmmbhNj5g+W5OOv1QQeKboCtbMvCkvBLzdjf
	 Qkzn038IhLnt4k+PhdDeE2aEaO51lj6nhVi2gHZfHfJldP890HMcGI7gjiTILbct8n
	 HP1EC0C0FLQRuroAf/+INN8oGlGE1FmBYtxJOsW0XWZddWjLwF3rnb8ddda2GTa485
	 HEEWrNMWX0wRw==
Message-ID: <sashiko-outbox-248248@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/damon/paddr: prevent address wrap in action walks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyuwon Cho" <kyuwon.cho@skku.edu>
Cc: damon@lists.linux.dev
In-Reply-To: <179614474316.1073623.13833808548597202010@skku.edu>
References: <179614474316.1073623.13833808548597202010@skku.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 17:17:46 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

> The physical-address DAMOS action loops advance their cursor by PAGE_SIZE
> or folio_size().  A region whose converted end is near the maximum
> physical address can make that addition wrap to zero.  The loop condition
> remains true and the DAMON worker scans almost the entire physical address
> domain.  Control operations such as damon_stop() then cannot complete:
>=20
>   INFO: task test:117 blocked for more than 10 seconds.
>   Call Trace:
>    __schedule (kernel/sched/core.c:7437)
>    schedule (kernel/sched/core.c:7529)
>    schedule_timeout (kernel/time/sleep_timeout.c:75)
>    wait_for_completion (kernel/sched/completion.c:153)
>    kthread_stop (kernel/kthread.c:760)
>    kthread_stop_put (kernel/kthread.c:781)
>    damon_stop (mm/damon/core.c:2207)
>    kernfs_fop_write_iter (fs/kernfs/file.c:345)
>=20
> Calculate each converted end once and saturate every page or folio advance
> at that end.  Apply the same cursor handling to pageout, LRU deactivation,
> migration, and stat actions because all four use the same open-ended
> addition.
>=20
> Fixes: 85246435b249 ("mm/damon/paddr: support addr_unit for DAMOS_PAGEOUT=
")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179614474316.107362=
3.13833808548597202010@skku.edu?part=3D1
