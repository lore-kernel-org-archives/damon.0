Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004956;
	b=qJP3oiWAbNU85BzMKMxpXckgDxaMFkU/Jd/ems3aoTQEuwKlzD3ytB8H/i0P+lii8s4m
	 vs29O+9AnvLC4dwgQyi/MHTUL5XnkV2mObHXnzmYTcIXsW6pkiY6mAQ5KXXiAnTVMTxR2
	 yoFfHV0MQ8fdvAq1pmpAsVB4sKgJEndq3+mTMgZk0+kDkwvKHBxeM2Vk1hoIZMFsDvY7b
	 Uj6Cy1HKpasDfPwb0J32ZUvFqF7/FNGGkaAHDTma47nMGT4BdJCTbSldEL7hS3hdtK7jn
	 iXl/g/T/4RC9zCt0oU1FSX9Y9UFIpYim2avonf6G1z23Uh1NeDgooqzfB8kTWg644lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004956;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=j7VoiRCww11DKaHfxQMPrV3Fj7SkDNdX33myc1AHndE=;
	b=dsSZqAita9qFBCX5vWfUEA8k4HWLh8pota4AeQpx0yOHaPGtpcFzv7hG5lFJjDMInU7t
	 6k4p5FKjPbUsSGaDs5WceQvmLsjjy7lLT4fVS0ky2XgMk5Fhh5B45NC4m0kZ/5nFkGHJR
	 kPsWedwWxe6UOl935DQsQVLS3yGPMgkpul9JGu5KZEkgOrRcOgX40ziyFic7Q1yp6gBne
	 nD3+c7ggy5EtIPZFwMvvILzRxQgTOeHF2BgiD9Kb7NFc5bPi4o+id7xB+t7AqeAQJEu//
	 lF+sqLhIeDBLw00/tC/pPK+XYm2AhM8SHQJ1EFvriaj7RGCEf+9BNspG17rveTb0gdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8jbL9CW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E206606A32E
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 16:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8jbL9CW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 161FB1F01564;
	Fri, 11 Dec 2026 16:02:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004956;
	bh=j7VoiRCww11DKaHfxQMPrV3Fj7SkDNdX33myc1AHndE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c8jbL9CW+u0Nw9ExMP6ODKIyizZ9AKK4/95ayHjxjhJ7ubFz+EctZSbeA6KBuCxAK
	 wQ+O0GyNGSlC9DqCnDTaSarKLXRTtSDHPXGm3YQPJ/K6Ldy46kf1CUZ9Ij+biQkDhj
	 cb1bO8AtNgG+nFOUgqjnuXwU1hqiZx6O5SI1jSTuUVbApS9RhjfELUWWK0RQWC4/7y
	 KgISvwfdCKzYWXP0wa5Iyy/y8CTkD/JLLfiPD5mdts6up82gK9JsmLLgKrLwK92MdS
	 DoMW910nTE7kGJyZ6kdPFNCUEkgyQk4Rz0PFB2LFI4/LuAXacjZ7hbBAGJYqUNP3rd
	 98ObxYNHD1zqA==
From: SJ Park <sj@kernel.org>
To: liujinlong176@163.com
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	liujinlong <liujinlong@kylinos.cn>
Subject: Re: [PATCH v3 5/5] mm/damon/core: fix 32-bit overflow in probe_hits weighted average
Date: Fri, 11 Dec 2026 08:02:28 -0800
Message-ID: <20261211160229.94928-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211030914.2026084-6-liujinlong176@163.com>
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

On Fri, 11 Dec 2026 11:09:14 +0800 liujinlong176@163.com wrote:

> From: liujinlong <liujinlong@kylinos.cn>
> 
> damon_merge_two_regions() computes the size-weighted average of the
> probe_hits of the two regions being merged.  probe_hits is an unsigned
> char, but the multiplication with the region size is done in unsigned
> long, so on 32-bit systems the product overflows once a region is larger
> than about 17 MB when probe_hits is at its maximum of 255.
> 
> The merged region then has wrong probe hit counts for the DAMOS filters
> to work on.
> 
> Use div64_u64() with u64 intermediates for the calculation.

Looksg good.

> 
> Fixes: 57c6332f2548 ("mm/damon/core: introduce damon_region->probe_hits")
> Signed-off-by: liujinlong <liujinlong@kylinos.cn>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]
