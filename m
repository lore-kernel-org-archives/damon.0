Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862715;
	b=t8ecPz05Lfw4Cw68Mb54HaXRNkpFb08I5Qw15al0hdYSRrkddT9ICt77iH5wHiDEynYI
	 4EZyvyF7M1fBWWCbUwrsXV9HAyUETvGQ39Yj6eLlJmMyz4Foeaa3lW+GTYAg8xEXbsLic
	 I1bX9xJXY1OOYlrK4PxDlauMIViTzXtUXqhi/UUWAyIPz6ShYvjdq95TCosLkk2f0Kn31
	 y6bZrFuwowja006pLLZpr4AQfhaP9O7w77K75Cj2zyP58DlagE/MRgKG9fAjoWxB8widH
	 EfIk1z6dV0oGyZcRF+n44ByqiwFTHT+5ZqlyQ5RB/ajS0D0s1+mNo2iifdPFs5MKAOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862715;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IqkteteYAxPra4aTKG3kg0rrTV/SmDbRJNXeOJqfgP4=;
	b=ohCc05XtCoCMT5UH3OvETXYwFZvF4PUNapNlFsAZa1dSdD5g00XfCB4miOdIPtwVEajV
	 n56JR3Lb9YRT8ti/00PZ2PtvW6rBDRfebJ8BUJRSetzsEUH8ZQJULQSFhpz3IIR28eyo+
	 +DtBpue6xRTwkfjpTlcw9FxDnNPHgjjixVXwAVbCR5nTMw7Z0F7yvqARvkzHz3okjBChT
	 RJRU6cIa0GcZju6MlQhs8Ex7yYAaO38wZbrPCNYZfcEA7DlbzH/K1JfJc8cReyYwA9gjL
	 nirCtWIGJosACZwKp39S6MfOB948uY2OfAuLES4i9En0WpbRiwp/IUP1GxWYkTJ7t8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Tj2MNG/i";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E047A606A337;
	Mon, 21 Dec 2026 14:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tj2MNG/i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 489BD1F000DD;
	Mon, 21 Dec 2026 14:18:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797862714;
	bh=IqkteteYAxPra4aTKG3kg0rrTV/SmDbRJNXeOJqfgP4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tj2MNG/i3aCBGtYY9TFXke/PRsh2qLUM1Lf1zNve+1vpXiIDSzcfz/BSr7tjddIG6
	 j2Nc/z00Qc6YwIINhAEvbPCCZVDTCce8RubELU7lf7WGwz74dP86iWCIfJIr03LodO
	 mAfEJOOVULNacLqzxjqdI0CuLmAqGunluqGn+XlgzhS5V79y2Iz8cEMdiRdWp0JwR/
	 PE+HfvQxXd8Y18uhwVg6XMHXzR5bsyj6gr/iTwvRM0czdk3Rnwbfr0KmJqvrBqoCh6
	 f58wXtD1WZvdk8q/B7qUZfQd7IF11GdT7M3SCJtsVuSoBqdB2RlkFurB3H4yye38jh
	 V2SPZ5VLhbucA==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v2] selftests/damon: skip drgn-dependent tests when drgn dump fails
Date: Mon, 21 Dec 2026 06:18:26 -0800
Message-ID: <20261221141827.98150-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221083400.629876-1-lienze@kylinos.cn>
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

On Mon, 21 Dec 2026 16:34:00 +0800 Enze Li <lienze@kylinos.cn> wrote:

> Both sysfs.py and sysfs_no_op_commit_break.py dump DAMON status via
> drgn.  They exit with 1 when drgn is not installed or cannot be
> executed, which the selftest suite reports as a failure.
> 
> An unready test environment does not mean DAMON is broken, so these
> tests should skip rather than fail.  Change the dump failure exits to
> ksft_skip in both tests.

Looks good to me.

> 
> Suggested-by: SJ Park <sj@kernel.org>
> Signed-off-by: Enze Li <lienze@kylinos.cn>

Reviewed-by: SJ Park <sj@kernel.org>

I will add this patch to damon.git for-next tree [1] after 7.5-rc1 release,
with the Fixes: tags that Sashiko suggested [2].  I might make a few minor
commit messges if it looks needed.  So, no action from your side is needed for
now.

[1] https://origin.kernel.org/doc/html/next/mm/damon/maintainer-profile.html#key-cycle-dates
[2] https://lore.kernel.org/sashiko-outbox-281258@kernel.org


Thanks,
SJ

[...]
