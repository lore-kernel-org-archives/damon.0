Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485257;
	b=JVC+khZiUdwW53J4x4xPj01/g+A5iqXCxcvKS4RhNPxb5pPzcVudZTSzxtCihzfDfVWF
	 HIGp7Lvo0z0xPaBXqedqWvxiY3QvV+13+uXgZ5nA74eXrrB0pLjo0EgdnNbULsXnKtfgR
	 8tMkEvqB/IjgSwDML0AF2rKu8FKRk6GvBfvFZO3qiTCsZzBkQW0ucl/l7raqDzxDpNtP/
	 mj5tAKXBWq3gI9K7+/vYh18Jc9vVJVIVxfld3LmpBmLmAAa/bCWZEYE13M95PEdlFy8Bt
	 q+al2O5CVZTdjmtkmhUsxr2G+9a2zIv9t306cFn7LYnL7DP959rSAsZnai2x9WOG5Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485257;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mr0N9cywPMEVGZKQY2vwOCOASXXJfP4xSVX3vJ6cgnA=;
	b=BsfGr4Oh27v4nKjdTdopHpH9drf3RD3JJ3XKhbN3AJJOTKRtcP3CphK1Bvh0jarM4H2g
	 7/+LG0Jq0XMKsi9j08YMZC2QCehltlXlHBeOIRDmlDE0WvsVIfhBP56Mea/p/ZNAfNYW1
	 55lb/L/xmGKWPwafplQq5EC7782P051yk+viRVgY6YkrFVwPrHKJ2asgYf8SOqUM4EVNS
	 cBwJnpBUbyReiMjGMktQ+GwahJH8OrIYv72Cab36xlYaKwNRunaPTAFdP7eoZjjkmxdlD
	 82QW887YBfYk2PXu/av8kV4NnKRDp1+xnZe5stFtvIs+jTiAr2Aswuz5gF3pgg4iotA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUjiRRyE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D64C7606A31D;
	Thu, 17 Dec 2026 05:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUjiRRyE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 319231F01566;
	Thu, 17 Dec 2026 05:27:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797485257;
	bh=mr0N9cywPMEVGZKQY2vwOCOASXXJfP4xSVX3vJ6cgnA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QUjiRRyE3fMKMtXBMgpohKSYyk+Fw/dW6AykRJbTY9w8OHi/8LDR6ISLdXp2Ev9y7
	 pbASbcUln7Ma4GRfe/jB0iAZuUNfBA//9cvCVppRzYgPAQLrIsIy5ukr/7sbs1VDWO
	 id0Zms6R+xeGPkCPM9fZ7qDyC5d5pcpkPqVe2M1nhfFXKCq1i27Gck2fah9R4rHaeo
	 J/niScpzTewP133JF8nHjB99aLqNc1AHGV16dM8hevrWAH1RdGocXQozRJvncKHQmA
	 ECfES6oN9Tgc23OMBKX6AmdmUhWvFC1XLZH/eu4zAVp/O3qihzII43pMr5vLulcWUW
	 ZSXPVwaeIkqaw==
From: SJ Park <sj@kernel.org>
To: cecwxf@gmail.com
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] selftests/damon/damos_quota_goal: fix false passes
Date: Wed, 16 Dec 2026 21:27:29 -0800
Message-ID: <20261217052730.161009-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CALp19vetRnyis9hqRE-Mw0FXjYPn-0zDZXoc0xiuJ6z-V0uUXA@mail.gmail.com>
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

Hello saiph.wang,


Thank you for this patch.

On Wed, 16 Dec 2026 18:24:21 -0800 cecwxf@gmail.com wrote:

> From: saiph.wang <cecwxf@gmail.com>
> 
> If access_memory exits early, the test can pass without checking
> all quota goal scores.  Fail the test if access_memory exits with
> an error or any scores remain untested.

In my opinion, the purpose of this test is to catching if DAMON quota goal
functionality is broken.  Hence it should fail only if we sure it is broken.
access_memory exiting with error or too early is unfortunate.  But it doesn't
mean DAMON quota goal is broken.  So I think marking the test as failed in the
case makes no sense.

And this test depends on some timing race, and therefore anyway not very
reliable.  It is somewhat inevitable because the feature that we are testing is
not very deterministic.  Focusing on true positive failure is the right
approach in my opinion.

So I don't think this patch is needed as-is.

Some people might argue the meaning of the result for test pass is unclear.
The test prints each score_values_to_test test results to stdout, so there is a
minimum amount of the information, though.  If you think it is insufficient and
this is really problematically confusing, we could consider adding a warning
output when len(score_values_to_test) > 0 after the polling loop.  If that's
the case, please feel free to post v2 for such warning output.


Thanks,
SJ

[...]
