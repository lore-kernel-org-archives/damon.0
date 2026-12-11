Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005168;
	b=Qj01nLhKahMEyS+rIEb7+UV808fn3AIApgVhpdwcQKCQq3IO9DLBOQs2dzvJw3fXdw3+
	 mrEFaoiQqgZMR2CmAq52SENLCi19g0EUaXur4wbWCfR1fx7voDSUJ+UUa1vkyAxFDATwe
	 NToPn3zrhI742VTqgvRziK+DFJ7yMQBPpu/XoVIPIC5okb8YMeivB7pAS9LcQ60iNhJxk
	 nNT/LjpmaRzy3Nivg9B1EIvQM1tXwzLItWIEogVed7MdFyF+VV468BT6kC067Cu32Yrap
	 dvDEWmIyT/iju+r2LmdS98JysZca+hg8ezyNm21VxE0EwRO2/JhagursflVzrXHZ8xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005168;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5PZC/EHOpcZgDPAQIXM0MkNzOrv/lhtqTkkyAoD+ab0=;
	b=WKFxo+dfwnMUqvM3QTR53ISka9D9QtMKnWqqJTeSwJX4kRXJ4Pfpr2dVafgcVOlSFNj4
	 x40gad1+1kxfzAF8rJvCOPu/AWNu747oAHk4cD82aYmEjwwTVTohe1smTatuxC2DWq5SA
	 Og82N39yPydpJ4SvbKAkkj5YMK6G9wqoAuGrknmC2p0OKpw11ENXSLJwZnM5REWvJqSCk
	 oul6A6UYSuLvEcM9aNOja7VjYjUr0LXnmeKutkresOzPRUD4qfOaPfIDsWmYJlpIyZdpA
	 2fDFQqxOAY3PGswG9dWit6ftc1oGFM5ml83TjYGZox8zM35ENbQc/EzxXZS+SViy5Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nUFxG0bz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B348606A33E
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 16:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nUFxG0bz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12DBB1F01562;
	Fri, 11 Dec 2026 16:06:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797005168;
	bh=5PZC/EHOpcZgDPAQIXM0MkNzOrv/lhtqTkkyAoD+ab0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nUFxG0bzZs6BML48oXFSmMfWdpMB+mS6LLTfHY8L3DDCZJCvArNYvLDpVt7paGHTd
	 7+XMLdvlsYRlpzP5v4GoFXImRZ+F2PpuLQAUNBuByLLCyAqBAlJN/aWgalcGVY4+/p
	 YtA9odbc5Wor52FsGMRRsw49IzfwaLMzbbRL+FaWe0wyc3ITTdQZ1VP3e8WpqpVYMM
	 rWZr2QLSJTLKKSgNH+lOqZdFX2hLk+QhM1dz/tVNHwrb57T63xA6C2rSI3dWYPohOn
	 O0bm0dgoRjzaGM9qE24MLpBZ/X84sTimVEEJMEWEFDLOkGqewORle2RAorgcJ+xbSK
	 KAYPzYtVDFQDg==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	Aveline Noir <jm5905938@gmail.com>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH] mm/damon/core: fix pid reference leak in damon_set_target_pid()
Date: Fri, 11 Dec 2026 08:06:01 -0800
Message-ID: <20261211160601.95257-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <e5ce8f2e-f484-4f2d-8801-cba2238c88aa@kylinos.cn>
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

On Fri, 11 Dec 2026 21:14:16 +0800 Enze Li <lienze@kylinos.cn> wrote:

> Hi SJ, Aveline,
> 
> Sorry about the late reply, and thank you the review.
> 
> On Sun, Dec 6 2026 at 10:38:45 AM -0800, SJ Park wrote:
> > Hello Enze,
> > 
> > On Sun,  6 Dec 2026 14:19:15 +0800 Enze Li <lienze@kylinos.cn> wrote:
> > 
> [...]
> > 
> > In my humble opinion, however, asking kernel-space callers to use some
> > functions with a caution is fine.  I don't feel like the rule is somewhat
> > really difficult for callers.  I'm rather concerned if having a guard for
> > unexisting issue makes me confused.  If the rule is unclear, we could improve
> > the documentations.
> > 
> > So unless I'm missing something, I'd like to keep the code as-is and improve
> > documentations if needed.
> > 
> 
> Agreed.  The callers can follow the rule without a guard in the code,
> and documenting it is a better way.  I'll send a v2 that only adds the
> kernel-doc for damon_set_target_pid() shortly.

Sounds good, looking forward.


Thanks,
SJ

[...]
