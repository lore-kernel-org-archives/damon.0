Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827618;
	b=di6qMfK7hQZb29lQHM4qSLA7OSqgg2fIQjXvIPF0EkOx2X1vS2dt7O9oeoyAGx9AmZch
	 qLW8XuZve6vLLg6PopdhtR2LWOPPkXv9Ty5Qimysp3sZ2oGC/LDXQXzrO82bZXcpyYHEg
	 CvJdKaN6cZ26DhblD7twrZ/eIqf/gDzwEdUXHGLe1/0P51qVEsZXnQVShYutlt0bkv1yi
	 E7GuGW4xZZ49Jk+WbG+xWSt2NCgpfgN4c3wX5x+qyA3CjmjpHnDQNWi3smpWYpC1EUVQf
	 I9FFgkKb55mpbdNwsOX+pv0DrS+ARfPdDYVo9n2laQnBx+7Yo4LHxavrr/YXNt311aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827618;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=L8TZny8hO4aZvPavX2myNmuGE75IEH/z8251DBn5EOc=;
	b=WpN1s7Ka9by7rupuTApr5IBOF44sd4wjumPGG07oZsN4QncPVgvCzKxu7aG84GC0HQ14
	 AbVTVQdfQULQZ6KkLO0BWE2WehM7XqrqED6XVAaAdCqpsbiqDSX5nzj3TDmGPaOu33lli
	 WSZIV4vbpYhxj7juqGYf4rkqTtuFvMNGwlXmTOZAr6i1G+XN0rR/3pwcLXUQxasZRPV6l
	 Miwufjc/8bqaRnb/mf7UUAyycdDBYxGyWpZLRO7HgGBPvN9Th1sz0y75h4sEtx7tnUVRY
	 KCvkLadE/17Ry4mDlSjE4c0dFn29xO/N8lJB3qNH2Z7ARM3pLKIauFQ7ns7v0oAjJUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0NFEh0M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B265F606A31D
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 14:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0NFEh0M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D9CF1F00936;
	Wed,  9 Dec 2026 14:46:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827618;
	bh=L8TZny8hO4aZvPavX2myNmuGE75IEH/z8251DBn5EOc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C0NFEh0M8HJdlwWosVUia7uSZjaP3BlgKebpsnhDemdaZQcF3+jeuYpbfZJjgVavs
	 xe+UxoyhidfRevJNowvDFYeul6yCbaxjCzCgjCOwiHCIvAarLW5CPV0tFZD94S1GZ/
	 FBmHqG18zZJJ2CNa8glPSwv9HcGUg4PrBOQ+Mq7Ekk7E2LWwjQYDqMpStOQP56namJ
	 dpfxPFbDM6RjeMouqTV9rtP3l1ZFdLLo6KU0TXMYYB+daxHgkynEEVbWs9pAfhjSHy
	 tdd5j0VVmo2ZUP+1bkkNDW85dFj8lFXJ0Fmsk1pB9LrPRoiwbwDWvK222/DEI647QJ
	 +8A5mq1cFj56Q==
From: SJ Park <sj@kernel.org>
To: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH] mm/damon/core: fix typo and grammar in damos_apply_target() comment
Date: Wed,  9 Dec 2026 06:46:35 -0800
Message-ID: <20261209144636.88096-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209-damon-typos-v1-1-af6579947c78@gmail.com>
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

Hello Guilherme,

On Wed, 09 Dec 2026 14:37:44 +0000 Guilherme Pinto Barros <bxrrosbusiness@gmail.com> wrote:

> The comment in damos_apply_target() that follows the
> damon_do_apply_schemes() call misspells the function name as
> "damon_do_apply_scheems()". Fix the spelling.
> 
> The same comment also reads "and not violating", which does not match
> the preceding "doesn't lose". Reword it to "and doesn't violate".
> 
> No functional change.

Thank you for finding and fixing these.

> 
> Signed-off-by: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>

Reviewed-by: SJ Park <sj@kernel.org>

I will add this patch to damon.git for-next tree [1] after 7.5-rc1 release.
So, no action from your side is needed for now.

[1] https://origin.kernel.org/doc/html/next/mm/damon/maintainer-profile.html#key-cycle-dates


Thanks,
SJ

[...]
