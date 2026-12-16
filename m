Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433828;
	b=q8x6zoCgNf9mI+Ed2WtN5f0wMiZe7RW9A4rc/A+5XnPR83Ks2zdMG2eWlt/dKDiZDtg5
	 fgbpEdnaEVnd7svc6w903trZMhX+xPOg4z6Ixg82tpH84/rJ9IBI3F3G6xKhmifW8xP7Z
	 FqqfdwFtTuGAGDSIzhKWQNPWamFAY2xPIIrWT6ING8qO3crAaCqVd9wKt3zJHCQyJ4mEZ
	 sJsq+mYh0GZ9PzUHGImKDmlQQXWfyolx0+X1zoTBPDUFlC0Yc9pDRHb+NzTFdj5p8lc0n
	 w7AmCcBgUNu1CA3E1+FfRf2pHTGnN6ckZkqDaWwH4CMxAa2ZQJj/sVKuTruzm05aCPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433828;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LHjtrFnxPIwJYaM7oFtJjw+bWQpS1IydvDBkJAVLv/4=;
	b=wopbp4Gsj2yU4qV9Oog98sLoTAcJu/MXgc3MoPr/91pArHFe+PD8kPKsLkrugFsm20fG
	 eGfm4+F3RqhzRmgzcxjZLBSDlHSvFhwmY7jU8KEacpIKScE6X81cNqqOtZT2kvBmVm/L8
	 en+vhjFm6m+e8n3Wopa1wPTsZnGMCgZCB9DxMYS9BzZB0IKuk0emz2aRFk4yEN2RB+eE+
	 WpGSqNkW4uD0gaYq/NgIX8hM/gcmBKXBXIwyZR9988slkhb9gveg5gJzj7Ludbm+3K5/B
	 v0pbU9PoL26d/hj92ojI12991JGf9wKMKTptIbFLdFd4S1whUMzstrcZMhmCIGWJp6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HV3hYYD9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13ECD606A329
	for <damon@lists.linux.dev>; Wed, 16 Dec 2026 15:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HV3hYYD9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC2961F01565;
	Wed, 16 Dec 2026 15:10:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433827;
	bh=LHjtrFnxPIwJYaM7oFtJjw+bWQpS1IydvDBkJAVLv/4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HV3hYYD9j2lNyKTP7/iAhFRszFJgv4w/0TYbLy0jF3/UvpbG47oD22leM3OFVPMzh
	 OHtzsJ0fYTC7E6hj++5ZTi8cKfUHxxtCrUQ7UhL1TujA3nO6QTme01aNooGMhgPVw7
	 j7zkZkQLA8ZhU2xtWGNLfF/L3fDQceJHviXF4cnFZAy9uBWdh8QhX7e+3yakeRziFI
	 H7KzO2jVoHZN0BHACe2xe4VK0iBL5HjzCtSCyfnxu373/zAU60wxadZ6ISfffh2l7l
	 HhOVDIM5bfk9G8sHOJVv3v/R+B6JmiP/ssoFp/K3xuHhEHpkORasq6dPBcj4QkGgsZ
	 bbOCNXCsKALIA==
Message-ID: <sashiko-outbox-273276@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.18.y] mm/damon/core: do not update stat for core
 filter rejecting region
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: damon@lists.linux.dev
In-Reply-To: <20261216150457.96628-1-sj@kernel.org>
References: <2026121610-untoasted-duh-f658@gregkh>
 <20261216150457.96628-1-sj@kernel.org>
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
Date: Wed, 16 Dec 2026 15:10:27 +0000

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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216150457.9662=
8-1-sj@kernel.org?part=3D1
