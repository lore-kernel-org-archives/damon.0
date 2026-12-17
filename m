Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541535;
	b=WqCuUzmiA8GaAum8uHOuwURIvCbFeAnxX46dTDiAxkVG2Z2+h154WK5Z13XotNd726Wa
	 V5LElU31cgCKcu5RlSnGJwSsdUEHmmOkWSC1Tkdi2HMCeJ/rqOJq12T2kLZ8Xz6rPpydx
	 r+aG8HryDsqv0FLCAUQUtkKtrvYiD5T429j66+MMMwT1c4+eJiv47nl4FtcAReTPoYd7X
	 wcobenccv3dtb9I507BU8GaH5rL+c0oS6sKt3k3A7AJAC/NvD9cTzpSzBgZ4KxKaqsGZF
	 GF+qp7bAfOz4eSKhOzAHoEIEreAlzPTVyG3a1Xo/xGejYjwAq1/n8PDVX7jBwfDeqGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541535;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S9YwzhZ0oRyXBq45c4DGzZHKnSgxdORdhiaypEi3SyA=;
	b=SBdcc1ZPjTbNPK7AvCrhTp4ayUFr6fNaQ6/vHtE9SBBB3ooxYYTZxTRDWOWJzZWnFsWm
	 8NIL40GRpuQkxDxyMkZT5fA/SDB88Kpa10sg7644UCYL060v87DgU+iyK0E1X81IPM+iy
	 Jg901qLJJWgwo1BO6pB/QPNXv+602rbPJdiO1J4aSr3YQw5B8Dh4/saZX1IO72b96eP9q
	 I/ggIVM6Y9jf3H4m1nIlgpQPcXWItGpcXZzKLdO9Gvt/rdPZvlXbZm4lURDDnZ8Efq3UX
	 ZW1fT3CqujKt1Ym/UP+9DHPmDxo+uKY7d+RtQZ5e05ebnKrvsYDicRpvhwSQ0fBUkiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TEB4jeiB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5249E606A31D
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 21:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TEB4jeiB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2C001F000D9;
	Thu, 17 Dec 2026 21:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797541534;
	bh=S9YwzhZ0oRyXBq45c4DGzZHKnSgxdORdhiaypEi3SyA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TEB4jeiBoTuABc6Vql5au3uESw6PD8DHK4JpPvaPw2GzZblkuJlwN6FKupDQCuEMV
	 zxGE2iaJjRtBtDYJmyBjsaVxHy5PD1VYi2ePr6nO4tXR75xk1178Qea9hpnsKzhtFC
	 10653/AwopAKHKNxIynSQqTx2nUvp9YklJXeHrZOh1AgV434TcgTTqkM9BwqOcJ39T
	 969gHAAQ61tfhPhh4Qow84SKTzSxO7ueFqE5q28OIilnFJU63t/CmoTnToJJUWB5sD
	 svXPIJOcec83kWyI2kY3cZyIgOEcH7bszWncpdBidElcQOyufIWPw6s7iCxcyhTVO/
	 mjcp/2j8VuZ2g==
Message-ID: <sashiko-outbox-276220@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/damon/core: apply probe_hits_wsum filters to
 node_eligible_mem_bp
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ravi Jonnalagadda" <ravis.opensrc@gmail.com>
Cc: damon@lists.linux.dev
In-Reply-To: <20261217205833.42732-1-ravis.opensrc@gmail.com>
References: <20261217205833.42732-1-ravis.opensrc@gmail.com>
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
Date: Thu, 17 Dec 2026 21:05:34 +0000

> node_eligible_mem_bp currently tracks a scheme's access-pattern-eligible
> memory ratio on a node, excluding core and operations filters.  When
> probe weights are enabled, however, nr_accesses is not updated, so the
> scheme's access pattern alone cannot distinguish hot regions from cold
> ones; its probe_hits_wsum core filters take that role.  Without applying
> those filters, node_eligible_mem_bp counts cold regions alongside hot
> ones and cannot track hot-memory share per node.
>=20
> Extend node_eligible_mem_bp to evaluate the scheme's probe_hits_wsum
> core filters alongside damos_access_pattern_eligible() in
> damos_calc_eligible_bytes().  Unrelated core filters (such as addr and
> target) and operations filters remain excluded; when no probe_hits_wsum
> filter matches, the result follows the last participating
> probe_hits_wsum filter's default (or passes if none are configured).
>=20
> Update the kernel-doc and design documentation for node_eligible_mem_bp
> accordingly, and add a KUnit test covering default pass, ignored addr
> and operations filters, and in-range vs. out-of-range probe_hits_wsum
> filters.
>=20
> Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217205833.4273=
2-1-ravis.opensrc@gmail.com?part=3D1
