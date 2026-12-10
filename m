Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915291;
	b=aeSy1HATClP2r+aqIokqEnt1n2XpbTqGmXYCqC4CFh+hLbQfYy/im9CvBmGXpBPqpSrO
	 SOrPqhfy6qO7PQSYKsM6h6OnCrxZ57dZNKK/i7DZD5tYBu5xRddblPN7iQ3+MGcvbGC85
	 Sse9uVkhjUraLipFpMVc9dx250hSVtw903kaA4FHQ4gunewoHvoDukTbuhyM5WimCnQ91
	 olS18vJuRTHxOhy4XINmj1Z7tJqQkGSML4wnpoI089ILon5ejhe9qUStJVRUbdocBy/FV
	 JTZlrDEm2USRnKPpb2uRFiiyV3zn3ySgPNKV5aFstC4kUI4GH3pVqMt9FPqekCR5aHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915291;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y6DEl/XY0jI+d6MwyZdWthDWJnfeOQXYz7XZksQaRLQ=;
	b=fVvEXqk8YB8pM8MpTLUFfVjebguubyAoscYUI0dGlf5+0RGC0xyO6aNDHiTfJcZa8NCv
	 gmyJgdM12GWMmpqU3fjxD0cXZlCCVRd8wetV+z/8lkE0mTqAakLNMT6PxTzMC6hImOi/c
	 aola3JvPkAs3BlpsEZVMkM+HMzMdxXh2z3YaVRw+ZS8DIqlKvUjU8bSIm6x7zYIs76IQl
	 56DGGs0C6qdrvoVun0uSYRxRLTtGjgDPmzn2MifRaS38GQcLjt9ADMADPDVBttZaqU9Ch
	 ZEW26SsO7c+IBkaXWwGyNl+qFTi7YGAGuOS+xGn/ZyYcXUOlPCVC6k0nb3v7VtuPOTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FOqjBEp/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253C4606A31D
	for <damon@lists.linux.dev>; Thu, 10 Dec 2026 15:08:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FOqjBEp/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEB0C1F0092B;
	Thu, 10 Dec 2026 15:08:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915290;
	bh=y6DEl/XY0jI+d6MwyZdWthDWJnfeOQXYz7XZksQaRLQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FOqjBEp/SuA0V0vfGHjLeTuEzL3PCiKwaP1fBSpXG+7OU2OSu4sIPsWcgh7gy9392
	 Fm14jSgFR05oDOc7WohV5u29FZriJEZN219LOufSWFM9Lco0aOOaPadRt26q2jt/rH
	 L/dBlQW+aTEnPWJazb70dzklHoc/ulmzRVRxPSD95CV9vXYMzwK6sMf2Yb67xzAZAE
	 xmHNjOSQr4wfbMFPGk6t7z2EHzD6aFZMAzyAOdkX2+Q9Va76MA5ts9SVgFtaFWQ8td
	 IfzeuihTdzG7hN9nPtAtEyPdbowSwwl6xDUgBzXfBL96WNrPzGboNNxh57JQ8U0gEV
	 UeLEweuvwGNiQ==
Message-ID: <sashiko-outbox-261395@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.18.y] mm/damon/core: fix damos_walk() hang with zero
 watermarks interval
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: damon@lists.linux.dev
In-Reply-To: <20261210145739.98617-1-sj@kernel.org>
References: <2026121005-tint-possum-62ac@gregkh>
 <20261210145739.98617-1-sj@kernel.org>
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
Date: Thu, 10 Dec 2026 15:08:10 +0000

> From: Yifan Feng <evanfengff@gmail.com>
>=20
> kdamond_wait_activation() cancels damos_walk() requests while all
> schemes are deactivated by their watermarks.  But it returns without
> waiting when the watermarks check interval of a deactivated scheme is
> zero, which is the default of the DAMON sysfs interface.  The kdamond
> main loop then runs with all schemes deactivated.
>=20
> In that state, kdamond_apply_schemes() finds no scheme to apply and
> returns before it calls damos_walk_complete().  The walk request is
> neither completed nor cancelled, so damos_walk() waits until the
> watermarks activate a scheme again, possibly forever.
>=20
> For example, with a scheme that has the free_mem_rate metric, zero
> interval_us and a high watermark below the current free memory rate,
> [ ... ]
>  mm/damon/core.c |   10 +++++++++-
>  1 file changed, 9 insertions(+), 1 deletion(-)
>=20
> (cherry picked from commit c66912d6e0beb291786154849f4ab69901d1e607)
> Signed-off-by: SJ Park <sj@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210145739.9861=
7-1-sj@kernel.org?part=3D1
