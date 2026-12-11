Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004875;
	b=AqCVrGhtWNPYcoovo3d9bMGa5OojtK5udboHq5VzNEg7EEtsW2cckOtZebCVYyKd4L1l
	 wnE/lvFi0E96zN8oC5rCyq0WJFaaZcohVNohaCl8ix0BsfsRbRVAIRicQMlHBs448XMIZ
	 9S6V/tOMwVwCO4dDXimL1eYex7NTgD5RUx9Vpj8PZNlxQpidoWi4rn4V+Cjs+Y4oho0sP
	 ofLvMUgWeM3YYg6Cp2bJhR4PmfJ74gkyRjodyUqvloUVAI+gOGCnl42JykemJAjaArHU8
	 eIQq4qXcLg5ojQIjWhoZvIA9xLlUfpclnYwWIyd0hk05lAF8ErDlxSSAS3EdDBrFNUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004875;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hfnkcAMeVI1IqFyP9uqQ7waS08gtCPViq+047OiFdvw=;
	b=UJ0Hzxi4l5nKDF7TEXcQKP6DfnnfwRUuMXLKD7HAAw63/1ElCYQCdZiv7pKf/ojPAk2N
	 7hfmTft/m6JHDcKoMtSxzS7kFYCcPEy+LOpvfulTZlPOKj6f5Sp24qjpTfapBsvctLSYN
	 k87QruUuv5wjHKU66tnJbT6nRWWyLuhnY/PvivmO8Gc1BIJpe1xnGQqvGddxTTqbbEmcq
	 txgJIHRWCVfkx9i4j9LNoekqNIB+ekwt7Rd/+kkgRfyOxfE0JkwYR0ana8atxhm08u++a
	 QlxJ0MJWaecctH6/FA7zmGqINPfsvW2hDyB818VDUXTlOqjKHjbflPslbb3eD0dpb8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TbiBgYY2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36EC5606A31A
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 16:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TbiBgYY2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90DDB1F01563;
	Fri, 11 Dec 2026 16:01:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004874;
	bh=hfnkcAMeVI1IqFyP9uqQ7waS08gtCPViq+047OiFdvw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TbiBgYY2cpchfiSNbLPDNejckd//Psz/RzmXQ7opYw91/nj0LBcNl+M1b+9TSUgaE
	 YyFHeqRhKyxMpTCIaxdQ4yhOL8ykQ3ldMRQYyVwyw7u8IE6Zz+jR2VnfWqjaleNREf
	 VfT1Sw6BDz/fgQHcfCX4thWHUqjfI/u17+pMXhgSTU5hxIn1LOO7OpkheA+1NigMpK
	 z2wjn+vvyLPJMtb6exgIIEblK1sj+zQz3Mmp9Rk8Y2V2y/S3IgmlG2JeqoRxqwy7kX
	 iWJggYZZb0SUvFVPXg3+EF8DuZAC6hqXfm9dasYmsE7fo+MMuyO5g5YXvqJ3ssKnTT
	 0lut/lgiAbwKQ==
From: SJ Park <sj@kernel.org>
To: liujinlong176@163.com
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	liujinlong <liujinlong@kylinos.cn>
Subject: Re: [PATCH v3 4/5] mm/damon/core: fix 32-bit overflow in age weighted average
Date: Fri, 11 Dec 2026 08:01:07 -0800
Message-ID: <20261211160107.94770-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211030914.2026084-5-liujinlong176@163.com>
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

On Fri, 11 Dec 2026 11:09:13 +0800 liujinlong176@163.com wrote:

> From: liujinlong <liujinlong@kylinos.cn>
> 
> damon_merge_two_regions() computes the size-weighted average of the ages
> of the two regions being merged.  The multiplication is done in unsigned
> long, so on 32-bit systems it overflows once age times the region size
> exceeds 2^32.  age grows by one every aggregation interval, so with the
> default 100 ms interval and regions of about 200 MB this takes only a
> few seconds.
> 
> The merged region then gets a wrong age.
> 
> Use div64_u64() with u64 intermediates for the calculation.

Looks good.

> 
> Fixes: fda504fade7f ("mm/damon/core: account age of target regions")
> Signed-off-by: liujinlong <liujinlong@kylinos.cn>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]
