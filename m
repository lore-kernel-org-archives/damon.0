Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581454;
	b=qoHdGwB+NbO8hq0Sq6q5rfn0HkPFuSZk86BgqGkD3BrUSLAKeT32MzeLVY3b5jnlXBnG
	 XJLbkqPJPORkceBCGNgjyYh0ElkxLBl1/4TWQZTAhKVqO5llFTjevchB2WaUa2MCPGSPu
	 t2Bf8EIarq2bTtCiJuIayCQ0ElakujerfkNozRIzFLfTKnrO+YO/5QXZXR71LLIanc2Xr
	 aqzq2zEMRPKuJOa8IMW0ZYwuWE8Mgky7V6jkJN2mpPUTVaj9xqrPMtNXEe8TxVOCRCHg/
	 Xii1PdL+BloOISAzQR2F0Ty8yDn6xngXvQYV1um0CdZD6OcpFs3lWTh3E2A7e+M0q7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581454;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9yOXKnslgGjlJRdvLlQpd3kctqiM975K4YyLRF1lZ/8=;
	b=5cVSIYaNro64u/HdhimFXyHR9jfSv1rtIL+MamtJJwlKA9gW1MJwRIhGG52IWZXk6hHD
	 NEahaOBjS/LSallg/HYTPB9HVlQrtWxRMvVq3CvxitU0lRRlZk0sT/ZCkeX9VGRmNzjDf
	 /6LwmrZndomgYMchJQRb7qL8ESWejwLKx5FjufGt2PF3oH1xt0IdJ7en7/v9palFUeQO/
	 m3bfTNvngr067LZdK6iZdU6DoXPfyv7tcEuYexPBhhRFNMda6Dl3iDeZ5FjMniQXv8IsO
	 72D2XeDj8hO5S3dmQbKuRv1ITiuxnizny9RPcjQC7BnBs6489EjcJ707kBliMLoz/ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5hQnY+9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79428606A321
	for <damon@lists.linux.dev>; Sun,  6 Dec 2026 18:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5hQnY+9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF2A51F00A13;
	Sun,  6 Dec 2026 18:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796581454;
	bh=9yOXKnslgGjlJRdvLlQpd3kctqiM975K4YyLRF1lZ/8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P5hQnY+9sWAYYwiKkvOw6366faDCTZyR6MkeInK7TTLi6XloAGNBNo852Vm7OS1wb
	 BFkYfLIfQ2M5bjxyCI6w1IVX4g3dcpbdFJ+ozYLY83samUqVwlnlcdqr3wPEa5RvCF
	 N8Rt8aD+fbfmERsgq4Sy6+2DVOVVxBCsrLHy4HFpYsbZqG21dXYH38uGFp+cGNurJz
	 a/ny1SU7S6ibGKdomeVFhjE+LTUYrSBpFGSAfVOYoCfl6OL8xHRluV++58gALv49dy
	 sCweOOXQA+llnQb9200lmudBRDXLEbP4Tmvh7bohkb6Ds71OMl40LeghhIq8j26fq6
	 96d7v0+LNkk9w==
Message-ID: <sashiko-outbox-252699@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] selftests/damon/access_memory: disable THP for
 deterministic access pattern
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Enze Li" <lienze@kylinos.cn>, "Shuah Khan" <shuah@kernel.org>, damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261206181216.85373-4-sj@kernel.org>
References: <20261206181216.85373-1-sj@kernel.org>
 <20261206181216.85373-4-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 18:24:13 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/damon: missing Fixes trailer for commit b5906f5f7359
--

commit 6bf6f489d2324f25bf5fcc8b2ef7665236e72526
Author: Enze Li <lienze@kylinos.cn>

> selftests/damon/access_memory: disable THP for deterministic access patte=
rn
>
> The WSS estimation selftest always reports zero with a 100% error when
> the system runs with THP=3D'always'.  The reason is that DAMON clears the
> page table Accessed bits but does not flush the TLB.  If the TLB still
> covers the whole workload, the CPU never walks the page table again, so
> DAMON sees no accesses at all.
>
> Commit 891d206e27dc ("selftests/damon/wss_estimation: test for up to 160
> MiB working set size") tried to fix this by making the workload bigger.
> That only works with base pages, though.  With THP=3D'always', khugepage
> turns the workload into 2MB pages, so even a big working set fits in
> just a few TLB entries.  TLB sizes also differ a lot between CPUs, so
> there is no single working set size that works everywhere.
>
> On a 4 vCPU / 8 GB x86_64 VM, the test fails with THP=3D'always':
>
>     50-th percentile error 1.000000 (expect 10485760, result 0)
>
> Setting THP to 'never' makes it pass at 20MB:
>
>     50-th percentile error 0.001758 (expect 20971520, result 20934656)
>     75-th percentile error 0.002734 (expect 20971520, result 21028864)
>
> So make the workload itself predictable: turn off THP for access_memory
> with prctl(PR_SET_THP_DISABLE).  Then it only uses base pages and DAMON
> can see the accesses no matter how the system is configured.  It is a
> process-wide setting, so one call before the allocations is enough.
>
> Signed-off-by: Enze Li <lienze@kylinos.cn>
> Reviewed-by: SJ Park <sj@kernel.org>
> Signed-off-by: SJ Park <sj@kernel.org>

[Severity: Low]
This fixes a deterministic selftest failure that has been present since
access_memory.c was introduced.  Should this include:

  Fixes: b5906f5f7359 ("selftests/damon: add a test for update_schemes_trie=
d_regions sysfs command")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206181216.8537=
3-1-sj@kernel.org?part=3D3
