Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827933;
	b=PepdoyM6NehYoXzp9EKUglDrc0EBAdoeA2epjO3FNtScEE7vDqAuYz5wNhy9oO9xmtbl
	 6ptL1OOyNu0Ex4xAfAfi2WFMemqlqtFp2UT+DryL1LhWH3r14vEpCIpwqgj9ZJZmpmTCP
	 7OY2jLUL7bd3huDYRPAiUvMH4Rcj4Zb+Fho2fHTew7kyEBqIf8kaRsSXpuFGEqFGKxSIO
	 wf9vpwh8caUPMwZGsjhUr6sg5+C1zQ2U8QXMfU21BMJ/aYSvCqPV0twZFNKYkg4nr9uCI
	 nTCosedejvXUyd1CZOYuDFkG2LmKvR8MqhpHp6MTFiOmAao9bPyuwJAU/S4rBwpdYMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827933;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XKJGCob2Sx1bHmQUhi9H2ydug2UNQs6DWXhWxlDOBxE=;
	b=LiDC0Alcr6B7/pSGV8mjICjzcRH8BQrPmgx+shwJXDlgTMqI/tXKpIFQGggpQpPgR08B
	 GMNzCtkeDEVxRsAMnNnO1zUHcEzGm7OYWOdSOnBhRqFymAEUqunmgDBVRw25xmhaXzIpD
	 kBgsY02jCmCSGHAB8R2KuRfGMncsK4oIQQOauEUw73f5mhwgBW1KYfjk75v73Tu/dB64P
	 og+NiQKm6h4P+Fq2XzK43WHYv5ZLjJAmPaYRDVzIpmqDCbMGk61k+frGsbw3jJyCUPV5E
	 +wTeUseAve/CAvhRiIrnAwznVSXi4t2Dywp6O+lpjeParnyaHBmJPlr9EFRLWZVnnuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXeMR4RL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB06606A339
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 14:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXeMR4RL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3A211F00936;
	Wed,  9 Dec 2026 14:52:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827933;
	bh=XKJGCob2Sx1bHmQUhi9H2ydug2UNQs6DWXhWxlDOBxE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UXeMR4RLYdnNCCTPWuxgmXcAWBu0ItdPQKuyXy8GZyaWJQtnWG6YM8raPMXaqFcDM
	 m1kOqwdjvbu2KS7UQdw4nVu/WXY9EMpFh6KRovSe3Go4cNfnbTKhI2+qIBe2JM7uG+
	 BXiN4br/xD5YC69Csw7wYD04XGyLc2F7nWXmV8j/qX3K+e/dx2aDTAA7+wfIBq9JL8
	 pxx4w1Ds5Scki93PQX708Yom9KOQbvMUL1vf2hvUOf5XGaXN0C7j2Ssp553SOk3cLW
	 1gswe+eTMCwLGpWUbNiIqjR2qcMFOHsxC75fBZIPThYWJhTr7wZIfBL6mQ3DDmaJPM
	 wIBBXWPfK+eeQ==
From: SJ Park <sj@kernel.org>
To: sashiko-bot@kernel.org
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev
Subject: Re: [PATCH mm-hotfixes-unstable 0/2] mm/damon: fix infinite folio walk loops from PHYS_PFN() info loss
Date: Wed,  9 Dec 2026 06:52:05 -0800
Message-ID: <20261209145207.89127-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-258957@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, 09 Dec 2026 14:45:38 +0000 sashiko-bot@kernel.org wrote:

> Sashiko has finished reviewing this 2-patch series:
> 
> - Patch 1: no issues found.
> - Patch 2 ("mm/damon/paddr: return pfns covered address from dam..."): 1
>   potential issue (1 Low)
> 
> A detailed review has been sent as a separate reply to patch 2.

It is no issue, no blocker.  Read my reply for details.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261209142639.87202-1-sj@kernel.org
> 


Thanks,
SJ
