Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561459;
	b=rgdqZhxxUXWSZL2iFkZvEiFe/D1ZVFdKWJm52d46rv21EJnGDT7fOaa0FdN9ovn+9J3Y
	 hqGJv/7ozPu69saSi+aartmtu7KYtEUDjTH7bBS5jpk+xNPQ2KxYTpZbljE2x/D168HuE
	 kVvJNM/COpM4evKnx9tEvLvyZUDOv2iBJFmHMdPYaT6MKuY/6JVw5XO7CKTMxC6gBSuVD
	 2Stctjbum37zJEEUFbY2jzNfBiy3eBs+Q/sI6sM5FFMenmlRtyRu3Nsakh8O8kLWopHw3
	 LvG6so9Rm4uG0qJJzYfuAg4mY5iDnNRCYFfdJbptDJ+4JiIwCgWv/yWSpReH0ojoswg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561459;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9iUzS2UItRr0uOq89w+V+ofNgi6w7iS/A9Ot3lHOoiA=;
	b=WmpcsnqcmytwzhUsRJJjO+Qk0gTMCTWN2oS7Q22OEn8z0foopEfhpVWCruMZu3O9SCHG
	 Ir40+/qXanUM8LowVFCxzJyRSdate6DifJ4zuq7/y+2UNO8OKVNMmygFk6wCTPYIfXcXq
	 E4JS2ENZOrS/bJUIGtQtH9dQhpmtRl4Y0q0fW8yhP9nspv7esM+27p8lh1y7P7XU5B+fA
	 UUMMyrSP6Hr/bbcJBpLb1nIcJGckZYm25xsV948SK4QA89q7htAtm1vr2SV6lds06SDuk
	 Zbkx85dPgEWgI0NugSAfiVKu/8EFnB380TuyaF+JYWZV28Ehdc+FVu1iLj5TZ/JBhBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+f5J8X7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 302C9606A31D;
	Fri, 18 Dec 2026 02:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+f5J8X7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8399A1F000D9;
	Fri, 18 Dec 2026 02:37:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797561458;
	bh=9iUzS2UItRr0uOq89w+V+ofNgi6w7iS/A9Ot3lHOoiA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N+f5J8X7AqaU/wxEFTDaPpZYnx00JhrcBFssnbTH/Ro/fV/YQOXZGmO4XLoQ3KZz8
	 YRJ0rDRTlYOfu0NKmV1Odc553vBm3t09XV0bv7YOdRzA6W6eDeZ4wHZO2XkQYECfwb
	 VzBsYXatyo/o8SSGmmlI7gAvHX3mccH0KPYE8Vf15NzE5Tge1citBSYAATzJWk8Yvc
	 ZiWIgl4rrliUVfhZLXqTy1UZL5CjfkRPq+/+ZR5Wq4n0WLeuM6tofji/Cwp6aFMOra
	 9NJX7YBAKhKCGueXS2hZ/B4JbfXGXHv3tCGUasKfST9CfmSJrs8h0BY3RA2x8jE5BR
	 GGtOtLxXFNLUA==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 4/4] mm/damon: add KUnit tests for report rejection and queue behavior
Date: Thu, 17 Dec 2026 18:37:31 -0800
Message-ID: <20261218023731.183145-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217205845.42772-5-ravis.opensrc@gmail.com>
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

On Thu, 17 Dec 2026 12:58:45 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> The report queue currently has no KUnit coverage for range validation,
> timestamp cutoffs, ring wraparound, or busy-submission accounting.
> 
> Add damon_test_report_reject_ranges() to verify public API rejection of
> empty and inverted ranges without altering timestamps, and

As I commented to patch 2, I'd prefer accepting the invalid ranges as long as
it is not causing real problems.

> damon_test_report_queue() using a private four-entry queue to verify
> zero-based ranges, timestamp cutoffs, ring-wrap replacement, and -EBUSY
> drop accounting under a deterministically held lock.

As I commented to patch 1, I don't see real needs for -EBUSY accounting.  Hence
same for the test of it.

> 
> Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
> ---
>  mm/damon/tests/core-kunit.h | 72 +++++++++++++++++++++++++++++++++++++
>  1 file changed, 72 insertions(+)
> 
> diff --git a/mm/damon/tests/core-kunit.h b/mm/damon/tests/core-kunit.h
> index e7cef4792923..ed5efa05233c 100644
> --- a/mm/damon/tests/core-kunit.h
> +++ b/mm/damon/tests/core-kunit.h
[...]
> +static void damon_test_report_queue(struct kunit *test)
> +{
> +	struct damon_report reports[4] = {};
> +	struct damon_report_queue queue = {
> +		.lock = ATOMIC_INIT(0),
> +		.drops = ATOMIC_LONG_INIT(0),
> +		.size = ARRAY_SIZE(reports),
> +		.reports = reports,
> +	};
> +	struct damon_report report = {
> +		.type = DAMON_REPORT_TYPE_USER_REPORT,
> +		.addr_range = { .start = 0, .end = 1 },
> +	};
> +	struct damon_addr_range first = report.addr_range;
> +	unsigned long first_jiffies, last_jiffies;
> +	unsigned int i;
> +
> +	KUNIT_ASSERT_EQ(test, damon_report_queue_submit(&queue, &report), 0);
> +	first_jiffies = report.jiffies;
> +	KUNIT_EXPECT_TRUE(test,
> +			  damon_report_queue_exist(&queue, report.type,
> +						   &first, first_jiffies));

I'm not a fan of tab+spaces based alignment.  I'd prefer columns as much as
possible and let Vim's auto-indentation to decide how to wrap/indent, unless it
makes readability significantly degraded.  On my system, it suggests below, and
I think that looks good enough.

        KUIT_EXPECT_TRUE(test, damon_report_queu_exist(&queue, report.type,
				&first, first_jiffies);

Same comments for below.


> +	KUNIT_EXPECT_FALSE(test,
> +			   damon_report_queue_exist(&queue, report.type,
> +						    &first,
> +						    first_jiffies + 1));
> +	for (i = 0; i < queue.size; i++) {
> +		report.addr_range.start = 10 + i;
> +		report.addr_range.end = 11 + i;
> +		KUNIT_ASSERT_EQ(test,
> +				damon_report_queue_submit(&queue, &report), 0);
> +	}
> +	last_jiffies = report.jiffies;
> +	KUNIT_EXPECT_EQ(test, queue.nr_reports, queue.size);
> +	KUNIT_EXPECT_FALSE(test,
> +			   damon_report_queue_exist(&queue, report.type,
> +						    &first, first_jiffies));
> +	KUNIT_EXPECT_TRUE(test,
> +			  damon_report_queue_exist(&queue, report.type,
> +						   &report.addr_range,
> +						   last_jiffies));
> +	KUNIT_EXPECT_EQ(test, atomic_long_read(&queue.drops), 0L);

Unless we agree to add drops accounting, this would need to be dropped.

> +
> +	/* A private queue models a held lock without disturbing producers. */
> +	atomic_set(&queue.lock, 1);
> +	KUNIT_EXPECT_EQ(test, damon_report_queue_submit(&queue, &report),
> +			-EBUSY);

Above looks good.

> +	KUNIT_EXPECT_EQ(test, atomic_long_read(&queue.drops), 1L);

The above needs our agreement for drops accounting.

> +	KUNIT_EXPECT_EQ(test, queue.nr_reports, queue.size);
> +	report.addr_range.end = report.addr_range.start;
> +	KUNIT_EXPECT_EQ(test, damon_report_queue_submit(&queue, &report),
> +			-EINVAL);

Again, I'd prefer simply letting the zero length range and just serve as
requested.

> +	KUNIT_EXPECT_EQ(test, atomic_long_read(&queue.drops), 1L);

Again, I don't really feel like we need the drops accounting.

> +	atomic_set(&queue.lock, 0);
> +}
> +
>  static struct kunit_case damon_test_cases[] = {
>  	KUNIT_CASE(damon_test_target),
>  	KUNIT_CASE(damon_test_regions),
> @@ -2583,6 +2653,8 @@ static struct kunit_case damon_test_cases[] = {
>  	KUNIT_CASE(damon_test_last_region_quota_reset),
>  	KUNIT_CASE(damos_test_sz_ops_filter_passed_last),
>  	KUNIT_CASE(damon_test_call),
> +	KUNIT_CASE(damon_test_report_reject_ranges),
> +	KUNIT_CASE(damon_test_report_queue),
>  	{},
>  };
>  
> -- 
> 2.56.1
> 
> 


Thanks,
SJ
