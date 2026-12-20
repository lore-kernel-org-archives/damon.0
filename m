Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797804306;
	b=V1OT1do/ce1Rvuu2THqXIThi1iUBWSCu1o1+f0rnVJheMY5eWqOfniqKdPAc+4D18XKZ
	 gixhEszoe83m3/r9k7Her2GxXDGQij5jJB+03x3hQq4QO/iW5giolYb8SZL2lHrssFPwc
	 C8MuJ4LG/4sJybi4xtRa8oUfGOeA0KjtzlUaWye/jXeG9qBp5Gk4GgoqtQMSmXuLUqVPx
	 y70CFWm0m0prRTNx2ldNqzgNNcVnBo2q6/wJTZIahVpcw8R67FDrdJjEvmCNXktmB6E6m
	 +dHEEUCHfN5/LRXlQQkUaZkRY8yP2X6cHkJEFxMppzhHI9MerhZ+8RpR/f/1Y4ycAFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804306;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DdZOiDlY3DUqAu2p5GQYB+qitbokJqtEzhUh0JoRAKc=;
	b=JnuSsj0Rtt1b9vbIfovnBAk2cWn14NZw+NS+IYVRdRFBm+JmBwRRGaH7dDFJTRKi6YWe
	 QZSgLZ4QrafdUkpRlByMu9KBIS+AaKQZpXFCzbNucjugb23s1j/yFAOdA0pIk51ZfDO8f
	 xEtJ7iR2sk2IR6HV0HX2famLsbL4CmCJZCjVOUXgMTK8ZefAUZWxB+dgXa5kYWJLqEDw/
	 CNGq9vk6OzWfTp0PK/poabAGPSjeltvgdzG44Gb1AwJThVNoDsgvyMSkE1mryENs6er0K
	 jElZCurvzmQsElQ5rDImWnNqobgQnlBOZYbowERtCmT6eUnpa+6cDYqfl3fFv34h9tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nlu7fqBG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C52BF606A31A;
	Sun, 20 Dec 2026 22:05:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nlu7fqBG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18D521F000D9;
	Sun, 20 Dec 2026 22:05:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797804306;
	bh=DdZOiDlY3DUqAu2p5GQYB+qitbokJqtEzhUh0JoRAKc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Nlu7fqBGb4yAGCT1ATXm+Y7FUUWRy9xsQ2dMToCmJFK7H19gRKwFwS+EWe1hTmUZb
	 QJ0jSztzZU1aLN1Qh9WouFHeIb1VNlurlAm6Z4uiinbofjCQvVD8x4SP+qrZ7PmNuE
	 0ZQEf9/2VzmTnkpkXsxz0viAYN7FCs+w0HyLJs8D4x7A+k+HFD6E7mS5h62BQjTivc
	 ge4iQ3DiEpmpQrriy0xwrTbdo+bsuTZHaYLQlN670D8iZ53hQWvJ62zqr7YlF6onRT
	 ynu2sSL3nxRL8aZhvdaq08FXCKUuehpqD+F9CsJ0PdbpHz/sN137L/zpLLbDHK3ikT
	 SFWKf8pq3Wkgg==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v3 0/2] mm/damon: factor report queue helpers and tests
Date: Sun, 20 Dec 2026 14:04:58 -0800
Message-ID: <20261220220459.111681-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220193713.65239-1-ravis.opensrc@gmail.com>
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

Hello Ravi,

On Sun, 20 Dec 2026 11:37:11 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> This series factors the report queue helpers behind an
> explicit queue argument. KUnit tests can then exercise a
> private queue without disturbing live producers.

Thank you for revisioning.

> 
> A v2 was prepared but not posted,

From the next time, please don't bump version number based on something that
not posted.  Also don't mention unposted things at all.

> so the changes below
> are listed from v1:
> - Drop the nr_dropped ABI. User-space producers receive
>   -EBUSY and can count failed submissions themselves.
> - Drop empty and inverted range rejection. Input
>   validation remains the producer's responsibility.
> - Rename the helpers to damon_submit_report_to() and
>   damon_report_exist_in(), as suggested in review.
> - Trim the KUnit tests to queue behavior, including the
>   held-lock -EBUSY case, and use plain tabs.
> 
> This series is based on damon/next. It should be applied
> before the hardware-sampled producer RFC, which extends
> these explicit-queue helpers with producer matching and
> replaces damon_report_exist() with
> damon_report_exist_for_producer().

From the next time, please do following, too.

- Post a new version as a new thread, instead of a reply to the previous
  version thread.
- Add full changelog for whole versions.

> 
> Ravi Jonnalagadda (2):
>   mm/damon: factor report queue helpers behind an explicit queue
>     argument
>   mm/damon: add KUnit tests for report queue behavior

I left comments to the patches.


Thanks,
SJ

[...]
