Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005127;
	b=pBJ/I1fnXo1W5Cn5QMtc+FYgMafAUPpmEASQNlF7vTj+316w0+fYKZYuT1z3A0Z0IE1K
	 nGIRllNfRnm1Z6yqy1B20W5kUmpw5ubOPWimqMkhGDlvVNO575f229VoKqJ4/cV/IhlG9
	 14SL5txJvE36BUSoKVmMq7Fnsi8/zZaStV7I1Vs2x8mNYX//9sY5L51DZP+z9hm9CCoUW
	 aCZ1nwyivI/dYtw2SlkUEgV7vxDAMD26EblqoAOPZ/iIBD3Bvov75LsZJWpneHt/c///+
	 kS1+XotoFRwfvQ4ecEgaamPXC4rHidQFPuVpspykfhgSZVsp7tRqBRj6wi5gp1oMJag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005127;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3ImZICvqviwFTSAHWBxB+wHcT+iDnGddOOhpip/nG8U=;
	b=xLRxQK+i81n7GB99QEZ5p2fKbOC0BSU26mX0Z1bfq8gel5WZxsKScv2TPE7iwR2VYBrw
	 wcpYF2f1FskT6VGI4SFlIANnVTSAVQULHpu6OgTAXOS0MiREsTNsZgHd8xo6OurPxZiUe
	 bVrgg7j89QCzpegHslnRRNrGeaYPiet43U6N2V6CD9UtTORdAOUffKGhiY2SdzEw34Z7L
	 aDwBi4wwbpFmhj/g28TSHL7Xc8UoAQnhQYRKH2feDd/htjkVGMm/gjbKxfgO2OvlMv1mg
	 SaluUCGZAfx3zw39Bj/cpCA/F0rgdxN1wplXi9pChRFa4jgzt7TFxQR/kG5Ws0ShxPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjrR9mSg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C0C2606A31A
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 16:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjrR9mSg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F17C71F01564;
	Fri, 11 Dec 2026 16:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797005127;
	bh=3ImZICvqviwFTSAHWBxB+wHcT+iDnGddOOhpip/nG8U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gjrR9mSgUVCVaRvjEHEu8YV0BsFx3hkTs6SR7qfT5cNfpj7p7sNB8X47fpfH8bUp/
	 gwj+NCOqNkgBDpYy4RUq8uod7IoIx4zGGFKlEGKywaAkDP6H5j+01ue3/pCEKnvydj
	 H5K2+NYkynFtGtYjzR74vZm2UDSjcdHIofn7T/FI1EO9NZVG6aoc61QQEvvyMUXUmU
	 OytvZRXtQxjVzLOHYJ93tlDdvE3Tpr1Sgvw/azoNmydI8bQqj8dnRAo4jmPblXTBm6
	 4Rl3A99Oyfl2ieY8jbIztij/4bSyoI+kHRPqM+QVpa4rjX63NdYCNLpNRrQXpKgxd1
	 zD4LZ5WEnXkRQ==
From: SJ Park <sj@kernel.org>
To: liujinlong176@163.com
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	liujinlong <liujinlong@kylinos.cn>
Subject: Re: [PATCH v3 0/5] mm/damon/core: fix 32-bit overflow in monitoring calculations
Date: Fri, 11 Dec 2026 08:05:19 -0800
Message-ID: <20261211160519.95102-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211030914.2026084-1-liujinlong176@163.com>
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

Hello Liujinjong,

On Fri, 11 Dec 2026 11:09:09 +0800 liujinlong176@163.com wrote:

> From: liujinlong <liujinlong@kylinos.cn>
> 
> Several monitoring calculations in mm/damon/core.c multiply values in
> unsigned long, which is 32 bits on 32-bit architectures.  The products
> overflow with the default parameters, producing incorrect results for
> region age tracking, interval auto-tuning, and the weighted averages
> computed when merging regions.
> 
> The five fixes are independent, but address the same class of 32-bit
> overflow.  The divisions use div_u64() and div64_u64() to keep the
> products in 64 bits on both 32-bit and 64-bit builds.
> 
> liujinlong (5):
>   mm/damon/core: fix 32-bit overflow in age conversion
>   mm/damon/core: fix 32-bit overflow in intervals score
>   mm/damon/core: fix 32-bit overflow in nr_accesses weighted average
>   mm/damon/core: fix 32-bit overflow in age weighted average
>   mm/damon/core: fix 32-bit overflow in probe_hits weighted average
> 
>  mm/damon/core.c | 27 +++++++++++++++------------
>  1 file changed, 15 insertions(+), 12 deletions(-)

Thank you for this series.  Looks good overall, except patch 2.  Please check
my comment on it.

> 
> ---
> 
> Changes in v3:
> - Rebase onto the latest mm-new, as Enze Li and SeongJae Park asked.  The
>   region merge patch now follows the damon_for_each_probe() loop.
> - Split the series into one patch per overflow.
> - Use div64_u64() instead of mul_u64_u64_div_u64(), which can raise a
>   #DE on x86_64, as Sashiko reported.
> 
> v2: https://lore.kernel.org/all/20261210024934.1501204-1-liujinlong176@163.com/

Please add complete changelog for all previous revisions.  Also, please read
and follow my comment about re-posting timing that I replied to v2.


Thanks,
SJ

[...]
