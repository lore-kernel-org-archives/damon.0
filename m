Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349349;
	b=FslB+SVhQKh/guS3ZaYAs9BZP4qVax2o+zZsK4Xjl7wltEibI7RQd5fhWj3eGzRfIfEe
	 S0+JHaCq5B45LhYTS6fLyeYjjqNPG62Pjikfatt7Tg15nsa6iKwsMXNYhj96vh2LH7CM/
	 aJBNaGOgW7lyK/oLy/sD+IJLyJv/+tn5KL4tfYy/rKxuRv8zISod69CZNAyLncBivDF1V
	 CBQgfcZEWgkm7EeXoFosvTGTqf3S547DGXJrwx3ndhkd99aT8UmE9o6jPwv+qP1JKyIao
	 HtyXu6J2br0omH9W9O/LVzZgcLfXe99cspZF7Ukec7eIB7wLrxwnxTRrnTReO6ip5kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349349;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7NnU8Ub7wedrXBhwRN8FZ45mg6QjYdmxPy9fej2xO0k=;
	b=IhTnSDv2zqbYnI/AIedf0Pqjk6luNy7lTF9e6A26aYoZyXUy39b5z7yniXCjK+we8YCR
	 qodieWcpgHAaxtkW86E1rh1OuYjnARN7QubAAx73SYnZWRc6J4p3bKSn87P2SJSDOqDiU
	 UygzAhpsCqLRfRnF1VweCn3KKj8Hlgc5L7fotwCqOUaiLp9Xv6EJyWfgJaOhVzA2apX2+
	 GV4ALngthRlS+XsIa/TeWmDqpIF6udmrc9NLM945zACAq8Yt4Vo4d5HdPpfWBlInBgnD+
	 9W00r21rokUTxbI7UO3X+UWoWIxoC+Lnv+eY0oeF5ICWPk9HcOWanMWwlSj9EDUYQWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QWbCBD8x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0746606A322;
	Fri,  4 Dec 2026 01:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QWbCBD8x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FA231F000C2;
	Fri,  4 Dec 2026 01:55:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796349349;
	bh=7NnU8Ub7wedrXBhwRN8FZ45mg6QjYdmxPy9fej2xO0k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QWbCBD8xoC/5A4KpBpJhplwWpF3jWgf4f4lSdf58YbrOoukoJG55lCb5Z6rrrByrP
	 uycfxD27PKja548KN/5xJ85xRQIW976iHrVimHa7VxMqdkIpGro3VaSPDg3FHJUJ1J
	 mkRmsQQyzmv+xr7YKsgPIw6bYVVmjHVtc/+SmGck+MPTseR8SMSd7tSiL0gnmUFMvj
	 glmTIt4FiTY+ojytIJPz+XOAvoO68O/gNw1nTWwVSwy/4M/a9BVr9BwZ4rOLSbA2ap
	 BSHVaHXHqgYXuw4qf7/eZv5GXBu8YcwiJp840tUqOhQGS1shgQbHhgQEtOR24c27fQ
	 Ddkrfe1yFS3Xw==
From: SJ Park <sj@kernel.org>
To: Aveline Noir <jm5905938@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Kyuwon Cho <kyuwon.cho@skku.edu>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	Quanmin Yan <yanquanmin1@huawei.com>
Subject: Re: [PATCH] mm/damon/paddr: prevent address wrap in action walks
Date: Thu,  3 Dec 2026 17:55:41 -0800
Message-ID: <20261204015542.739911-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179631950347.120748.13154279814127682244.b4-reply@b4>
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

On Fri, 04 Dec 2026 04:38:23 +1100 Aveline Noir <jm5905938@gmail.com> wrote:

> Hi Kyuwon,
> 
> On Fri, 04 Dec 2026 01:43:55 +0900 Kyuwon Cho wrote:
> 
> > A region whose converted end is near the maximum physical address can
> > make that addition wrap to zero.
> 
> This looks hard to trigger, but the consequences could be pretty serious.
> The code change itself looks good to me, and overall I think this fix is
> worth having. SJ, what do you think?

I agree the problem is better to be fixed, and deserve Cc: stable@.  The patch
may have rooms to improve in my opinion, though.  I added a few comments as a
reply.


Thanks,
SJ

[...]
