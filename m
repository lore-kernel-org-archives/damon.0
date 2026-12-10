Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869120;
	b=O6vwPxYRzQIC359VnulA6gVqLrIBX8yXGt/904h+5O1zDDBznziaf4Ps+Y8D2B988Otv
	 Fj2IBEdNXrRbSnp59XRvHjLKmeoCEsVbRrsO6v/iQ5XEsojeus2tch/HgKwSj2VgMh9dL
	 aEo25v2Y2PMGE9EkuR3kh93IsOCtMUMgdDE5yKZvkwxT13nwCZKpW/Qn6+N895vn1i6mS
	 AJfllC/5UzjVnz1Uj3l2p7WYeCLQ21wEcfIRTkNSorkrnpxE1K3Ev6FNWWa0/mOkAv3u1
	 w5Hfe/t8egx2W2IQKI51LuqX8irVMp9XiJICz/UmSapkGfzCR8NQHu3Adw7EYZuu6nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869120;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bWz3KEdVw5y16X9ExeNGoGarYJoWXifadYfeNnQpKEw=;
	b=vi9jjg3AOeQXpG0A2yjEFbex+fdyWN4z4sASjmwDcgg7Yd2txUs1ixFoqYOWu6cAtEB9
	 8RxNs5efNcCECP4/ZmoMfhLHTv6Sd7qBWy9nD6E8U7SUKESI+OAJ8w6nlFfKYI4YfOpvB
	 chhU0d6aekRsP3h5X4DFEx/Hdm9wupDzS7oJmN8zuCT+yOnnxCqFNWfUf3wLMxsPzhGqC
	 9ac2MOTHTeUSaHCMZDRGSgVgM8MAd3BBxa+1AOH1dTj1x5uFOIweaxkUNMUngm/vo96tz
	 FG4ptDAIZr9B8jdal4ElxijIgG5nD6oE4Ehop2NE7xmFbtpHguSDM5T9cJfnytVeUFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gye00eBn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4388C606A31A
	for <damon@lists.linux.dev>; Thu, 10 Dec 2026 02:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gye00eBn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B7EC1F0092B;
	Thu, 10 Dec 2026 02:18:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869119;
	bh=bWz3KEdVw5y16X9ExeNGoGarYJoWXifadYfeNnQpKEw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gye00eBnoVo+xq6vKJuv+Zo0raxV170LdoyKrVxB3YA+A4HocYvWpF1vOBsuvf55s
	 HpkiXkWrYgzYk8BEYt8O49gCOmwsELvhE/sa4Yv7YtHBXj4K1C9LdBq91oFS02KyzY
	 69U8KClsEInvQXlIVb0RAd5qxA1EVf09MRizIIXovu0DaRmyl6tFm2mRvvVISER6d+
	 OJ3AgTFeaFOenv7bVSruSHnP7uSuC28yFoUPO+UhSCVYLRAgegfRbLew1+xATUDEzx
	 bdl6nFg6TTyHkh3qI70CjBhMeZ4EsWW1CKUBfjRRgisisZvaQnhck1NiMw+IrP7f6F
	 iSHZ4yuqHu/kQ==
Message-ID: <sashiko-outbox-259983@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] damon/core: fix 32-bit overflow in region merge
Reply-To: sashiko-reviews@lists.linux.dev
To: liujinlong176@163.com, sj@kernel.org
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, linux-mm@kvack.org, liujinlong <liujinlong@kylinos.cn>
In-Reply-To: <20261210015604.1486685-3-liujinlong176@163.com>
References: <20261210015604.1486685-1-liujinlong176@163.com>
 <20261210015604.1486685-3-liujinlong176@163.com>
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
Date: Thu, 10 Dec 2026 02:18:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/damon: missing Fixes trailer for fda504fade7f in region merge
  fix
--

commit 386601487404ac46addc81b0dd4a5bb34fda5865
Author: liujinlong <liujinlong@kylinos.cn>

> damon/core: fix 32-bit overflow in region merge
>
> damon_merge_two_regions() computes size-weighted averages of
> nr_accesses, age, and probe_hits when merging two adjacent regions.
> The multiplications are done in unsigned long, which is 32 bits on
> 32-bit architectures.  With default monitoring parameters and 2 GB of
> monitored memory, the age multiplication overflows after about 2
> seconds of monitoring, since each region can be up to ~200 MB and age
> increments every 100 ms.  The probe_hits multiplication overflows with
> regions as small as 17 MB when probe_hits is at its maximum of 255.
>
> The overflow produces incorrect weighted averages, corrupting the
> access frequency and age information that DAMOS schemes rely on for
> deciding which memory regions to target.
>
> Use div64_u64 with u64 intermediates for all three calculations.
>
> Fixes: b9a6ac4e4ede ("mm/damon: adaptively adjust regions")
> Fixes: 57c6332f2548 ("mm/damon/core: introduce damon_region->probe_hits")
> Signed-off-by: liujinlong <liujinlong@kylinos.cn>

[Severity: Low]
The l->age weighted-average calculation in damon_merge_two_regions() was
introduced separately from the two cited commits.  Should this also
include:

  Fixes: fda504fade7f ("mm/damon/core: account age of target regions")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210015604.1486=
685-1-liujinlong176@163.com?part=3D2
