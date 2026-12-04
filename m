Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397629;
	b=05DTQL0zoT1qTLFB9TN1IASAGun83KkPshScK8ZvaNtZNtwZfyTF/3sqzVTpzbocwu3z
	 mAIsPvjhIkFouNY6GbnsWlqogP88xepUDBi40ZRHTwjfYm9JjtaxUL1bppjQxHcFMvQTd
	 WiWxGqaEFu3TVR4yZwpMoFYBbKaC7fH8/MclrT6TV+/uvOkm5cTg4Qe57yYubDz3uc7zD
	 dqpuWa4XkjAP6h7y47pnEzPFvFPCAc5sPkC7iE6KygvtUnK0Ol29i0sP5K2vPLRuf7Z/A
	 x+cHdLrUack7r1gTfNx5vkBv2UhXOpwP7OZ8FYSEdAIuAXzooqJ1yO3tpNlr9jmtPYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397629;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jsTrgIVrJ05qEZfyCta6mP/pqKnqIFSBKeqmLOxh7L8=;
	b=10pYZbbhXZD3b2lLav3EX9pZRv4/PQw8zHwXLefDSiEb3u08OGRIdTBSOE0ak3kKWXfs
	 nSppmp57elIWOROUGufZEO8oSThAPqqk3SXzzrLO7QLR0j8Os+n1iqWN0bZ6Vxgn9a2wz
	 8PB9Iews/P1a3mQrFxdhTFpAr5ylyXTL4mhqRjC9/4pWOSaTDeoxk3AHtVNvDiyQVqLkU
	 Js4GbHjP3g6mb5DoH4pNREzONUGTWFQtdtgx/9PITJ8Ubq/2AfUPLCxz68GlYJrhsCn5b
	 5XuwP5OInQqK271I1eyyyBmlh8BrRxQmFRkheQEbr7M4XacEFSnKhwPa5M1KIpkPaWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VJVV6liR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA09606A322;
	Fri,  4 Dec 2026 15:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VJVV6liR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B58341F0092C;
	Fri,  4 Dec 2026 15:20:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397629;
	bh=jsTrgIVrJ05qEZfyCta6mP/pqKnqIFSBKeqmLOxh7L8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VJVV6liRuNpG56JozrjFsNryicMkGTN5/jyEm2WyeJa7j4ywCEPPkx1uqOCQz3BrU
	 D1ZventKZkZp65Rkn1eZnfOK54Wh1qDObQGxOVlUqqneKzVrbyWmHOAAtciCmsXWeI
	 w5L6LtDKiM+svPJZYAD4t4iMwCHw4rIlxD49d0erveewt2JrzV2piNNPWH/ktClh3X
	 a28gkeMzKGKA8C2QJi2UpGQGmfQmqu9SGzTTIXeNqXXFEdlnQnO8Md/YllO7hAnEJU
	 kzeUX6Uaf7Xe3j3Vqz8auRIM/3zv4hg77m3sCaraYaI8fFrLOtswyKAkl6CO1o+D1h
	 wVL5OLMFk0mnQ==
From: SJ Park <sj@kernel.org>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH] mm/damon/paddr: calculate action walk endpoints once
Date: Fri,  4 Dec 2026 07:20:20 -0800
Message-ID: <20261204152021.582244-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179636379461.1106205.7227742056101745798@skku.edu>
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

Hello Kyuwon,

On Fri,  4 Dec 2026 15:47:05 +0900 Kyuwon Cho <kyuwon.cho@skku.edu> wrote:

> The physical-address DAMOS action loops convert the same region end on
> every iteration. The value cannot change during an action walk.
> 
> Move each conversion before its loop and reuse the result for the loop
> condition and cursor saturation.

I think this is better to be made together with fixes.  Please refer to my
reply [1] on other thread for more details.  And please don't post new version
without completing prior discussion, from the next time.

[1] https://lore.kernel.org/20261204151755.582087-1-sj@kernel.org


Thanks,
SJ

[...]
