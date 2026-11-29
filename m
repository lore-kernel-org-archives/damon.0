Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795979431;
	b=S59hazwp4W6g7/rRQ0JIyay0K6Iz3IqIMmedJ02Y2N6DJv6qi4Zsfu40Z6CpNCw/HBoI
	 qx/t+OzUqpNcYidQXOaxDmNZCkAHX15l0ttAp59FFCjzBoulc2BBQWggLxQF+5FDFGroe
	 tsyzH0b4HRlMe9C10XwaSGW4qIC3PnQTIppGOpKmkgvDkfXxYkyHNpRwEjGxQI6vkNPdn
	 WEe1ctIncZg3/8rnJiWr2XpGFlTphqeZQrSqTvZoSBY2KAKl1cMetWbmOjPZLWOcOmkNi
	 IuwTNcG9Y4//LYXGGw00KG8SoR8Czrj4ri4bokiY3kXOqCqnriLQwMEHC5miBOotbcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795979431;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=A4l7P8VqyIh0JJHCNPUcfEjTHJEUH9p41PIH4/QtUCg=;
	b=U1JcM8CqQH84yE5EeQKK1PIuNjB8YQvhYl/gNq9Oi39g3ZckOM5Qeill/hjYy1hvCKca
	 e9jYHQJ2ywS/p6R30nbC9VTtqqWYI9zyZJtgTI7yGi+i9HzwGn44T90RuU1/OaemT8NdF
	 MB5sCqQBpxyTl/lklcTvruRZbObKawDamlGEbjo40sIAT632ANXjHgmj2APv9gfpTVuZa
	 yN9ZgyiHX9eHoRsD3NIecuhOCr+Y1pfLfF42FF1k04ZdjS6UC1yRXOFk4DcOiptGSxRUU
	 18MVHbFGMdl7vqtv69mJe/Etf0pNZaBAYAKxN9w6f3w/P7aWKvBalTAh15CRp4oaK/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lq3aszQR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC5F606A33A
	for <damon@lists.linux.dev>; Sun, 29 Nov 2026 19:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lq3aszQR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0F071F0089B;
	Sun, 29 Nov 2026 19:10:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795979430;
	bh=A4l7P8VqyIh0JJHCNPUcfEjTHJEUH9p41PIH4/QtUCg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lq3aszQR9CMmTvSod6ZIeGnWYa99quNQv5Ck7RoQGbbaQkdgg7kPt3ESEU2UeTc2X
	 txEeVE2A/uf5NmRMPmj4GRmWqeEpmeWPGoIQg2EU1fvhygm2M1cj95tMry5BKMkf8x
	 EDfFiGMAXpJg1RX8eGG5Qq0DxDyJ39tlVwbH+dUumsyl3Xaujd//PkvoaCBGGAQGnR
	 +fGgvvChQDxRD6A5G0wwxrvBSPAFkcku+F3+r9ItztvBpC+MMKekiZg8aRg2CQDhHw
	 fpsyWK+mB0TGAjIZlpYXPWp18REXvBS1BPvT/20RKNFfq9iWduh9svA49500USNENg
	 v4JrfxcpZHVfg==
Message-ID: <sashiko-outbox-239941@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] mm/damon/Kconfig: update documentation for features
 and kunit scopes
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: damon@lists.linux.dev
In-Reply-To: <20261129190821.91390-1-sj@kernel.org>
References: <20261129190821.91390-1-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 19:10:30 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129190821.9139=
0-1-sj@kernel.org
