Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434007;
	b=2t1NidjaVZcgXUl3P7ha0vsW+T0QxeaDeIk9lMHfnB377eUVmSLZExhbkk6mgsaHwyKL
	 R1q0/tBdf3JdMWZrUf8R9YyrDudLsj7cKq9zZuePVuyX4ibZs4W4z1y266F7o81y/tDMK
	 FRlzaNuyOPVTwap+HL2gNbzx6N4Hv/sRJIlhNHr9d+w3XW7aARymSY0hO7gyyFxI7YI3U
	 M5RIK0Si/ZgeACWXBfhjLjXHafvsx4gyjp6syYEK2Cjn9iSkGdhCJDZp1Odal//Z7j2qc
	 nr2klYKqU5Snd2geTA1xrLtCHuo57in2RYp4VdsKzSuTUtQ9j036QrLBmDQSKCuj02A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434007;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=etGoGon5I4O75qgDLLJLfdyW+3s96kSGKSZOHDCjeVU=;
	b=IOMKh8Icr+PRsiz03pp7VDMjPzaR6Yn+F6vrZGaHfeCTYvtpXCyZpyIk3Ypu8mK+sxmg
	 TszxJih61LbfDQVo5vPRMDsUUscZKJKBi3m/PZaWfxAxmn5xoWrfKanGEbxs4TwoyaOAt
	 LbxmzxuuKhOf+iww0Og8Q08NpYzRaES2ndImEe2UZS1dTTLHaQcNhkIRwf+sDyxCblTFu
	 XKVDS9r9gvU/SowYcQuB2FRpFhMNDLotw9fgRQfgjG7nIj06Tv4ci4iTqOVEwO0kpqGhG
	 s6w4Tegeh5EOoiNaVn33+F6fLje58qlXBoVQ6BD+oO3A865DvpkMNtkrikCJ87HNEBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onu+Wch0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CEA606A32C
	for <damon@lists.linux.dev>; Wed, 16 Dec 2026 15:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onu+Wch0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 004251F00936;
	Wed, 16 Dec 2026 15:13:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434007;
	bh=etGoGon5I4O75qgDLLJLfdyW+3s96kSGKSZOHDCjeVU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=onu+Wch0j2KlJUCLAXlQzI9URObcVylmN4x/lgPxtjxo0tUlvzLJUKLurmnrEr4jf
	 ipTluw5jnoF1s1VgawDua04jekNDrrMdDodO/XqumGa6/4nxc5PsVr8dRdAaFz4NIg
	 xfdOB4p7ZvO4phF9Oit7wVztTnTe0PghQAAchIXjopEoNfdTDjhH1YGacLaO+m6tNI
	 kj5xUMv8VSNEfI3B5K1zCzZHoc2PilBTKz7KRlNQj7Xr2Z/sq1Rv3ZIc/0Hv25uo7B
	 hgZdO4r+aYbplAJzeJBvdfd/Mbl1WOQMslUS3c7bzEfNXPlOExZtPqnOIh6l9Q9xGr
	 9nobkecH+Mf9A==
Message-ID: <sashiko-outbox-273277@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.12.y] mm/damon/core: do not update stat for core
 filter rejecting region
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: damon@lists.linux.dev
In-Reply-To: <20261216150746.108099-1-sj@kernel.org>
References: <2026121610-chance-fifth-37e6@gregkh>
 <20261216150746.108099-1-sj@kernel.org>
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
Date: Wed, 16 Dec 2026 15:13:26 +0000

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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216150746.1080=
99-1-sj@kernel.org?part=3D1
