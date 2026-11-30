Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051576;
	b=RUOvFDT3vbekZXpl/4k1svXQrdH+A90JnqqlC0RUCGxuh77ABZzdldi8tirZwnY6ACeP
	 m1+05M3tn1EiocIh5oHAcWh/QPzzeALUMeoFnB520e9YIJGN3FYmzE4Plfy5Z757hFtwx
	 RUNd8TOi4AN0XSdkb7Gp0+AT1rgvX3wUQmjKdnRqLVZsx8DfY6yRft7jxH23wTO4Jiaj+
	 LiSdpcmhNZKAq6CkcPbgdO5oU3umdd1EvZeLc7zfpLuuN8gXjBxB7lxfMtumnu1egqUHD
	 tBi5tBeA7SLtuk/Xf7GDCRx4+8tFD8Fv130k/I4GzxqAnT1C7RbPzOfN9rO4Qi/2oAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051576;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=AnMtU5rtBijOLkZFeCfMxXSAvKo/PZVyUfqXTGUz7vQ=;
	b=MZyddSQehSeUtIRMZvNUnuVoLcK09SrYXqD92y/jOt2zdhRI4tt/48VShI2RVINeVa8C
	 vkZy/ICVeyag48dE3AhJb6Yz0gcu865Nk8q742dU6zw6MMwRrBZz8tBq15AYrLO31bj4P
	 ++ia01j2r2RdVrvKgGgmmsij3tP+RcDQ4x6Hong8hFA7+vUbJGeiE5/MyjmKtjCNbEq3P
	 ng2rIdCqKf0kg9C2itZrDMuPNWakw/4HagMCBlUXyAg/R3liZ9hFVg5PXo1VbgPeEcpw2
	 uZqx6HYpwVuNKO+AdKnam39j4vDvPMqiGH1XJy9cFXH0w8kyHNROKwEEWmNr/ba7jlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QPgS3yUz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6383606A329
	for <damon@lists.linux.dev>; Mon, 30 Nov 2026 15:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QPgS3yUz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A27C1F0089B;
	Mon, 30 Nov 2026 15:12:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051576;
	bh=AnMtU5rtBijOLkZFeCfMxXSAvKo/PZVyUfqXTGUz7vQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QPgS3yUz0pCfUopgIKnfe2XOL9mIYHP4mSV9ok0k5wI6YPj1nUIVnlSF1K2F0Refb
	 /RJGL9zETxlTVZU2KTzKVXe8ojH5W2OMz6cUK46SZyEVgpb87VJEBS6tIWhAWHhmrB
	 rHp1tBJoyoy09LzrSy4F7MAWHtPCHq7h9k4sRelVqUyGtF9kaxIDVFcM/BIXV7HOg2
	 dHRZU4qSqGXxMEehPEzRi6MEJDzW3XGK+mvSemQDP2RDuqarYue56SfhtubSFqvD3D
	 7iTHElWsnHeseZAjUlUCXGWMD5y6eg9J8Ghr9uCaAzykKaRB2v1Gu8hwVVhftOziyI
	 /OdO37ajxicuQ==
Message-ID: <sashiko-outbox-241482@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mm-hotfixes-unstable v2] mm/damon/sysfs: skip
 registration if DAMON core init fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: damon@lists.linux.dev
In-Reply-To: <20261130150729.88226-1-sj@kernel.org>
References: <20261130150729.88226-1-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 15:12:55 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

> From: Aveline Noir <jm5905938@gmail.com>
>=20
> DAMON sysfs registers its interface even if DAMON core initialization
> fails.  If damon_init() fails to allocate damon_region_cache, starting a
> kdamond with an initial region can pass a NULL cache to
> kmem_cache_alloc() via damon_new_region().  As a result, NULL
> dereference can happen.  The initialization failure is unlikely, but the
> consequence is quite bad.
>=20
> Check damon_initialized() before creating the DAMON sysfs directory and
> return -ENOMEM if the core is unavailable.
>=20
> Fixes: a18709442869 ("mm/damon: improve damon_new_region strategy")
> Cc: <stable@vger.kernel.org> # 6.1.x
> Cc: Lian Wang <lianux.mm@gmail.com>
> Cc: Dawei Li <set_pte_at@outlook.com>
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>
> Reviewed-by: SJ Park <sj@kernel.org>
> Tested-by: Enze Li <lienze@kylinos.cn>
> Reviewed-by: Enze Li <lienze@kylinos.cn>
> Signed-off-by: SJ Park <sj@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130150729.8822=
6-1-sj@kernel.org?part=3D1
