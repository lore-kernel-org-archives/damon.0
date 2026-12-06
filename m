Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582334;
	b=OBCfJgicmlZ7PAwhQ1f46FeVt05S+WopGfUNh93bu+C6zGPeee+RwryskR4lJWYZjzf+
	 iJxjrVR0nL00TQuSbKHwTHBei9HrI4j/pAUUb5A/tk0X77eH/lmYIpIb1c1Elw0ZezHjF
	 517rm7kX/jPL9gvJOtNAto9M1QPHGIA5RloL+aITUpdH6FE3HT37jPjMC7Jl1yooW6A6a
	 9IHVaCwJqd4/T+gySH4IgFedLX7XSnr2WeLRexvXrLvChaFMKLteFq4ECs/9oOZQph78G
	 RAp1YFJq49CjM5YnUjaS4d+siAz6I5GFq0gqFx4Gvo6v7+OwZCn5IS8OZrNEKj4B9xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582334;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8hbzG3p8nCjb1KmoR5NOBROPBHqZ+wcm9l+DPy/EBew=;
	b=XJn7edzWjkcJWKt/gaoOAkw8m5QDoFS6LS6jF2QJleoogiWrwoBn/gj8lbPdONlZQu3y
	 DZReoxQ7ZmJkIs9LD3frGvA+sZw9xXzSNVyPmd7HaODaxHNunIniUPMMnJGVtT4/BYqDr
	 Iz3IA2fXYi5daqKnmUWca4MuKvyTG9HHY1+ebWh2GmZUH5W/JlNes+PLCzS7Ya+kuhSam
	 U/G/fnt/vu88TttEdRk+er3c+wuqLMt38YQ82wT/llj6Z9g6RorlGT7i8q+5kXAPkviWM
	 yP2oE/5J9i5s9p8t5fR0G2e+1S5QvlEpiYEBetESjVG6w8KRBNc2eK6lzXv2k/C9h7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdyhpEfX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 043F6606A322
	for <damon@lists.linux.dev>; Sun,  6 Dec 2026 18:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdyhpEfX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ACB01F0093B;
	Sun,  6 Dec 2026 18:38:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796582333;
	bh=8hbzG3p8nCjb1KmoR5NOBROPBHqZ+wcm9l+DPy/EBew=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZdyhpEfXNEiEUvXvjB9YUCS0CXa0DEqZY91Jjrk2ke1e8XCT8XtBmjMjSyK1GHCpg
	 WbKCd1lzSRWDYVLZimt10jkHh7JjF2NIxCbCPVcDGsFablEYLZ9GjdqwD+OVrCeMJw
	 TCFxSI8a/kDkyT03qy5ZaA0B2vB+QcKeZVYQq3PSW7X4DLsLz1ylNOK44mNko1Ueij
	 6n9luAerANUCq33vX1tisLB56164FkZIskLbWm0rwCJ4srzpirvqVPM8Y/3WBWZLtl
	 vWIM28g6bBPDynPZ2LqiVXalyUKszVbV7nK2Ua+SrAp0SSB6UjQdzq5iCeXusPDBEX
	 eBobaryroC7yA==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH] mm/damon/core: fix pid reference leak in damon_set_target_pid()
Date: Sun,  6 Dec 2026 10:38:45 -0800
Message-ID: <20261206183846.86531-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206061915.294783-1-lienze@kylinos.cn>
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

Hello Enze,

On Sun,  6 Dec 2026 14:19:15 +0800 Enze Li <lienze@kylinos.cn> wrote:

> damon_set_target_pid() overwrites t->pid with a fresh find_get_pid()
> reference without putting the old one, so calling it twice on the
> same target leaks a struct pid.  On failure it also clears t->pid
> while the old reference leaks.
> 
> No in-tree caller hits this today, since everyone calls it once on a
> freshly created target.  But as a general API it shouldn't rely on
> that.  Fix it by putting the old pid back before installing the new
> one, and leaving t->pid untouched when find_get_pid() fails.

Thank you for this patch.

In my humble opinion, however, asking kernel-space callers to use some
functions with a caution is fine.  I don't feel like the rule is somewhat
really difficult for callers.  I'm rather concerned if having a guard for
unexisting issue makes me confused.  If the rule is unclear, we could improve
the documentations.

So unless I'm missing something, I'd like to keep the code as-is and improve
documentations if needed.


Thanks,
SJ

[...]
