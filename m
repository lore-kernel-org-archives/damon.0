Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798215;
	b=U1h/w3n6m6VCsH56cph7Pj2KInjavqyd3SPSQW671Or9fMBKzP10/cqFcLnUJFuEnmdK
	 +AN70ng9cfA4cdh5Ws4JCDsPNaAMXMITmPWsL2wD8QFIvf6jguaWo0mNrTQhiGgmhWAnI
	 IOTYqvZonW2sOHlTz8ig8pxqTMIIRSwbRGewJTzacEVq4z6ytfNG1xK0NhdDM12oQo1qs
	 x7hG6l6FFvkpbpvzB7Tnak07iRKOUh3WAvF/PrI4BrPOXNYEpbMbjxQgoVYPZp4nfixbo
	 C7jfY9riuoWJx1oJOQbCEhdqC40TbZ08OaYdD3SaixKIfV0pE4G2Esf2dmM2+3blzQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798215;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=50jSFAoiClvTJoMENXzYmd20Z+lPHfmJpZdWKLgNM6M=;
	b=U6BgaX3m+PKDW1CrpSXK9t9qnEawz7d4RnLtu+zAjMUUk8ZXY7Kk5W2q3AACpSty08VS
	 NKnGLM1lYkNK0DSj+5j7v1CK3zBCxmKj2u5KbXIw8HEoz12aQSof/MeQqZlQkCXtd6JbR
	 zx+ZIitjeNOGlEPqenthBpzKsrhyVkDcfXe1lOBDdonhIbMmSC3FsBID0xsLlig3XT2P5
	 u13vmLqqC6HU0hAw4Op/iN75LqK2mQvkI96kvd3WYIaE6Zrj0qANpWWZEiLjFz4mB1WIt
	 GXkRfLfnqNDgBMD52oyrwa3kKb0pXtuWelutr20TBAkHg16y1acowU0KMvQlzI/7rdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="igMrem/y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E780A606A338
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 06:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igMrem/y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 946461F00936;
	Wed,  9 Dec 2026 06:36:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798214;
	bh=50jSFAoiClvTJoMENXzYmd20Z+lPHfmJpZdWKLgNM6M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=igMrem/yhGYP8QeO7U+cyPeFDNudi9ZFK5DVgWg5uSo03kx3DwYpi8Ouip6UGByI+
	 46WlHf5MfujGe1Eq+RkPR9GPqjJVVWha/6xJJ1IflG4+XzKDlV5tTIRyPe4V7ubone
	 +qTNKMcF+KhcOJg1cXWbXdNptkLhVLpf4KgxwtA1ws3Vkl44mT9p8NbCligyaB/7jW
	 dw5hquEj7q89UGCaCFESoiKwA4lefQbz140/L6x6idQCK2q+rEXXzLYcDM6v50bOeU
	 mNo20/u3o0RdBSNKxpvT628F/BWVyMu/xvwDhRv4fmODnw2FX+mP/t/T3/6IqmJjJI
	 zUAxu8xmyVhwA==
From: SJ Park <sj@kernel.org>
To: liujinlong176@163.com
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong@kylinos.cn>,
	Andrew Morton <akpm@linux-foundation.org>
Subject: Re: [PATCH] damon: fix typo and whitespace
Date: Tue,  8 Dec 2026 22:36:46 -0800
Message-ID: <20261209063647.92528-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209060155.291104-1-liujinlong176@163.com>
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

Hello liujinlong,


You forgot Cc-ing below person, who is recommended by 'get_maintainer.pl
--nogit --nogit-fallback'.  I Cc-ed him.  Please Cc all recipients who
'get_maitnainer.pl --nogit --nogit-fallback' is recommending, from the next
time.

- Andrew Morton <akpm@linux-foundation.org>

On Wed,  9 Dec 2026 14:01:55 +0800 liujinlong176@163.com wrote:

> From: liujinlong <liujinlong@kylinos.cn>
> 
> Fix "Enable of disable" typo in DAMON_STAT module parameter description
> and remove a double space in damon_probe_hits_mvsum().

Looks good to me, thank you for this patch.

> 
> Signed-off-by: liujinlong <liujinlong@kylinos.cn>

Reviewed-by: SJ Park <sj@kernel.org>

I will add this patch to damon.git for-next tree [1] after 7.5-rc1 release.
So, no action from your side is needed for now.

[1] https://origin.kernel.org/doc/html/next/mm/damon/maintainer-profile.html#key-cycle-dates


Thanks,
SJ

[...]
