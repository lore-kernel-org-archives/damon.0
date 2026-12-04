Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404423;
	b=Yl+eG7PGehqb0nbAlGgXqI/Lh93zpk1uL46cQGrjyFqGnNESv+h6G/zErsSECRCn/mlL
	 gsuTnqPD6o1QQ42d3glYN6wGtNwRetlAwmnCXE70M/1oALnw5di9VDR1TYLmFzK513h1p
	 7ps5h0CoX2MKD4/joqxGfnX5WjvjzKSPNYZJ8UL5Ir3kmsjATEjk8ADrsmK6QXfQQlIGU
	 yaLj0TEJUcgLoAsvSWGDOmLbi3/PmnKMG+JYHNa4vlEKTyFyxeMLReaKCYtjx/QGLz6Aw
	 rVQ0xlqLo0zBUOh0QxmwSQLcmUl0i/2L4SxOAskJvUunYRwrX8QRc+XPz5cJVAP3cpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404423;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wHFWo+abXpnat5c94rBAwOiIwK2Q64TbfOAODqweJ4w=;
	b=a3hyS4qXYPXElY2JfG35Kh0CekPzNGqztP/hxZSu2aCVXEc9lbKBFYuU1ng6Ny0FchFY
	 q99WVbrqcwFZGjaeeGEI/OZ5BZzneD9QzSg+UvWgS6N+R0ZWpNs1Z2Xb/qWfQFdWQE5BR
	 wA0HubcwB6g6B/T09cpfvdbwMmYdbRhfdag/k5gFTnLp9ErVFRSObGDmf/TddmLgokXYP
	 SFRiv4s5bTtnrZgNAcgXNUpsNt6Mjnx7El3G6FtFt+E6rU7X6DBq06J76+iZNndUyQKhY
	 HMAt+zM5JhJH11MEcPE6L6mcZLcdpLGtOPV2aSi+DMs1SoZTmVXFVlRyTQGfHqm/O2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B6FV/aWY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DDD3606A322;
	Fri,  4 Dec 2026 17:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6FV/aWY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E6F91F00A13;
	Fri,  4 Dec 2026 17:13:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404423;
	bh=wHFWo+abXpnat5c94rBAwOiIwK2Q64TbfOAODqweJ4w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B6FV/aWYi+D9a4Ex8VS+8NOLek0PdWUpzXgvn18UvxoSNXi0y43b/iUYseHQRgfqp
	 fKJWiCwMXeUelfc8ZD3SlUawJsg87g5F45SYouUJFKvHrWPUm+Ih+OK9meggZYFFfa
	 55fwWQ5TVt1AsLxQ3yNaqhVhSfBEG5g54WGUcexJftgyGMVl6G2s3WBFxq1+nA5Hzb
	 UeZ2vq+NC8AozQux4OaRH2iC1x8dhxvLpg96A/bpqi9zqZNeHaY+C4ecpvDl9UeCDV
	 axgbTUU4VLcYotvMoYsLUE8C9IkjyHJrR9eBjsCP4WdQ21PwmU0W9ZGO4NSG80aiWH
	 ABg93GYl6fB1g==
From: SJ Park <sj@kernel.org>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2 0/4] mm/damon/paddr: prevent address wrap in action walks
Date: Fri,  4 Dec 2026 09:13:35 -0800
Message-ID: <20261204171336.237327-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179640027323.1616253.15840107925779563493@skku.edu>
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

On Sat, 05 Dec 2026 01:22:20 +0900 Kyuwon Cho <kyuwon.cho@skku.edu> wrote:

> Hi SJ,
> 
> > Please mention this is not just one more time iteration, but could be
> > indefinite times repeat.
> >
> > I now think the optimization is better to be made together with this
> > series.
> 
> For v3, I plan to:
> 
> - hoist each converted end before its loop in all four patches;
> - saturate both PAGE_SIZE and folio-size advances at that end;
> - restore the impact text, including the indefinite repeat, in the cover
>   letter and each patch;
> - correct each patch's Fixes tag and keep its stable Cc; and
> - fold the endpoint optimization into the fixes.
> 
> I will post v3 after you and the other recipients have had time to
> object to this plan.

Looks good to me.


Thanks,
SJ

[...]
