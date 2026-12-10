Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873050;
	b=zQaRSPGgDX2LDPTcGF6qeP3F/Bjtp0jY1WkfaNsOYSl3/qJKDantXp5HNZDJCZ+NKMi1
	 S8URkUfzlCJywCw+uIj+eqj0bx2TP9vlefdv10vJof98vM+E23xmHgu+uzEtk2OCEpwPf
	 paeezQ13vkUymwOqXFEEW49Hi3KEvX7VSdkbiNVZ2dm8k1Ixs3vuxxuzOIT+rze04RQus
	 5muXjWQN41GIPt2U4NFXdnCCLxQwXerdf1TwzksoT1mw/5TWQmVpjgEtFckYrRm0Y5Gq1
	 xRpxxb5Yah0Jba1Mn6LLCqqtWNZ3ih/T508o5SeVwU+hDwtzXr85wIQ6yrSf1sTTEEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873050;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DvQpU+mZQjED/bqnW1PivH4Qg6YCKRNPWROBy2UecXw=;
	b=BGzm5TnILMwNT44gbo3Fe8zvnP53SWRWI3uiD+YecUcMC1CtKHyW7edRanSRL2vJV6GL
	 gP4H2WFFgGfjkuoqCOX2N8UyCMTc3X4zi6I37PNwjDvQ36qRiLObEeHo9KFMUX68mpc62
	 QxEq0RDOzWVXMpUu2MepJnwdepgD1cQOPgibD/nQjMA1IAwZ5xhz98OCnktBo9z7eA1gQ
	 WZA/WMAJy7dEXTop/mXkVMYbiVGUCcXzvTjlhasw1B+l5xG6o6A5is+vpsANbGXchWYnc
	 M2vxX5AzlwAoFgrDYC/3/fb4JPdTsDXLwd4QFcwpCKNcDM+h4bhL0Ben376JvNGJodw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C/u9L/yu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D8F1606A31A
	for <damon@lists.linux.dev>; Thu, 10 Dec 2026 03:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C/u9L/yu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB05A1F0092B;
	Thu, 10 Dec 2026 03:24:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873050;
	bh=DvQpU+mZQjED/bqnW1PivH4Qg6YCKRNPWROBy2UecXw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C/u9L/yu6G1znTAeknsx7RofUi4sz9mTWdez1XhDJC60vMKBl/nm+Sht1CkV8rsvL
	 583/XapuaGM7EQnSLtNLODcv0uaotl7120DYNs65+FGwY8unM/k8dmW7jGiGkP7kyo
	 gSxQaTm+Re0YUawp0hKnhQPcyhGc+6LYJhxCXNAKd7bMe7WhsOJyjIqbnhjzGzLoti
	 ihjFG/nJqbk8uy9B/VAJQQf0wzhwGwvBQYt80ne8693fP8ddzmKq6HEsO52vKbN8PY
	 IBhq+af64ZOl2sW/3DevpMBiRZbKwc191ES6zIYScxSb93G0SrLsqmBpAWU9gN8171
	 7XKi79OjUt50Q==
From: SJ Park <sj@kernel.org>
To: liujinlong176@163.com
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong@kylinos.cn>
Subject: Re: [PATCH v2 0/2] damon/core: fix 32-bit overflow in monitoring calculations
Date: Wed,  9 Dec 2026 19:24:02 -0800
Message-ID: <20261210032402.96586-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210024934.1501204-1-liujinlong176@163.com>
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

Hello liujinlong,

On Thu, 10 Dec 2026 10:49:32 +0800 liujinlong176@163.com wrote:

> From: liujinlong <liujinlong@kylinos.cn>
> 
> Several monitoring calculations in mm/damon/core.c multiply values
> in unsigned long, which is 32 bits on 32-bit architectures.  The
> products overflow under normal operating conditions with default
> parameters, producing incorrect results for region age tracking,
> interval auto-tuning, and region merge weighted averages.
> 
> Patch 1 fixes damon_age_for_new_attrs() and damon_get_intervals_score().
> Patch 2 fixes damon_merge_two_regions().
> 
> These are independent fixes but address the same class of 32-bit
> overflow.  The fixes follow the same div64_u64 pattern used in earlier
> DAMON 32-bit overflow fixes.
> 
> Changes in v2:
> - Use div_u64 and mul_u64_u64_div_u64 in damon_get_intervals_score()
>   instead of raw division and mult_frac to avoid 32-bit linking errors.
> - Add missing Fixes tag for the age calculation in patch 2.

Unless there is another reason, give time for others to review and comment
(say, one day) before sending a new version.

I will review this tomorrow.


Thanks,
SJ

[...]
