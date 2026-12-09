Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827369;
	b=EU/t01eS7xuRD2tLuSeFM/1q8Vad2DDMO3P9LN1MaW8dwwuL7EGfo1Q1cQ114z9LwfDT
	 Prm8lU6lW6NaBZOQO3GNTaMiOd9r+iFOhm9pOTIqp7+lGvmPy0U6+EGwbAniSlEKFlYaS
	 qVrEFRzjzo3JvIB31Xjppr7DGQEuckNzflSQacZDDlB6Ng4pfTHYIvry1LyC4nIyq13oy
	 h1n/bYgpIoQszptlz3LP+/cQVD22QCRUEKQK3eljItmp7ZN4GmW8AcYjPO1qejKKVnWpF
	 t9FtmVuCX8kpj0OW2BdtzObfzwEyceHEPR2R0T2QwVfGo7IBxTr08OyWDT0TRv+u1cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827369;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=En7t/oKkwryrL1MtRqSR5CYmggPnHKbW29wuIYEux1M=;
	b=xgmw7suBxKLJKfEkrTDF+ACXdUyAKBV8gdKX7E2UDnU8XIglh11zy6roa6fFHQ1lOVts
	 GARcCPIK0BAUtyi6R+2zomBBLcTuXpViyRRzrPA8h5SiYwRi9FaecbZejOyw6n3H1vnlk
	 9r58IqJKdohvf9XhaJnlX0KgyuJ4JjySehTlW0HoLr3JruTBQeclUn3hm6xa8BypewOXn
	 BWwAC4aj1hZ33nnq7F7jYED8vBeHog03tUsYd913Sq4608AT/pirwbmY97R3bouhkvtnh
	 amuBMxMrYSg1ahtiAwgKajzJrtHboU0P8JhNQ5KugYitQpu+Y6HYk7EAxfmriI3Leqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZVwOWXq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D604C606A31D
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 14:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZVwOWXq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C5A21F0092B;
	Wed,  9 Dec 2026 14:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827369;
	bh=En7t/oKkwryrL1MtRqSR5CYmggPnHKbW29wuIYEux1M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hZVwOWXq93T0zn8AaVvrSjK0zpv/TXNLutMWq5aTo/HV35TGZ9yS6pt/FC8+O5Maq
	 2/Jg1bV1iCGN0n5UFBUYLLgUr7DXSe3buzk0RtMzt6T816dLr3Acn+uuXEuQ7HPxp8
	 5Og8+SMFyYOU8ts2IDXwHNtFMPGNxNUfDtkXZ4NsyQ0odlrKStNfyN9tBwJw/HR7Ux
	 tm/oXAHIvh7HQ1S/c8tgobHJJo0OnoQNXw7J4tlumrtseI21bxGGTMG6HZUuN9EptL
	 dyAEAV+daSe8c/JLDJ+2l3Plo03ibGLoJok8Xfjyqb1wAyXJFNlisvnhsFoaH6myvU
	 +SGVLMDIHfuSQ==
From: SJ Park <sj@kernel.org>
To: sashiko-bot@kernel.org
Cc: SJ Park <sj@kernel.org>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH mm-hotfixes-unstable 2/2] mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()
Date: Wed,  9 Dec 2026 06:42:35 -0800
Message-ID: <20261209144237.87863-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-258947@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, 09 Dec 2026 14:40:23 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/damon: Cc: stable # 7.4.x tag omits affected 6.18.x through
>   7.3.x trees
> --
> 
> commit 26b67469af11897a28702fe3171898c339b4eb01
> Author: SJ Park <sj@kernel.org>
> 
> > mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()
> >
> > DAMOS action handling functions for the physical address space, such as
> > damon_pa_pageout(), walks folios of the given region.  The walk start
> > and end addresses are calculated entirely in the phys_addr_t.  To
> > retrieve the folio in the loop, it converts the current walking address
> > to pfn.  To advance to the next folio, the pfn is again converted to the
> > physical address.
> >
> > In some systems, phys_addr_t and pfn may have different types.  For
> > example, in 32bit systems having Physical Address Extension, phys_addr_t
> > is 64 bits while pfns use 32bits (unsigned long).  In such systems,
> > converting a high physical address to pfn may lose some information. The
> > physical address that is converted back from the information-loss pfn
> > could be lower than the original address.
> >
> > As a result, the walk loop can continue infinitely.  The user impact is
> > bad.  From the user's perspective, DAMON stops doing the expected work.
> > The kdamond fully consumes the assigned CPU.  The kdamond does not
> > respond to any user request.  Users cannot stop the infinite loop, until
> > the system is rebooted.  The issue is not likely to happen on real
> > usages. The real users would not set such extremely high address
> > regions, and test their setup before deploying to the production.
> >
> > Fix the issue by setting an upper limit of the physical addresses.  The
> > limit is set to the highest address that pfn-based conversion can be
> > done without the information loss.
> >
> > Closes: https://sashiko.dev/#/bug/linux-05c97aa2-c84c-453e-936d-ddab87da4f5b
> > Fixes: ac733f921d4f ("mm/damon/paddr: respect folio end for DAMOS_STAT")
> > Fixes: 1613ac9edf38 ("mm/damon/paddr: respect folio end for DAMOS actions except STAT")
> > Cc: <stable@vger.kernel.org> # 7.4.x
> > Signed-off-by: SJ Park <sj@kernel.org>
> 
> [Severity: Low]
> Should the stable tag specify # 6.18.x instead of # 7.4.x?
> 
> The cited fixes ac733f921d4f ("mm/damon/paddr: respect folio end for
> DAMOS_STAT") and 1613ac9edf38 ("mm/damon/paddr: respect folio end for DAMOS
> actions except STAT") are tagged for stable backporting to 6.14.x and
> 6.15.x.
> 
> damon_pa_phys_addr() and 64-bit phys_addr_t walks entered v6.18 in commit
> d8096848e73e ("mm/damon/paddr: support addr_unit for access monitoring").
> Tagging # 7.4.x restricts automatic backports to 7.4.x and later, leaving
> 6.18.x through 7.3.x stable trees exposed to the kdamond infinite loop.

That's what stable kernel maintainers will anyway check again.  So, no blocker.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261209142639.87202-1-sj@kernel.org?part=2
> 


Thanks,
SJ
