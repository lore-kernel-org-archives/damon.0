Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797814455;
	b=llK9g+nnL2kBGFuHdGLkiDiENZ+oBXqagAMFCLThAgg7hjXYsc2zO6tdlhmBTmRKF0l/
	 htxWQ0HpJ1ZUMgTcEA62TDY8/vFKCwhVfXaUB6lqa3yeVZYpxdaXEVFimNBBRBw3NaxSI
	 A+KIMxdbBfyTSqceiEZRlutvNWoK5eUhE80nnA3qrA0zcLasLeEftbNjuwCrGdle3tVYP
	 3UOaLTc+hS8Aelgh426M+1nMVzCoEkZByaVIXbZpkpeTzUAJf+jMEe56+LbLrWJAKoQod
	 ZltKb6M3C0kY6mLfi//8tezoE8RfMi4FaDc9CM+TbPQjTcOiHCCYXyVHnC9j0v+OfYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797814455;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OixUvCH//ujzuYT4TngzcyrwIjuP6/xbSxX/t7iqoro=;
	b=mfXpMeg/C/wJi83/aG2h0WfjTQEndWU0VR5zmB/6gRG/O8xgDWvzATBURdQKpnVTkSqv
	 fM4BudsTzBhbP56xc5FyzHrHKcezsFDIvDyDoUEQuodvKfT6ImKJ0aZy7gysZxNr98CXc
	 yRIIi3Ufu1sEeTUioQlpLz7wFimMZ4cnFQdOeoxOvzqT+S8W9VaY5bIARXgzVRcKpJTrb
	 Xm2O5Yy17nJsIYEQvxcEvEW4ux15za54ykuAhCdUHPeT61CAZVTUBg+0EUudlRykTMyPP
	 qT+vDmR9FjCxXGvIkXTN0bI/VPlIghkV0w+ZVIShH6oKJ8u46/7ncRislY+JW0l+tfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNgW7zyJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72CD6606A31A
	for <damon@lists.linux.dev>; Mon, 21 Dec 2026 00:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNgW7zyJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6F4C1F000D9;
	Mon, 21 Dec 2026 00:54:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797814455;
	bh=OixUvCH//ujzuYT4TngzcyrwIjuP6/xbSxX/t7iqoro=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jNgW7zyJN7/vk73ryGHmfwZiViCxCQH8qrQdcMTGzBqecjE1hPtw8otaqC+MKodfV
	 /6WcxyZh3MMCsf+CSM94WYFhY6ZRjPCZ4AUN87hiHTaH3NNk+7/Y2X0021tgZppgfL
	 Z1nDgkfOF/ydZdn/StA+zIixQzpEMpGSWereu/+vxZgbaQdhTpSB7O4V9GZo24P5D/
	 e7eEsN65SfBs+2YFGlQ0AN/EgzFZb7T3CeqqN8whnx2/nMKG6hs0VbLKzz/JjWa1it
	 AKBqn4Hm1YimOJFi6zJplWltgDMTnh6ZHaAJvFxmv+rhi0BBE+b/7dsaIdw5o/QdFx
	 PgphGeWNty05g==
Message-ID: <sashiko-outbox-280795@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] mm/mglru: clear the idle flag on folio accesses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aveline Noir" <jm5905938@gmail.com>
Cc: damon@lists.linux.dev
In-Reply-To: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
References: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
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
Date: Mon, 21 Dec 2026 00:54:14 +0000

> With MGLRU, folio_mark_accessed() returns right after updating the LRU
> refs and never clears the idle flag. A buffered read of an unmapped
> file folio leaves no young PTE either, so page idle tracking and DAMON
> paddr monitoring miss the access.
>=20
> The page table walker and look-around also clear the young bit in PTEs
> without clearing the idle flag. Clear it in folio_inc_lru_refs() and
> folio_inc_lru_refs_walk() to cover them all, and in
> folio_mark_accessed() for unevictable folios, which skip the refs update.
>=20
> Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
> Fixes: 018ee47f1489 ("mm: multi-gen LRU: exploit locality in rmap")
> Fixes: bd74fdaea146 ("mm: multi-gen LRU: support page table walks")
> Suggested-by: Kairui Song <ryncsn@gmail.com>
> Suggested-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-mm-mglru-c=
lear-idle-v3-1-536e215b2909@gmail.com?part=3D1
