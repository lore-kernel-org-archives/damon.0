Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398513;
	b=1vSn5feu1EDF1aCsIUCspZlMgWeDPzkgXr/5Uzr1UvbVNCJo8SsA/2CQVldMDWTDJUhh
	 MmWlfh/qEIeb8bdhudCbUxwA5EUq5jAJpWt/Jg6b8Bh/ZnRQM/CbOGquD39ENandzhrqQ
	 991X43M5u2SJD8r3Rx2P5A6TnGbouEVcxscwXRUi0DrWrOt/VmUqUTagZ2C8EWBcOy2nv
	 b40NDvWLwTId/zN8YsrM2gpoWcxZd/cgmLFlbNdG077Ex5jFC5VS0di1lNSGXMcphkb/J
	 csvQKVD+viiLVPWwYeemISArrkbp+0wCYOf8UhgIwj1hiJ3CaX6U8TGuQqBFV32B4oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398513;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=N8YJnP5mSODhEdtKJJLCqGxHrKBP8J0NuPWePBlH+qw=;
	b=1v/VpYQIIVNlO7Qbh90nmwu5PHJWwy7gIZonNO0zwytYNiZXD3LnX7NTRKO7E/xWYDWc
	 TCm1XwevkppMEQ2kLJPP5GAFLnbreQ/tcgCZ/TRzC+YzPnCtg6cZ02SF9E3cE9f7gcZHp
	 LNU5TIoo5w73r3WQNDD5qqISQFNrOHHYDas/w2Prj4QmCrIwS9ihUrFrJ5PeFE6AHw4nN
	 NfaJ7ZbQJbizyTrVKd1iiVVfVs4SpYjf1AiWRxYzv9Rc7NRB0nYs7FZPz3cYSnxe9v3oT
	 JT+fkUtu0uzrBz3GCcgJqFMlANgDGOFkx0Ua+6/f+4Kjci4+wuycdQDFRdOx7Pme1yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+eaMTYi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7987D606A696
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 15:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+eaMTYi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDA361F00934;
	Fri,  4 Dec 2026 15:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398513;
	bh=N8YJnP5mSODhEdtKJJLCqGxHrKBP8J0NuPWePBlH+qw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I+eaMTYilSMqP/x8ClPwS+r0+lF5bbBvnLkCvpfIN7Jm4vFXvzw4/t/V2DQYRvnOe
	 tpyCfLx1xq5CsXLZ2LHylpREzDN2jCdFP/oInfdyvIGr6cXusZhZAiffy9BuurVOzc
	 5EH+sXxs4uB1Bw5pNj4lxD2hhfLgOfG7LOhS65cSr5/gSot3aFwEWQx/ZmTFcHa68J
	 IdfXj6s6ezk5D/kLSo8R6oqWStFooFDroQgMsTjanpGHJCuyvhHHwBqI6BcEocs7n1
	 7bfzVKzIQCqdunZd2NNIwrW1V2FZZyqq9wbv5X7hxGVpG/zaAwHZxXl+ROjVKbr6QT
	 7SJVz+xahrNIA==
From: SJ Park <sj@kernel.org>
To: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2] selftests/damon/sysfs.sh: fix typos in test messages
Date: Fri,  4 Dec 2026 07:35:04 -0800
Message-ID: <20261204153505.583808-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <86DF2C16EB9B70E8+20261204081128.377190-1-zhaozhengzhuo@uniontech.com>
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

Hello zhaozhengzhuo,

On Fri,  4 Dec 2026 16:11:28 +0800 zhaozhengzhuo <zhaozhengzhuo@uniontech.com> wrote:

> Fix typos in the DAMON sysfs selftest failure messages:
> 
>   "invlid"   -> "invalid"
>   "uinvalid" -> "invalid"
> 
> These strings are only printed when a test fails, but they are
> user-visible, and the same function already uses "invalid input"
> for the producer_state test.
> 
> No functional change.
> 
> Fixes: e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic tests for admin/reports/")
> Signed-off-by: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
> ---
> v2:
> - Quote the full subject of the fixed commit in the Fixes tag, including
>   the trailing slash of "admin/reports/".

Please don't post a new version before ensuring the discussions on previous
version is completed, from the next time.  I already applied your v1 to
damon/next with the Fixes: line fix.  I will hence ignore this version.


Thanks,
SJ

[...]
