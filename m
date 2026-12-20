Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797803952;
	b=zVM6ECQphAGQiZGV7OT9EKzgSKhc53U/EJnKxDmX7qNTJd4gPRwWsH4QxzrUum3A/elo
	 Dsy9coxWC5Jnc7N4gPja2x+mu474KUtVHCalYd53DrFAgfSMPh2R6uodvfbBNBn3uEg9j
	 bKVjgVnkK7YtaXykGdlw3iK5vZDaw5OnpB9WVDWX0tDdQda1QOIxMPZ5rS2OeHLGsltGM
	 qw3Z6o0tjSqqgCIeyx9yWbgyce2IbCVsDlimIA3xFVUSxuVioXDpJ6wypSJ6LDxMKuIJN
	 mWvutTEZgqeQbz/lRgSSrofKJaD401RFjXtfCnl1VC8QSJZi3GD9jftNYUBw3kwkApA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797803952;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8ORiN+0NylSWEEuzh6kZUIeHTG0+xBlzLdKCTQ1ZbiM=;
	b=oolKXwafcOrIoWTweyQNRYd+K3y6hbxUwDYrZU7WSU039bwxQF9nHSkrICsHWzs/85om
	 OPFqWvyijZ1Ow8zAZin3KlNAPgbrVX8b6s9mOCdYooAwGIp/taw3XYopNzl5lpSDbUHlR
	 VSE3M2MU98NwfUl74Mf4x5KP+f5QVp8+2VNJ8W3ONsNLU7cAgO3fnLfVlgwHBPr0E8GZr
	 D2mCxSLOi4x4BDaVcNHhI/J7qw33mbsj8p/q+88Ce09i1MgQ4Fur1hS/w4Ov1zyZg/RIW
	 4m89l6ups+XmPu5qO6FvY9h+GJCavZwf36skrInbVKr0CXg6FtiqtvlJdvDwZyC9fvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ke/uZXRO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B6D606A31A;
	Sun, 20 Dec 2026 21:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ke/uZXRO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B0181F000D9;
	Sun, 20 Dec 2026 21:59:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797803951;
	bh=8ORiN+0NylSWEEuzh6kZUIeHTG0+xBlzLdKCTQ1ZbiM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ke/uZXROkPRXbe5x+M/Yw0BhF9ay/n61P2QWpa4+krXpGmvhXRrRAPbawkGA/9sqg
	 x1tFu7pJlW1of4cb6lxWDJ7wmW2QTLOWEMgaGERcqU8c6XK7dukuF6hDADrNhGvz8O
	 3pccPt2wT1rwku+tYShHTYpux9YfxcVm8m5l5zuqBPNenMp0b44DB34uGJdN12AkI2
	 GQAYCgGdHBnBlkrN8b0MFYHtmrS3XMtNVwAcpTWax7ni08/N87qdY6LJZjQnar6WBm
	 ebKfUePkH0quzJEAqXVaHaIsc6YK4MummbwX9hswMkPMq3et7ElTzkEOSnrNMFmFLN
	 mDJUO8Df2O7AA==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v3 2/2] mm/damon: add KUnit tests for report queue behavior
Date: Sun, 20 Dec 2026 13:59:03 -0800
Message-ID: <20261220215904.111284-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220193713.65239-3-ravis.opensrc@gmail.com>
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

On Sun, 20 Dec 2026 11:37:13 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> The report queue lacks unit coverage for timestamp cutoffs, ring
> wraparound, and busy submissions.
> 
> Add a test using a private queue to cover zero-based ranges,
> timestamp cutoffs, replacement of the oldest report when the
> queue wraps, and -EBUSY under a deterministically held lock.
> The private queue avoids interfering with active producers.
> 
> Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
> ---
>  mm/damon/tests/core-kunit.h | 44 +++++++++++++++++++++++++++++++++++++
>  1 file changed, 44 insertions(+)
> 
> diff --git a/mm/damon/tests/core-kunit.h b/mm/damon/tests/core-kunit.h
> index fdc2ac51ccbb..323bb0280404 100644
> --- a/mm/damon/tests/core-kunit.h
> +++ b/mm/damon/tests/core-kunit.h
> @@ -2556,6 +2556,49 @@ static void damon_test_phys_addr_over_4g(struct kunit *test)
>  #endif
>  }
>  
> +static void damon_test_report_queue(struct kunit *test)
> +{
> +	struct damon_report_queue queue = {};
> +	struct damon_report report = {
> +		.type = DAMON_REPORT_TYPE_USER_REPORT,
> +		.addr_range = { .start = 0, .end = 1 },
> +	};
> +	struct damon_addr_range first = report.addr_range;
> +	struct damon_addr_range *last = &report.addr_range;
> +	unsigned long first_at, last_at;
> +	unsigned int i;
> +
> +	queue.reports = kunit_kzalloc(test,
> +			4 * sizeof(*queue.reports), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, queue.reports);
> +	for (i = 0; i < 4; i++)
> +		seqcount_init(&queue.reports[i].seq);

Seems this patch depends on a patch in mm-new..damon/next.  The patch is
unstable.  Please reabse this patch to mm-new.

Other changes look good.


Thanks,
SJ

[...]
