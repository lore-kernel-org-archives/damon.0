Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988398;
	b=zPPv+xKKLh91GLfo4B3+KSA60m7SW17edHLuMEmn9cNkBCvicgIZNzyNq7Lbm3pjcRwa
	 mxIlp1hAmhZjcj0+NOFG1toeTqUJb5LwpXbZuwMI3IEdM0FcuWgmG+8HSbuWvR/UEsTb3
	 r5kmYGP/4hfQG0ttnmFbicd9ujyMdyzF9hgqcVGRWsiWPJFAA7J7ds2Qx+ntQ2pTi6GWb
	 RTIleNgFMJcCovIwN/7euAysVQikCPtR35xchFTEufewK6OpvKicaq+kQnMSzMGo/hkC3
	 sPVR9tSfQsFbxLtyN7hOPFQ1qyilzFFPTXsaawBGo02gPB/lcALJMu7DYntVL6wbi2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988398;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fm/4dDkCutokZWz0KoYJCo5+GXsxiKSuckT7g2rau4c=;
	b=S2dA2EOaFxvsmoRCaKl0YowukyVUYVy1JvAfrKk7s7yaW2iuE3PhMqm2MzX2A2si0MiO
	 Ecgfwl2XkS+dZMk3tQ0pQFlMd4Q+kdmiIica/BeDlbS/miGpx6T4YyOTbFho6mHNj+hgY
	 70e5tvVQLvMT/V4hu2Aa57j5MiXReM6ZRSCY3zTqT5APh3ksYqBslxJjmZ+VpVxPXVhpX
	 tsvEKPo0w7TH5Tlsk6c4LgtIamg38oUvr9W37wJCWqHqMYFMGpk2G1kcr4yXu5YOnkh7H
	 TAf+6WK0cCkmzTSxkc9TY/0yAw0bx0TWMievUpDo34VrSkzP7RPoj+V/beaImByo2KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2KjIjPU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98707606A31A;
	Wed, 23 Dec 2026 01:13:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2KjIjPU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE54F1F000D9;
	Wed, 23 Dec 2026 01:13:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988398;
	bh=fm/4dDkCutokZWz0KoYJCo5+GXsxiKSuckT7g2rau4c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j2KjIjPUXdM88+BN8qI/bC4nsE6pEwtZhiLvUEjm6qiuHU5k5tYmo45GavYcOk3X3
	 FjXevWol5KlUxp75Mjj6FfhDggyxjcLqFIYVvn2nOjlTZw9s9fPqJbOT1VhnxZwUnM
	 mfarRU5l0d8oEe0D1/+iLcGqnYCQ5Vd22dAnFHQ/G1sWyhzP86QPr5Ej00C3tsXgdA
	 Iyj5P5KblzJJW2GXtv1RE6Ugb7kb1OHwY8zmBfp52Ezg6vcUaz+oNYKov9edrE8Tb8
	 6BuMCvoEKE85w07zo0TyH91e+diw2WhoW2wNeVo3i/2MP994aaCY3e5CVlRJiuNpa4
	 gcBtth3t9goBQ==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	dave@stgolabs.net,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	gourry@gourry.net,
	rientjes@google.com,
	weixugc@google.com,
	corbet@lwn.net,
	bijan311@gmail.com,
	ajayjoshi@micron.com,
	honggyu.kim@sk.com,
	yunjeong.mun@sk.com,
	akinobu.mita@gmail.com,
	lianux.mm@gmail.com,
	kunwu.chan@gmail.com,
	jic23@kernel.org
Subject: Re: [RFC PATCH v6 0/9] mm/damon: PMU-agnostic hardware-sampled producer
Date: Tue, 22 Dec 2026 17:13:10 -0800
Message-ID: <20261223011310.24457-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223004702.99759-1-ravis.opensrc@gmail.com>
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

On Tue, 22 Dec 2026 16:47:02 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

[...]
> Thanks, SJ. I'll keep the interface provisional and follow
> up once milestone 2 gives us a clearer basis for review.
> I'll drop the companion links from the next cover.

Thank you for accepting my humble suggestions and being patient.  Hopefully we
will make it on the planned timeline, owing to your patience and contributions!


Thanks,
SJ

[...]
