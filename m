Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694127;
	b=r23HN7zQPNDzsIX1ca/ZeuZFwUntyCtbCiSacEN7Rb1XBLPay8omrr7g9WLRoweyO6TE
	 NlmdQ6lQZ8TmE6fKZLYWS9w10+1dyE51QE+5tZnRfUSTtG9hAz1MkIbegbZL2df9G/i9r
	 5a4X1E96WlPpHAMkZtchCzzND2WkPipa5LDxE5J3IDy/EY0ukkSY6FOuQ38kyOmZHGItD
	 73MSCzwZ9NUqkdeaPCP1LAySxldv/XrHVbslzsBoWlLrTyO3HwAthNcew0JLLlbiUwLGi
	 Jr6ayj6CnF9rkvvNLZw6QAxKXl1zg23na0k+klXGbdPWTT9eTjb1Iri6ihK481cu8Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694127;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fnGM8KsJ6mbpxwOaOArRr0FLPUcB2tzO5girsSgmXds=;
	b=dIHaf7jv9+Qc/VcCaM2w9D/971ygnXeplEIzkdyxWA7G9SSIjXvAy06ymAfwxA39KUHn
	 i2CJW+ZjP7/zgOfo5qIJDAtGucDCEuOMVnLd030cUyFb3pHqy4ey7AFCl76V+4zzJVKLF
	 ud3ezIyqWjlpIRmoXjJxu57e1Jms4UNwMnYfzFW0dCHeqDPvNEsgDv2Z/3qAYMz2NDDln
	 u7Npo8ttpShmx3ZOaBHr03GC+QTG9CM8AzkNs/ilCC8970p3ScbR+cWcrZl4W20M/drgz
	 ECWJi6tDUXUtQqgDz3la04vMIZImcCnjxDCtUMgOGKKJH822G0co5FesjVdRWEC3ocA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KNUMqr/8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB7DF606A31D
	for <damon@lists.linux.dev>; Tue,  8 Dec 2026 01:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNUMqr/8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CF941F0092B;
	Tue,  8 Dec 2026 01:42:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694126;
	bh=fnGM8KsJ6mbpxwOaOArRr0FLPUcB2tzO5girsSgmXds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KNUMqr/8zMU1qDy+6X7qtj19fdtu1d/VGxBh004mDRiS06yV2mPMtxGz+QF2ZNWBl
	 ftf0QrXcKxfEOzMSC+PmPf9TmzmvdSs3RgTQV7PSK+TxQ0CP6MHTDrFJ4iVtoCznKT
	 QFfzRSHgtnUZL77iA1HyUm9rbRZj/YBBcpJBZdNbhJlk0oYcpd2O8DOzBZ8omZ7Tyy
	 2NmjCK7DRwswhJS1NpgHNzjqc+HgAp2e83nm8T5lft+Q38AuQxhYD0zOqmbwFjBkbm
	 wRVYWYuxfAqIdQ6wiKmozDOcvEOoWTr6H9s++vnlc0sp4jOl7PepshMt1sm4/MzTAd
	 46s4+Bw1lJxeQ==
From: SJ Park <sj@kernel.org>
To: sashiko-bot@kernel.org
Cc: SJ Park <sj@kernel.org>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	"Ravi Jonnalagadda" <ravis.opensrc@gmail.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [RFC PATCH mm-new v2 1/2] mm/damon/core: use pfns covered physical addresses for eligible_mem_bp
Date: Mon,  7 Dec 2026 17:41:47 -0800
Message-ID: <20261208014149.94211-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-254517@kernel.org>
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

On Mon, 07 Dec 2026 16:50:56 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/damon: commit message misnames
>   DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP
> --
> 
> commit 45340bbd7001d5e0eb11da5242161ae5fa7fb988
> Author: SJ Park <sj@kernel.org>
> 
> mm/damon/core: use pfns covered physical addresses for eligible_mem_bp
> 
> This commit caps the physical addresses converted in
> damos_calc_eligible_bytes() to the maximum range representable by an
> unsigned long PFN, avoiding an infinite loop when phys_addr_t is wider
> than unsigned long.
> 
> > For DAMOS_ELIGIBLE_MEM_BP DAMOS quota goal type,
> > damos_calc_eligible_bytes() walks folios of each region.
> 
> [Severity: Low]
> Should this be DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP instead of
> DAMOS_ELIGIBLE_MEM_BP?  The enum value in include/linux/damon.h is
> DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP.

Good catch, I will fix in the next spin.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261207153830.92070-1-sj@kernel.org?part=1
> 
> 


Thanks,
SJ
