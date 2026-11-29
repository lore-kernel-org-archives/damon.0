Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795913418;
	b=cVi8xQyWQJLFOd2vZdRPyB/B03V3gb9SmtomssxWHYSHXrF2T+LFvTnIBjQyvnZ86BOa
	 Vs1LoR+qLVXJqMGjRHBRRQhsUuuJLr6f/u3BwCN8QiARb0MA/qFRGIgEqML+if2wa8vOl
	 BnNO0FYxbGG/jOYr0xH4Y5hS7Ogv7O7pwrocVb8aN+Cb1o7NIXSt6jKdkk3agUXZSXcbb
	 gYRujHdIRaVFarNkKXdqUoIiFQE3skIPi9xPOQlbDGjfexdkzxZZXPKWvu/KN35T/JXmx
	 RZHumJoFYMfhBI7oR88+rDmj0gqyI27ETaFmKa2N1pOYVu1V7gAHBtWK78NLPCGYgEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795913418;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EWo2iAq+rmwJ4YgnikTqSlGec7mgm5VoEBC5vAxRdH8=;
	b=aeE2uSljTxaL5kC+IdUwskors34OysAzkcLMsLyDQObuBz/1d9bF5ilP62pLB/GIM5b1
	 2VI/USBzvkvzsrAa8vIQlXRD/LOKx5uOROasZWqb8eNN1ZpG9OH85uiX0FvmQM1tCpwx2
	 KydFlKqO3sZKiePMeblKLDp5RCsVkIjepjfviw8H2K5jLF/GMII/GHrwplYqH2Kfwdhn+
	 aKrCLobz6qHGQ/PDR18zJxUu72Fwt907jeJRo6yM/9sWcfZjLZL8WtAprk1De/Rpe4MOA
	 yY/U6GnlnxpM6w4kCfysUUnvYvtxz7Ng1Uktl+ln8xL0WndUCCtLVCeM4ysbenx90XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N4HEe4r6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93988606A323;
	Sun, 29 Nov 2026 00:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N4HEe4r6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E51161F00897;
	Sun, 29 Nov 2026 00:50:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795913418;
	bh=EWo2iAq+rmwJ4YgnikTqSlGec7mgm5VoEBC5vAxRdH8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N4HEe4r6G7mCjQohI/P5Oq3NBrIkoRT0OAJBQU70hxec4cFMjvU9LiX8HblPt929Q
	 c4/89wtRT75Ytc+lGNkofKFV26SrLsD+Udbp0vpbIzq0QQeTnGyrbdbtgj2xW2OZDO
	 QUTW+8qFFj0IxpnUxhRj/gyNdL0B1bq1yUlumkO9OldJg60TONPuqtvizpE7sFahur
	 XXstIBB7x5wfeJlkNgmEx2TgUdIOIBjgzKWSPe4sykfh7tOAkontd9BBo2hqjcU1Am
	 ELxaXaUT/KVF5FpCg6o8GIoYbCg6XPY9rh7RpOlrHmQFbaz0JFif8IjsbWTiVVGQmL
	 RldbALLggzoxw==
From: SJ Park <sj@kernel.org>
To: Enze Li <enze.li@linux.dev>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Brendan Higgins <brendan.higgins@linux.dev>,
	David Gow <davidgow@davidgow.net>,
	damon@lists.linux.dev,
	kunit-dev@googlegroups.com,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [RFC PATCH 2/2] mm/damon/Kconfig: clarify kunit scope of kunit configs
Date: Sat, 28 Nov 2026 16:50:09 -0800
Message-ID: <20261129005010.157174-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <dce12ca1-5582-4076-bccc-bd8a0bb9ea9c@linux.dev>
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

On Sun, 29 Nov 2026 08:37:32 +0800 Enze Li <enze.li@linux.dev> wrote:

> Hi SJ,
> 
> On 2026/11/29 07:01, SJ Park wrote:
> >  config DAMON_KUNIT_TEST
> > -	bool "Test for damon" if !KUNIT_ALL_TESTS
> > +	bool "Kunit tests for DAMON core" if !KUNIT_ALL_TESTS
>             ^^^^^^^^
> 
> Just one nit, "Kunit" should be "KUnit" -- the other three prompts in
> the same patch use "KUnit".

Thank you for finding this.  I will fix in the next spin.

> 
> Other than that, LGTM.
> 
> Reviewed-by: Enze Li <lienze@kylinos.cn>

Thank you so much for reviews!


Thanks,
SJ

[...]
