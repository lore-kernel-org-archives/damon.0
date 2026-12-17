Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517916;
	b=m0qVCoRjxi5ZVjkn1lhqyeuSxx//saYDdSlvLQz8E3cyQZbfTWuNv2rbMhnTLjiMhWm/
	 IAAS0eNt+mV8JpjyyS684ikyX4OiYZaTCLCCJpQBiW6m4GqkSxAb2F/viZyEk/rXc7I/p
	 eYBzHzdIWxFbKtdD96H/tzP/udppIl8HyddUBELkciqISZOoU7mdchwvCwGzSxA0RgQzN
	 SoQ0ECjHm2GVgP518S0gHY6Rz5UW87wdLmcOGIQl8vkkYXBthkH48f+gIgAQ+gIz5OD1N
	 UJCeZvtEpTzW/pC/bq47tRLj2WxNtmBwUQSfuYP/i3Z6Xcd90i7rKcD3piOU3xGKZ8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517916;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5ucTUSX36YA3UCYdCyK4BYyOz0ApeawqxNIHcPI4rfo=;
	b=BwCwB1hr+SR+DFsDddavZW9aDqtLknmfeg59EycIE2m4i9Ysqh47kMJWqEmFW4e2aaEf
	 25JoxgwcJ5fi/TdQGzosdCv/mGIEqj2+UU2+voPFeQXw7eIqO5utZ+WoqBjPubJoHHGTR
	 3Xn/VgJlcf6PtbTLHfnTU6IYYTC6goYPWfWlL5TaR4jyWwxwCZ/kDFMgcrDs9k9Ea8nuG
	 tfW6ilWLknuup6lC6wz3qpMQgpHe5Wdl++TrnF2apegUSscBgrnESJTxXOJnsr02mkDxj
	 doN2ApS3UcTjgFrauaTU4sYlk1RsWKsr98pOKJ616xIpKYC6ADj32iQmXh4elPd+S5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DozufJu9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C64606A31D;
	Thu, 17 Dec 2026 14:31:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DozufJu9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB45A1F01564;
	Thu, 17 Dec 2026 14:31:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517916;
	bh=5ucTUSX36YA3UCYdCyK4BYyOz0ApeawqxNIHcPI4rfo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DozufJu9y1p9KYLn/X8aFaQdO/MyE/AwpUNpNQ+F8BRUSgf65wi34nilWhgFqJbkA
	 1vXOk8R0xjOmWD8zVzygxfGAhcMd8h9JOaygtVacRGa/VRezw9EKRVUc995Mwio2uJ
	 0wco59uaxXO763HeHQJniBlOBBgzafAKhBhblA/GknyNXJD856ULyaYxU916MsKhJx
	 A45LN1SGw/Ra0nenZe01HLyJgSTihn+ceFlw1X4s8Jsnq/5B62Pg2/lcASB70Axbhp
	 gr9gKjpk9Mf1Linr2Ntc+terIipPHhoH4EDv+U9dAwDAoTIm58rN3/EysRxJqDIyUb
	 itn/gZKiha8VA==
From: SJ Park <sj@kernel.org>
To: cecwxf@gmail.com
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v2] selftests/damon/damos_quota_goal: warn about untested scores
Date: Thu, 17 Dec 2026 06:31:48 -0800
Message-ID: <20261217143149.165686-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CALp19vf6zng32xdyXhDMGQWjuUd=KSNQ1bWXOyYHBX_xZTciHg@mail.gmail.com>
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

On Wed, 16 Dec 2026 21:51:04 -0800 cecwxf@gmail.com wrote:

> From: saiph.wang <cecwxf@gmail.com>
> 
> If access_memory exits early, the test prints results only for the
> scores it checked.  Warn about the remaining scores so that incomplete
> coverage is visible without treating it as a quota goal failure.

Looks good to me.

> 
> Signed-off-by: saiph.wang <cecwxf@gmail.com>

Reviewed-by: SJ Park <sj@kernel.org>

I will add this patch to damon.git for-next tree [1] after 7.5-rc1 release.  I
might make a few minor commit messges if it looks needed.  So, no action from
your side is needed for now.

[1] https://origin.kernel.org/doc/html/next/mm/damon/maintainer-profile.html#key-cycle-dates

[...]
> diff --git a/tools/testing/selftests/damon/damos_quota_goal.py
> b/tools/testing/selftests/damon/damos_quota_goal.py

The above two lines should be on a same line.  Seems you or your mailing tool
has wrapped it?  It caused 'git am' failure.  Please keep the line as-is from
the next time.


Thanks,
SJ

[...]
