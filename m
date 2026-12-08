Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742687;
	b=RPPLiQNTbubXe8/xFo+mwesbgA9YINpDQzwMafljZQPk5nnZe+NgDXJdgewns/x1JJ8s
	 OG0XCTuzBgCap9qApzn56Ec7whDvOPQen8YYAymM1tXTviC1bEEOGkcHFyMJ3Xwxvk+lV
	 l5bvXpeTSnmof1Wfp7KXUTpIBHwNQcpADFPtd5Ej9RcRkL5mY/lks69TrxV4Qeh84qzmz
	 oqFAlIK4RIqfYVZ5EeY9R+TC1QbtSwsFqsZuAzlF9KYZlNMnMmIFL15CJHr6WuCG7CEi9
	 P+P8LND7CUJ3xof1UiRr5dtNMBW2jHEF/ysppFYk6mhGL3zAQ5JBqkMVmYR9nRJsi6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742687;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=I5WX7tlctTFYzu+G2OhtVdxAKFkn2C9p1J07r79XVFM=;
	b=j1EOMh+nY/V2wpCMvLUTOoLNVHGsYDgutmUYnmwBMEjg98bsi4YKSG09I9mql2ehxdBL
	 q515t54c3rXd0k4JWEsIrvf9pP1v/bH3y7jV/SA1g70rPK3yee1fTkJqM7Dr2pL6FXdxA
	 BqrEId32OzAhRmUHZK6mHieJbLyuBaJk7EIj/MI9Bd234sIHANShEl8GOHsLa7NG3nnsY
	 W8tF4NxcrRmpTweX3PEV16ypNZu+ug23mml+/S1CgW1j6/d829zLmD5m8Wn42jJcSwZfC
	 N0lRzoSHO65IWUBlmOLMEsHsrjwmf43WGwvvN+D8DTVYjxtJPnqgBUmq+u4at1vpXEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lfU0v0gw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5622606A31D;
	Tue,  8 Dec 2026 15:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lfU0v0gw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 234A01F0092B;
	Tue,  8 Dec 2026 15:11:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742687;
	bh=I5WX7tlctTFYzu+G2OhtVdxAKFkn2C9p1J07r79XVFM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lfU0v0gw9D7tqRw2G14lYbrR5CtFJpmNqBclFODX240C2yCKUeJLLobHvxxi5QHak
	 ZDVDoWoSNpuhY52/c/VuTGCX5YYMJi2kMIMFJGj2wB1Qn9dPsmGT+Hd8HwIcm2aic3
	 Go8KEVW8FAc3PHg1qUe57yhwIANTySvPTVvToJbZEZE6yvTHyCyBlsLYPY13wU+To9
	 EECXyofu8iSOTrDzHfrw24BcpwWDXWF6//V4Q5rRcKuP5w+nqB6JC/1VhBB1Etl24E
	 uAigv86U6MEH05e42pdOvTiBHetoZFzw9vbt2O1KOxqcvEH2bJFJWIjGACdyToWEF2
	 1hVbA6gfDOxlA==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] selftests/damon/damos_apply_interval: handle early access_memory exit
Date: Tue,  8 Dec 2026 07:11:00 -0800
Message-ID: <20261208151100.95247-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208022729.135613-3-lienze@kylinos.cn>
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

On Tue,  8 Dec 2026 10:27:29 +0800 Enze Li <lienze@kylinos.cn> wrote:

> If access_memory exits before the first update_schemes_stats(), the
> schemes' stats stay None and reading nr_tried at the end crashes with:
> 
>     AttributeError: 'NoneType' object has no attribute 'nr_tried'
> 
> Skip instead of fail when any scheme has no stats collected.  An early
> exit of the target does not mean DAMON is broken.
> 
> Fixes: ce7a2834659f ("selftests/damon: add a test for DAMOS apply intervals")
> Cc: stable@vger.kernel.org
> Signed-off-by: Enze Li <lienze@kylinos.cn>
> ---
>  tools/testing/selftests/damon/damos_apply_interval.py | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/tools/testing/selftests/damon/damos_apply_interval.py b/tools/testing/selftests/damon/damos_apply_interval.py
> index 0ad110be0fb9..0c8b4b7f9b1e 100755
> --- a/tools/testing/selftests/damon/damos_apply_interval.py
> +++ b/tools/testing/selftests/damon/damos_apply_interval.py
> @@ -49,6 +49,9 @@ def main():
>              print('stats update failed: %s' % err)
>              exit(1)
>      schemes = kdamonds.kdamonds[0].contexts[0].schemes
> +    if any(s.stats is None for s in schemes):
> +        print('scheme stats are not collected; skipping')
> +        exit(_damon_sysfs.ksft_skip)

I'm not a big fan of 'any'.  Could we make this more stupid and C-like, e.g.,

    for s in schemes:
        if s.stats is None:
            ...


Thanks,
SJ

[...]
