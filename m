Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796436539;
	b=EenFn2md5a0nNu1cganHSji0OJmXoJE++vFDjafjL+eChet29e9IKMQ1yIQbyAkT1hQ7
	 McjbyTmipZ3JyQfDbpCtWk8Xt0Bt0LYIoR8Wu4d5bz48jUiVBXtgHXtKdxXOM+YGd+M2I
	 NrWunBTh1DR4yjrCsQU86urNJb5aqFFKV2aLQnlbeFEG4Ir5OWeAKmFpp4upDLPosUaLg
	 HI8l4+SkrH2XsOgoiQiuPMiTZuzvKI2+T+Tu0s08RYGPDNmQfWA435TsiVFPlWfvXdrVp
	 hXDXks5m0Z6z05Nk0z0/dTkyHgwM03x8SS5n30gurpn1+oXVzB8W+6qM32nsSr3H0vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796436539;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=bgY3/5jGlPOiZ+llURop32SHNGo15xlD9XcypffEheY=;
	b=TVmeU3hi7F6rTn6zZ87RMa5TP++Ov6lj1Mgo9Dn7gyJoUMHLg0yTDKYjYD8I8SRw1uWI
	 p3zelBjSSYiyZ29/hpCDfmqcKOwL3SUMwiXhG09sAh3011l2MFeVqBZsrKvDiWe/aD1zf
	 YlFUvRX+PqJOb2GlUjEYu6WPuyZO+5RTXl7MXRUsC4ZqNElnw6aVbCIYUZ9xIYIh8iVrT
	 TjddUoE8gXHW713cZA67W9C3wtIC0zXshosjeG+xMDrLmSPhwVM7CiebXQYPDafFAVjip
	 IaLTzUFeNc80lNx2G2DZ87w+BuZRkqk0F0/qPMfnKIXxP7GARhHiE0meFBCHwPapW7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqgNR3QZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31E3606A322
	for <damon@lists.linux.dev>; Sat,  5 Dec 2026 02:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqgNR3QZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A3AF1F0092B;
	Sat,  5 Dec 2026 02:08:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796436539;
	bh=bgY3/5jGlPOiZ+llURop32SHNGo15xlD9XcypffEheY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LqgNR3QZRDZqg0xOrttw5G3nDhto23/CYQ9P6Q9qdsk9zHED3TF/aAIAGk/SR39Qw
	 cAt3Kx4dr3j0YTzB51yO4QYj9+O/FkrdMtMPeDFjTY+quW3FmAHQVznQgJsM+dPfv/
	 zC+S0qW+zOrGexKbtCayflS59VLbcluodFZnlvMXpJE1XIp4+ASEWh4winXp9srosJ
	 s8uaD3RC2bY0bMCIMzKnI5V0dp9CLMxZRD0xZ4ZPomycjBE9imHRrzH+5t/K+kIxjk
	 bMigpCNlYSAFSFeBbjcwK5uZvOVk5TnitrOr61Tv+zYsLfJhObUBsJZXx+Gxs8gXMl
	 2WphCWhMbtadA==
Message-ID: <sashiko-outbox-250927@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/4] mm/damon/paddr: prevent address wrap in action
 walks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyuwon Cho" <kyuwon.cho@skku.edu>
Cc: damon@lists.linux.dev
In-Reply-To: <cover.1796405525.git.kyuwon.cho@skku.edu>
References: <cover.1796405525.git.kyuwon.cho@skku.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 02:08:58 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796405525.gi=
t.kyuwon.cho@skku.edu
