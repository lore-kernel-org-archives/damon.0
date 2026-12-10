Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914210;
	b=CFNDlj79HXbFG9CemURn0/uSif16uEFAsrhFPWkiTIFotGKUgLmX2kcfyHYwkB0hYcpa
	 hDl1yKMyIsUJ7Cxb9HjJm1Sj+l9eLFfG3wBCmOMhIXfVFKnabgZ9Sw6mMYVqvQ6nDf3e5
	 LFLXLU7UDtKn1u5iffvNWpPRizhYkGd1BomZ4/PjWXaK2X9EQS6lZ8AiaG5CNr7RfhfMU
	 jdIlVOpaG3P22kGH/2jNFpTDz+bOuF0lrdCBFGlXdimoZt51kCFSf3eHoXZ5P4A04mkDN
	 IwQYf1gU0i4mHEEQoGvomtSEhueuNHAnoW8X+bUFEUr08sGi7FZA/EOW1gOtS0wSaMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914210;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Z/vgsSIf8RfpN2deTMSOQ+z+rxY78guAwatENEQ9GEI=;
	b=g5CF0xoKggKPji52fwwLUbgY2wNCiGVvzHbcYsaDMC35Nn+1lpx5yofSY80wEuqLF372
	 dgwQ5gLFdecu5WCRejoOzjR950leRks4sn2np2LUAnxqd+WmppiqFVOJ3KNB37yj7mzgW
	 0FmHfG5ARm/1y28arFr/cqcwVjhNU9z1Q6Gk4NKpdpoGtc+21T8zEhsak6dg4Mtf+Rqqb
	 xJMiVSEJkLhzps2SeGmUR6CiOwvkHhBgqdrtd1w82h0CKLSCeAjtj1C5lTG0tnrOvvNZ9
	 059GvnXzCmtL2pv+A6k0Q1AN25T4QpRxoelBcILzELi4fsvstzQpMoVBBL29gg9Bbsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+uUtI8g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA04606A31A
	for <damon@lists.linux.dev>; Thu, 10 Dec 2026 14:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+uUtI8g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED63F1F00936;
	Thu, 10 Dec 2026 14:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914210;
	bh=Z/vgsSIf8RfpN2deTMSOQ+z+rxY78guAwatENEQ9GEI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c+uUtI8gOr2vPbPumeuoVhOoqpIUU3RZeHFJKY/Z+BUiIwk17IQ7Dju03gDc/j+O4
	 z6d42hie/FYRlkoKy1F81INC1bOVJVGqcTwmAJOC82Ft9bBta77yBEkbBz8an7snhb
	 +1AGOTftivDH/kuo7liyX0/WPnSRIjlx67AJUmhcoMO+MfBEowy1lBrl+40I66HmmO
	 GTsO4x9cxv7lgChOtiPo25eFBu5ZxTvAzzdhy+ul8Kvb4kdWODOG6fSgwW7p3lrdYD
	 1MDaQsyTJybx/aCYHMassRRfP0MhcvXde1oO2k1wgWHfXlz1FD2vL++OWY9UpAL7oo
	 KxZ+xNlqIMEog==
From: SJ Park <sj@kernel.org>
To: liujinlong176@163.com
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong@kylinos.cn>
Subject: Re: [PATCH v2 2/2] damon/core: fix 32-bit overflow in region merge
Date: Thu, 10 Dec 2026 06:50:02 -0800
Message-ID: <20261210145003.62169-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210024934.1501204-3-liujinlong176@163.com>
References: 
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, 10 Dec 2026 10:49:34 +0800 liujinlong176@163.com wrote:

> From: liujinlong <liujinlong@kylinos.cn>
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
> Fixes: fda504fade7f ("mm/damon/core: account age of target regions")
> Fixes: 57c6332f2548 ("mm/damon/core: introduce damon_region->probe_hits")

Seems this patch is fixing multiple bugs.  Could you please split this for each
bug?

Also, as Enze Li mentioned, could you make this based on latest mm-new?


Thanks,
SJ

[...]
