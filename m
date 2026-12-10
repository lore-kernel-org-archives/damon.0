Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872431;
	b=R3AuPvaIOmwVXslbnMXpPPAK5iQe5RxjJlQvuOoe8Ng+VdEMeSSPtu0ogjzhfxto6Bzj
	 HO7LWh5g8unjf3FHAN6zLzFAEAzHZgmcHXwDytA/tGJ/p3aNsobQlDlH0+uVaD6M6Tpp4
	 WGm5FNjU8tFx55NDW+aiILVPyPhwnJJOQ9V/Sbn1j8Dbo9RtRGD77Rrdg1mf6yMNiOhCq
	 dKX3kw5mJI1vqI6ad9Y/eMOX19bWSwznJRO+zmBvYV6TVywdJCpKjmHFuzuJnHpq7oo9m
	 zKQ4C8C7LqWka5S5eRwNW1M/l4uSf6Ym+G5EbHRatlZoG3zlFuRFw4BqLXKi8USk5Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872431;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rYhzXlwWA1CMbITkX8XB4uZzbVFKDHrEarRmCuxlLnA=;
	b=kMb5KnqI8bR6993gh9ZUqqlzV7m6cYfOJnzwJpJOQpEJBnfbN88OjP67c/2LmR9vt+tZ
	 N9CmTbv57sZ5tVYqFdeiJpt3NEPuNxyIlFUwDjOnaJhhvgMFYCN+S1JP+G1VQJ/VOB5+R
	 dwbG2Zkzgmm6Ns/0YuTDyrZX4ZNDj140JhUk11LSP90tkqbLhfp2PH1toLmkrH7Nv5oGy
	 man1ELctvGvf7CHn6wpkJ+c8tdgW4Z/wFJX6edhQf6Dt1uPMkcFV1UocfE0h4PSjF78Ao
	 5AdwTHaZbQPbJfEd3bwgh/lji9PaKeZMuigbnTBRcbmXFnMlKDSzzLZFpC4FfeyvVnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fE4f5g7D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BB9606A31A;
	Thu, 10 Dec 2026 03:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fE4f5g7D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A80B31F00936;
	Thu, 10 Dec 2026 03:13:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872430;
	bh=rYhzXlwWA1CMbITkX8XB4uZzbVFKDHrEarRmCuxlLnA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fE4f5g7DUu/smkQUa1gnWvu31lcDu7JB9vhhjfVloboJowHYSNrFE9clImioFptgo
	 SJjSWB6JNC8A7J8Qo3uEWPNOwn+IVUHocrBM0nKKtlq5kfis/XI0DNinVdyGv59RET
	 JsG+oXtbLA5YrL4BmfN3sTt1ESb3Nf54De5JLXUA5F3luMC2ER8KQnYNfF/Ezgmz5V
	 Cb3b514Gx2PmwMKB5tbzI6caw7oX3CEpOdELs2jSWvHVgG6fyQfkQYJw/O43yGvdjI
	 xk+TBVlmug5Id/04UKVCdc2tLRe2XTZdxVzAq+T+g2Y/N1GE46G9tu/OZ2Cf/rYUDv
	 qVjORTviVE0RA==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 2/2] selftests/damon/damos_apply_interval: handle early access_memory exit
Date: Wed,  9 Dec 2026 19:13:43 -0800
Message-ID: <20261210031343.95380-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210021206.112209-3-lienze@kylinos.cn>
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

On Thu, 10 Dec 2026 10:12:06 +0800 Enze Li <lienze@kylinos.cn> wrote:

> If access_memory exits before the first update_schemes_stats(), the
> schemes' stats stay None and reading nr_tried at the end crashes with:
> 
>     AttributeError: 'NoneType' object has no attribute 'nr_tried'
> 
> Skip instead of fail when any scheme has no stats collected.  An early
> exit of the target does not mean DAMON is broken.

Looks good to me.  Thank you for fixing this.

> 
> Fixes: ce7a2834659f ("selftests/damon: add a test for DAMOS apply intervals")
> Cc: stable@vger.kernel.org
> Signed-off-by: Enze Li <lienze@kylinos.cn>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]
