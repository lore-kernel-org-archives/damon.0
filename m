Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434231;
	b=QnaQuC4XEDucunPpFgAIP3V9sQRSw8UV3qx89Gxlsw6Tg/GVgiPduq65xX4c2LFI05J/
	 1MAYihnNLO1WxNslxr/tp8kRVb9GQL7TACGZN6alm4NW3i+Rw8ubhRP46lVX3DZIjPP/a
	 Kckkfa9LFLtcKqmI+4kpsk4LbqcSm+7jbrMvAGiU7N0ZO2xqCUR0cEsNsgAEiVpFlcWiO
	 Ga9fNBeLVvtjrYY2LltUBCttCeL8SrzA33OTPopGOiJi7EQQKNk+ipBALTrZprkwHnopG
	 1XRYHcoZJPr837sKdnTxh6Kif2S5/wUtFQwuuTf/2I/x3jpt1ckwLpgOSH619nLDgPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434231;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ct+fA3fO6OoJk8WiXTveyhIWgg51y2j49Ap5coy1cgU=;
	b=u9ONUXsLb23uE5p3ZoVrNfwEmX6rEJb2NHdpwzyDeXdrH/D/N7kWI7Ri2XGPayG0Dsoy
	 Khpigt2I4MIuldw3eip69PuxfF0kiuF8inLNDLIkDicD0YHl9yisqXbG4hqgLBZawT/5l
	 ImacxrCFD+Z/j9ykBr1gbZnKfzw4Q/nlJ4CNicSZEfwTtiXPymXCe2redSsTa5kPnbOT1
	 NWFUolCJgh1E3m7BTiBD1OZiNthClnlc6GRrizNpEVLYvD5lod4QxDiPuNsr6/QLLjku4
	 JR72notHc/8SKOUAiTkaZ3v/4rfH8u3ybot4Xd/5XJDuiFji0mcovbunnwqt7XMeUWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NN7mDCUq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B87CD606A320
	for <damon@lists.linux.dev>; Wed, 16 Dec 2026 15:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NN7mDCUq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29E2E1F00936;
	Wed, 16 Dec 2026 15:17:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434231;
	bh=ct+fA3fO6OoJk8WiXTveyhIWgg51y2j49Ap5coy1cgU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NN7mDCUqEtwwwslUe6B2ijcCzbAQvkJzGan0d5aMYhJriBSNeDZ/v0ruHYCs2eicf
	 76K/ktL0ZWaZ9wEJ+TC7oH1nipNYd+1NOSVDirKn31MuDBjhGgJtnCSpR2qQfU6OFJ
	 ChQozpnPA5Esn5eHlKXJV7TO7J8V82IwpT2BYTNGPEgOEJ1qQZqUBqV6IncGuLRFeg
	 YRIz6MtrUq3f4np17IwMAMVZZ1V+lAyClcMw28rHDrhAGOJHRVoC5HsBn8Dpgvz/Ki
	 ONxtvcUr9wGoql2LZVtoOXn49xVTSv48L1f/l34o+Gem/3IEz4uZsWy1Iqp+wnsIPW
	 lWZYEcqY59HVQ==
Message-ID: <sashiko-outbox-273283@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y] mm/damon/core: do not update stat for core filter
 rejecting region
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: damon@lists.linux.dev
In-Reply-To: <20261216151048.119837-1-sj@kernel.org>
References: <2026121611-trend-undocked-a1e4@gregkh>
 <20261216151048.119837-1-sj@kernel.org>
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
Date: Wed, 16 Dec 2026 15:17:10 +0000

> damos_apply_scheme() update stats for regions that were unable to apply
> the scheme due to the quota.  Those are counted as tried and failed.  It
> doesn't update stats for regions that were rejected by DAMOS core filters.
> Those are counted as not tried at all.
>=20
> However, the DAMOS quota-driven failure is handled before DAMOS core
> filters.  Regions that would be rejected by the core filter can, hence, be
> accounted as tried and failed.  As a result, users could show confusing
> stat changes.
>=20
> Fix by handling core filters before quotas.
>=20
> The user impact is not critical.  No crash or leak happens.  Only the
> DAMOS stat could occasionally move in an unexpected way.
>=20
> Link: https://patch.msgid.link/20261129185631.89391-1-sj@kernel.org
> Fixes: ab9bda001b68 ("mm/damon/core: introduce address range type damos f=
ilter")
> Closes: https://sashiko.dev/#/bug/linux-9c51890e-a25c-4534-afab-ef33f22a9=
557
> (cherry picked from commit 3bf51e1c8407258d5560bd0be4d480f26697a6d9)
> Signed-off-by: SJ Park <sj@kernel.org>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Signed-off-by: SJ Park <sj@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216151048.1198=
37-1-sj@kernel.org?part=3D1
