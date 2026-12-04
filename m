Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397946;
	b=kns7/D8IyetPEvMsxKTrE9w6Pwfw1iBgo/40eOKwQsmRGsJnPXdnanMhOzqz1KqSSNyN
	 840tzgoBn6qQkTWHo8CUhUUVHxMiSWkMs56+AwUyQglRPgroOFWnoxMGqDXWFLXm6zFpV
	 sZNsOS3FcjBCv8yWDbFBkxLYmxkBcr42TgwS+vUpREZPB05fyA0Pp4bhx2lHVTSWaCGSZ
	 4NPDE0ZPCkgFflkQ2D9Q6vwuNpfqWMKElUoVfa1AwBFC1JclWJoSSgS5qyBcMBmug3cDu
	 qA4o/RvVmkUo6iiSyiX0+4hKpgcY8iQ2dCc7QG+jM6kQc7Zm6wKmupSF/bvPPC22S+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397946;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=z50iT8OCMo378kb1fyrY0V/MGcl9ub+h0qrVrnZ7+4M=;
	b=MK1O9DReXoM4+MmjitM8aduTqc6BZm+0evW5mIGw4/60z3MNkWr53RJnYKZFwupHcR+P
	 BgdjuBjfyYYjzD93RSAj/x63ziaylfxMDb/vSoqNmntKzu/XrTTRHJvrpcNbuAkjsHfJc
	 ThnZXtXwKljEhszM4lPdFHFpAIfbmWrLBy+YsPWIM0FCyZgbxpEj+anIk7R4DoiKlmElD
	 6OxPWD/O8ms1T0TRHS033DD4gZhumsXpwV7XY8KsNXk3frD02zt9z1cqTf+ZcE6SwquXj
	 lA1M8prMx6O+xWyI5MlLRLZ4nHdj4HDqik2vMxFWBt/XhQ543+YfticNgY7Iefa9nmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YHJm/SRw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0965606A32C;
	Fri,  4 Dec 2026 15:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHJm/SRw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EA711F000C2;
	Fri,  4 Dec 2026 15:25:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397946;
	bh=z50iT8OCMo378kb1fyrY0V/MGcl9ub+h0qrVrnZ7+4M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YHJm/SRw5MhDfRxE6TWRjhLZtvrZ0eD22XSdLnpapyVsO/HAqqaHbXhuZTgwWYimn
	 InpgfKWzWgUShzRxE5dV/L1X9HxFvEzhiJ3ThR+ud3OxEpFj2O4Rp6bQp0m1yWQZ9Q
	 saYce8UMjJRDxSwQD8hhicHVx4EqY2DT9sohyDYhnzvCpgCJ1uVQ9Mh0rAA1NCAJ1o
	 ZkFfn/+9RAWaS6iFNkfDvKPmU9lSBrY2zPLeuDnx6t4faD7o0aIdGumNo87KRcP/9X
	 EddyOYbjxNdcrBLl7V5fSbzaPIdefnKHOmXEdahpdcCJbt3pOHL3bKtvt+WPkjPVec
	 EzUQS0uZSK+GQ==
From: SJ Park <sj@kernel.org>
To: Aveline Noir <jm5905938@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH] mm/damon/core: preserve deadlines when tuned intervals are unchanged
Date: Fri,  4 Dec 2026 07:25:38 -0800
Message-ID: <20261204152539.582522-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204-damon-preserve-tuning-deadlines-v1-1-fc3aca86a76f@gmail.com>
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

On Fri, 04 Dec 2026 04:47:59 +1100 Aveline Noir <jm5905938@gmail.com> wrote:

> kdamond_tune_intervals() calls damon_set_attrs() even when clamping or
> rounding leaves the sampling and aggregation intervals unchanged. This
> restarts the ops update and DAMOS apply deadlines. Repeated same-value
> tuning can keep deferring longer update and apply intervals.
> 
> Return early when both intervals are unchanged.

Makes sense to me.

> 
> Fixes: f04b0fedbe71 ("mm/damon/core: implement intervals auto-tuning")
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>

Reviewed-by: SJ Park <sj@kernel.org>

This patch is applied to damon/next [1] tree.  I will repost it soon (~1 week)
as an mm.git merge request.  So, no action from your side is needed for now.

[1] https://origin.kernel.org/doc/html/latest/mm/damon/maintainer-profile.html#scm-trees


Thanks,
SJ

[...]
