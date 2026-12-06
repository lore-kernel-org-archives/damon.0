Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583637;
	b=ogoan9UamrSXMgEJb9/pHU1mgCdcess/RTF/WU92siEterNVv4e85K05Fdg/SowlnTtJ
	 oPC2p8c0mA8IL5Z6O9jlC5PlboTx9fC3t1tlP6uhcvTlYvS9CvTrONVvWkX6uwe7iQPni
	 EnzehZcvyH28Lj63c7Uv0WaQPbeei3VPdnPJOkQHRGh5VQQDUbUGSwWgcZb5TpJTCWrqj
	 kvhqaOOrg5Is53K2BkZsQ5w9s+x9gulplTNCGq7Nhm2pjZNbWJOYFECZ54rc4CkXvJZdu
	 ZqxDjatAruEUHrBLTsUaqj0FPWB1LHvfo2LP73TJd+5nBd/zPLM69daOoDeEjKBrqwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583637;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=29LYX0kZpzd06QBCMVfXyAoKmY1ycq1mvfpKykdBEDk=;
	b=ODXKA9B68YtQTrZsIcNl03aAXp7nf2Zzfq/K7Yyg3lEY0a1akEqdV8EMfWbJFe0sn7hE
	 rT2vQcekEC80WONyOn0eK5oAiwAGfKPDoD/NLcyA2U1JwSz6mZlXATZf3DgYHwchLscIp
	 u15fygSuWm9Nw33LNbNMqy9H5G1PJTMegR+iswHwVsKp5exJot2fNnL0TV7jCg+awB8wu
	 VkN6J4lcL8lAq3R16YAHzCsLZL60hCi1x7P6k/Y76oee8K8+nSCj4QLMdpB5HIiHtFpgX
	 8inorS61hXgIsuUs876yQag2NxBBhBnpanlgcwk3Ft02aBESes3pAKF13CIbUmEckDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SUu7gy6P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3746A606A333;
	Sun,  6 Dec 2026 19:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SUu7gy6P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA5FF1F0092B;
	Sun,  6 Dec 2026 19:00:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796583637;
	bh=29LYX0kZpzd06QBCMVfXyAoKmY1ycq1mvfpKykdBEDk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SUu7gy6PFidmoy7fpXQ92RXaJJDB6HLqjyfg3F7UTDUP4lCmIu2QoEdgJVwM2knNK
	 K82BR2PcQF3Qd4XC/NFBZX9Guvld6+Ht1h3LPp+yaOMjwfCVFHw9qtnhHYS+5OYJHn
	 RSAEaXRPaY8t2TaxDpU0LyQ/KneJHA7unolloF6UBJC+E18/09pG/ukNqvb36V6Wxw
	 8UGs6fKim9PUGeBA8EGi+d80+KIakMld0FiAfR4VQU0zDH/acUAi7xl+JsVYDgvKW7
	 or9UPCBBOaN0VavqtToBgd8gatLZLpEaIGLbkrdtwP10HMfZm19TlsJcnPEh0s6JHY
	 PHOcjk85kxhYQ==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 2/2] selftests/damon/damos_apply_interval: handle early access_memory exit
Date: Sun,  6 Dec 2026 11:00:24 -0800
Message-ID: <20261206190025.87138-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206095226.310682-3-lienze@kylinos.cn>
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

Hello Enze,

On Sun,  6 Dec 2026 17:52:26 +0800 Enze Li <lienze@kylinos.cn> wrote:

> If access_memory exits before the first update_schemes_stats(), the
> schemes' stats stay None and reading nr_tried at the end crashes with:
> 
>     AttributeError: 'NoneType' object has no attribute 'nr_tried'
> 
> Check for that and fail with the child's return code instead.

It doesn't mean DAMON's functionality is broken.  Let's skip instead.

> 
> Signed-off-by: Enze Li <lienze@kylinos.cn>
> ---
>  tools/testing/selftests/damon/damos_apply_interval.py | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/tools/testing/selftests/damon/damos_apply_interval.py b/tools/testing/selftests/damon/damos_apply_interval.py
> index 0ad110be0fb9..127253f29c9f 100755
> --- a/tools/testing/selftests/damon/damos_apply_interval.py
> +++ b/tools/testing/selftests/damon/damos_apply_interval.py
> @@ -49,6 +49,12 @@ def main():
>              print('stats update failed: %s' % err)
>              exit(1)
>      schemes = kdamonds.kdamonds[0].contexts[0].schemes
> +    if schemes[0].stats is None:
> +        print('access_memory terminated early: %d' % proc.returncode)

It's unclear if it is due to access_memory is terminated.  Let's just say stats
are not collected.

Also, what if the second scheme's stat was collected?  Shouldn't we test both
schemes's stats fields?

> +        err = kdamonds.kdamonds[0].stop()

You can use kdamonds.stop().  Also, because this is 'vaddr' mode, DAMON will
automatically be stopped after access_memory is terminated.  So this is not
really needed in my opinion.

> +        if err is not None:
> +            print('kdamond stop failed: %s' % err)
> +        exit(1)

I think it makes sense to skip instead of fail.


Thanks,
SJ

[...]
