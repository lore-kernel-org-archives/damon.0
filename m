Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978816;
	b=rV257n7V0WQmUtIbtgpCK3PRxWmf+n7CbTOulXUppvv0RCc63FMFdKGG5sbMexUdvQFi
	 5XyZxgdjKTi/D2pd3pB5dMxzdyWz9dssjYwDnkdG1Ng219N8b51VQ80F6UVuzWy6AhlL3
	 g5Q5pZ82a6WQ+KYU7mMfvi3SUzpm4iTkU9bMbaxOFmuELYf8QN74Yu3+V/YU6pVNUPykX
	 tAt+UHxBH3gJst5pqxA/0XkemE568DSBt5mLWHgTRMt8r6JiklwctG4RHUF6ttHhGB6Ag
	 /r1lWVagRVk8PVS2QMxNQQRsFZswRGW5UFJXL8PFmeAmmD7Yav0yOyf5SWReatfojGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978816;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=uXIojxYXaz9jrKPS4cad3PumWG5R4KhRLuWE9mb4T74=;
	b=mNGuneMa/PXHXEtHjXF9ogC14sVSckHPXPs931HloQ6GrB8ejQxJB8sxIHceGnHxhr55
	 gMHlGOxPs+kZw0J9J8iOlRsu8+iUzALQKOBuGrOR5MQZXi7O0YsBg/oLm+ysmzZ2rG2W9
	 Vvq4Rq/AI//ShMtVSHJEdAWyLVs/KFjLiTFqFTe2NMWligzhL083qXsZtL2bgDTgNgE5V
	 OQgCJ405R7uDTHDh5HN5pEhVZHqWHQXTJn2SbaWOI/4o5r+Wh4jZh8J5970sa8ddwWRrv
	 huNmpDgwraSo+Vyg/L3KY2/gC/O2Yka5rApxvdkdJ/pxDYrn5lQprqrhuDQe48Fj3NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odXz12EL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90192606A329
	for <damon@lists.linux.dev>; Sun, 29 Nov 2026 19:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odXz12EL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 026931F000C1;
	Sun, 29 Nov 2026 19:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978816;
	bh=uXIojxYXaz9jrKPS4cad3PumWG5R4KhRLuWE9mb4T74=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=odXz12ELp3+fESS1+8O2/OvS1Hk7OnPK9nsdXgjc0YMD/MzmxLu8BOKw+FbSgRRlx
	 42gOWCT3T+DAMXZYKRYns13CU1TJN+wv6IV070Uw29ILubVaSgjX9HEU4WKpQwvWvu
	 /MsvPhEd2Y6bBTyFzi5xKTejuiD2TcM3CPXgVex/01mT0eUF90o8q70bnu0j5U2Tlp
	 0S85BdF/EOxLHFADjofY7oguAcy+7DjwW+oQtqQ5cJzvPzmEJi/QOfmYPALd/YrTom
	 O7ABcFQszgUx74wtyjFEtjwRI6e6TULreDYd+GESFGQt+ohxqhxzokxbNCuZIkyJ+f
	 MHKHpFaiDuUrA==
Message-ID: <sashiko-outbox-239928@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mm-hotfixes-unstable] mm/damon/core: do not update stat
 for core filter rejecting region
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: damon@lists.linux.dev
In-Reply-To: <20261129185631.89391-1-sj@kernel.org>
References: <20261129185631.89391-1-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 19:00:15 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

> damos_apply_scheme() update stats for regions that were unable to apply
> the scheme due to the quota.  Those are counted as tried and failed.  It
> doesn't update stats for regions that were rejected by DAMOS core
> filters.  Those are counted as not tried at all.
>=20
> However, the DAMOS quota-driven failure is handled before DAMOS core
> filters.  Regions that would be rejected by the core filter can, hence,
> be accounted as tried and failed.  As a result, users could show
> confusing stat changes.
>=20
> Fix by handling core filters before quotas.
>=20
> The user impact is not critical.  No crash or leak happens.  Only the
> DAMOS stat could occasionally move in an unexpected way.
>=20
> Fixes: ab9bda001b68 ("mm/damon/core: introduce address range type damos f=
ilter")
> Cc: <stable@vger.kernel.org> # 6.6.x
> Closes: https://sashiko.dev/#/bug/linux-9c51890e-a25c-4534-afab-ef33f22a9=
557
> Signed-off-by: SJ Park <sj@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129185631.8939=
1-1-sj@kernel.org?part=3D1
