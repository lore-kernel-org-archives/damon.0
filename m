Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004694;
	b=YVOKkDrIAzRdXChYUyDnPMM9FLAQ3rjNN9oVOpBXlmB5ExjuTswaQ6qc3cpLxAWKx8Kb
	 5cUKLyKqPUlV1TCtpBppuq9irAoxCyXyzAIlHHt5fdY52ntpQeqrzMZDoLfx6MROBXS+K
	 pSf+XwY+LB0jvgMjI/t7B7HfE+NPfytwEWwftT89qUvy9j3kME/ab+kPDmyyZrjBRTM/D
	 6eO+LUQnxlDmbHvt+/9pFHhORudI4GhJKGa+XUV8eZUPoYUYsQdFN/OYWPD/9rrf7EkIY
	 KGOsNZjxlNp73KlMTUBbpQ64CJZ6LARKnBfFQIUb1iBo5upWJO4Jek98EtuD7te0oDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004694;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wK8z+qOFXGbs54TtV9si4rcv4LMuTXphmxjJX9jesQQ=;
	b=X1naM9LXURYfNmrsGz79k5w2lp1vBXoqxs4Sq63MtEfokjwDUFTD/CUFopCTlwaHNVoT
	 OgQjRTWuBfywWalO2lCFCZc0KfWQQaBRQ9UW65lcvmCr/NpwseNOImHrWbBBg4drtqOP/
	 k7R+MuDGwiEVQMnQE++aQImKj4NPLY43w3SXmYFf7ICweRmGE3bElqMoQ8nNWFOc5P6UA
	 wKTz50FM60n3VtK8rlPp+bfZccr0YidlRdUiLO9qOiv66Bh3h1Ryg2yTddLi1itz6LIEi
	 WoO8yrSg1aTTqwsp8GbLg2zDPjls35qSdoASh5n/+PSswXNb6FEPwVMHO6HT7v+r3bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SrUmnWKf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7016C606A329
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 15:58:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SrUmnWKf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9B051F01563;
	Fri, 11 Dec 2026 15:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004694;
	bh=wK8z+qOFXGbs54TtV9si4rcv4LMuTXphmxjJX9jesQQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SrUmnWKf9sYDsgwoiGPFz36yLn1+rVNiVYKJy8QGxe4lFPSXlIYdIjKUYJZderncW
	 +mR54i55Bdta3n51o3L6H8jWgFmGUdiZPQCU+ttqNgePvXkORhXNLtmhMKqeL+hLLT
	 wAUUKTC3rnphIFk/utTTfCsw2f15cAX36ChOWSgOiwYvF1EXAdWyceO1oB3imsdab7
	 dle6nG13Zo0EWnOq0odiOvB9svxy8juhWNa99e366DMLjKGWGHPmFFjoCSsMoVTYPP
	 ZacTKgSvBrMecFRnYnVciVvadtHNwi32uJ9tKN5t9c+D0DL4fhTXJugeWdp0IGmhch
	 mwmrlKW2x91Iw==
From: SJ Park <sj@kernel.org>
To: liujinlong176@163.com
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	liujinlong <liujinlong@kylinos.cn>
Subject: Re: [PATCH v3 3/5] mm/damon/core: fix 32-bit overflow in nr_accesses weighted average
Date: Fri, 11 Dec 2026 07:58:06 -0800
Message-ID: <20261211155807.94580-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211030914.2026084-4-liujinlong176@163.com>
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

On Fri, 11 Dec 2026 11:09:12 +0800 liujinlong176@163.com wrote:

> From: liujinlong <liujinlong@kylinos.cn>
> 
> damon_merge_two_regions() merges two adjacent regions and computes the
> size-weighted average of their nr_accesses.  The multiplication is done
> in unsigned long, which is 32 bits on 32-bit architectures, so the
> product overflows once a region is larger than about 215 MB with the
> default 20 samples per aggregation interval.
> 
> The wrapped sum gives the merged region a wrong access frequency, which
> DAMOS schemes then use to decide which regions to target.
> 
> Use div64_u64() with u64 intermediates for the calculation.

Looks good to me.

> 
> Fixes: b9a6ac4e4ede ("mm/damon: adaptively adjust regions")
> Signed-off-by: liujinlong <liujinlong@kylinos.cn>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]
