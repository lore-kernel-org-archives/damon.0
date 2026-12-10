Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871167;
	b=aQOM39qCxluOZMFQcoJMCf5UV7p9Ma6sQ84i4ODTCGV00H/p9MVUWgtwZzr82qgMjw32
	 dgNdj5pmuXE97iwAONKI7/SQUE/XKqBaqHwOKHEPeMFyHYhu+yzcjPuSYGWXEKQmH5M7z
	 vl63PW7CjBUZebwUAonnAvwQRtJOObWllc1wNmh3f1YQiuzL2vT9HeE5DZ85c4NjuIWTy
	 VyKwJwa95IymOyAjqJygDy9n2VdxXM8gldz8ibrL8W/VCjjCtVSQlPo+KoBQaugo+/gZL
	 RKVI+z+YWvQMw8taUUo6tz3nxqLUxYYqwJ4dHx/UcpcBL7FGNF3d7zse1qWklJntGhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871167;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jaNCMVRgHFo4ok78320M2azuSwHjUJZJEfKB2BY22FU=;
	b=jqu+V4pTp3VYwaZ3s/rXR0Q7fneofq1fsQt6OOMkn0cYoNXvWJ9O4l7uvL1LQhB5Ijl4
	 8ugt7iMSaVYAxPkXsdNwfrLuIRSZIUlYlW+RM52EbtWuEu/Qd4Sa/5q6blr1VfjuUNh3V
	 WycFniJYHP0ljwngoDZYsCf1uWEhr4NdY5g8hFPQFvnl9uagc0j2IcY5szah4mizu2HjH
	 CS3FQcPdRevQetn3GSzhdEHeMQfSPHlcADvxl9MQEB0Sq7rmDm6cdNMqpb6c0hOcXD5zH
	 ruWWjmzEVa1KDMFEsxBr17+DIO+yIU4L9x7DDJdNht6Eth1tU9q2DArfvJK2Y3T6afw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkLUsmAV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE60F606A31A
	for <damon@lists.linux.dev>; Thu, 10 Dec 2026 02:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkLUsmAV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 162EC1F0092B;
	Thu, 10 Dec 2026 02:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796871167;
	bh=jaNCMVRgHFo4ok78320M2azuSwHjUJZJEfKB2BY22FU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KkLUsmAVX9OmlaDFLEAFG7Lmgu+5PVrICg+PSa7xF1dfR3bHOgTHYzZNJax1dItSa
	 q2XFe+KqrvbUmWTWpIU2Y+msjnFme3yiwTcdNPyUmtQGKzlzB2mlAE1n3WGBhD+85P
	 f6X1zNuxe6iFTmdQrpGxEMDSdkikAcfiCz+9PnC2BZ6NwZXT8hKJveeyc21OCxySxy
	 bOJk11rNgQDOf7bL9C/Pz/c05Fb0+6G9fTEV2VwEkcTdZpYUEKMVv8OBrai0RPIBiy
	 z+c4TCnnhtBRJCfWOym0WAnjjSH0p8cfbXox3/wXo8z3abFGSjgSQfzRmA9haJXaur
	 7iTimQZ264vuQ==
From: SJ Park <sj@kernel.org>
To: SJ Park <sj@kernel.org>
Cc: liujinlong176@163.com,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong@kylinos.cn>,
	Andrew Morton <akpm@linux-foundation.org>
Subject: Re: [PATCH] damon: fix typo and whitespace
Date: Wed,  9 Dec 2026 18:52:39 -0800
Message-ID: <20261210025240.94904-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209063647.92528-1-sj@kernel.org>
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

On Tue,  8 Dec 2026 22:36:46 -0800 SJ Park <sj@kernel.org> wrote:
[...]
> I will add this patch to damon.git for-next tree [1] after 7.5-rc1 release.
> So, no action from your side is needed for now.
> 
> [1] https://origin.kernel.org/doc/html/next/mm/damon/maintainer-profile.html#key-cycle-dates

Maybe the subject prefix is better to be more consistent to other commits.
E.g., "mm/damon/{core,stat}:".  I will modify so when I add this to damon.git
for-next.


Thanks,
SJ

[...]
