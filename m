Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598405;
	b=f45MlZjKo+VdEACZUVdpOPvbug8bUJB80KF1Swgc6KSf2rhHvOTa4Y0M4DpsXE8V8nLT
	 Sckl1DRxK93t0BrjuJV3SrK5TuYDQk0oveyLtc0SrmgB65dsMUtpVrOA5XpCzPsizQMkO
	 uG3XMbl9SknLgwloUHBDQGuZuYFmhoBxUvcPTqfj0oyoKcmlJLb23IxgysRFt2rGSNapo
	 Fgos/tMgML1U1OtGv6NLVaSvvqHgEwWSMUJKhanyQQBmxwgs8j7wL8OMYItQ+b0uDuObI
	 sPZltHFYpxeRaT3YqmKo5/uQpn57oq+nD5y/7nye8IWdJPKvkpXH7ayt5fdhKD/Qf5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598405;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MDXrVot6GJtDvrCKK+sTQELX8gDBpBNi4UeJ4jkPScs=;
	b=2QaxhyEEYYWulMRuT7zfZ9zW4g9pYWkRqyoD+Mm5ek3B1p8noe4TuR6nwyAR96o96NnY
	 qu0xiZmYIKkRTPIYckxfW1rSxCLPEmdaDZwT8Q6HbhP+P9TONpynGwc9BSEsWuwuF8vZ/
	 Era/hvvvUCYWwurDD+D6wrmAy8nZfD4JO4DoAKAhKp+X13ZK+dJ3rKUeHAMotQEceiYED
	 Dj3nBEZbg1lyWNa0bgk3bW+t5TR05D6gADrnnI715ZKPrULeL74LZiR0M6P1k4U1oYCbV
	 FtCgW/HiY1r+IA1ttwUWgpgOVGHBXrgOaitKzKastXRx5CW3kacfGr35+JW7mDXbtjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hs8nBh6Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D522606A6A2;
	Fri, 18 Dec 2026 12:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hs8nBh6Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EA541F000D9;
	Fri, 18 Dec 2026 12:53:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598405;
	bh=MDXrVot6GJtDvrCKK+sTQELX8gDBpBNi4UeJ4jkPScs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hs8nBh6QqBHmixm98DWqUjcft6E4mmmMZZphu74IGBl3eyd3G/lfWTkWqplRqYv6n
	 7tASk49EFQ5THxJyt1+/S+elPRXMZL/3OSQMui4KSVWcNNi2sSHetwi43dgX04NFls
	 fYFk7Gh86QoskaNYE7psSKusRDIiOA4QahHQ6eztlXZLIz0bJsyUiUJ6Eiv9c5/tVo
	 S6vv0JD+HKsiI11dgSgXLxy++DmvdZvelF4KycRvj2L+tFDDSChgrrIIPlMGr+S2Ff
	 F0UlqbR5sdChmnkZI4dGhuLdB8LNF6P/eQxDCYqrXmE8HiGxHGVpMsjFoChjxPlV0w
	 a6VRtnDT8Vj0A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [PATCH 6.6.y] mm/damon/core: do not update stat for core filter rejecting region
Date: Fri, 18 Dec 2026 07:52:40 -0500
Message-ID: <2026-12-17-1-daily-reply-0022@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216151048.119837-1-sj@kernel.org>
References: <20261216151048.119837-1-sj@kernel.org>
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

> [PATCH 6.6.y] mm/damon/core: do not update stat for core filter rejecting region

Queued for 6.6, thanks. I added the upstream commit line; the mail only
carries the cherry-pick line.

-- 
Thanks,
Sasha
