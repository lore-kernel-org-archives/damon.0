Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798073955;
	b=MlTeaTvYx8rxOy05mqi1OgUr6ek688+lxyATN1Pv+Ij6R8Prdk+jrqki2hBg1a3zgEyX
	 53d32n39ul/B/cOI8UybKVkslyXaCv0OgGAULw4sQ8ZTCTjb3DVXDuQt7lMQyD/OiJ4QD
	 qEZQZhp1twOy92LxCtt/nuIWAXDOjvEEVheB6SkihGJWqR5P/pvJ2Gg7UR+kIXJPtwhGZ
	 sCiP5EjAJU4zcUyDjrWCRpXw5x0Sm3bmlPCs5zETeSnNH9L7Sbih+wdLTKsn0LBmhgSMK
	 VCLQhFGCCjdpl8ml3GtIJYKiv4USgDVCk7iODEqk7sQ6N4yZZkUWkp2Xp319wbGoT8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798073955;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OXETrRKicwE1XQmb0kadC/UpKPzxsAwSxFVbecJIZkE=;
	b=zLFqRAMWjAT+tfVWgaEPEAt2nyGJNN49Ta0gj7XLL/KuOjwM/EuTEzItU4pKEH4iQoFG
	 u+tiy5zln3DIORuqBFupUT64Iuhrxpg0wi0x7sai5Ly9wdkPOFicPH/FJOvdmrHf+L1UA
	 0NlR1Xz4oIWBNfW33k1+0qnNyI4ZMzZP/Ha+kEH6DKUQ1yc1AlNddaaY6qbG8zGEdxhWs
	 4zTrOs3aJCfSKC31P4TtVnP963XR//klVf8xhhP95uBZbKfwtDAHpUUWgwBiAGSQ2uObB
	 76RnOPzcbpC2N83wy3o4de/DwZqAJVfFIseFp+RotYdiv+lnzDsRHqYbTxuo27f99RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3nOZvk0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 236D5606A31A;
	Thu, 24 Dec 2026 00:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3nOZvk0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8DC81F000DA;
	Thu, 24 Dec 2026 00:59:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798073955;
	bh=OXETrRKicwE1XQmb0kadC/UpKPzxsAwSxFVbecJIZkE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y3nOZvk0cYsZHCWfvO25zT67B5HZrkZnzJCcAcDwkZzEN0NYX30bjPC8g7tDJdcwr
	 XRofgGf0Ee8QbgR0XV8bAMeU37gp36HDBw2kPIQVODhhAwJHPYhrYF6J1+y1KW41Tq
	 ODh6h3p2yfLadyyQHgWL0vGeiDTstuXEPS2+/PC2VtPTQpTyby8JH3iXEiJmK0S7Ps
	 FclwrGlHAdWb/+FLemeF07bsW4lX+iP5LwT3Jd2vfqzM8Gv420UzzA7ObFAjo0e/Jc
	 uZVlGBfPlCwmTgGwuyCOQchtQ4ZW7qc+l6AWnw9hL3mTxLZN5NrLie9b59lKWDBPw8
	 D1eOQ06AhPQew==
From: SJ Park <sj@kernel.org>
To: Arijit Desai via B4 Relay <devnull+arijit.desai.crusoe.ai@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Aveline Noir <jm5905938@gmail.com>,
	Kairui Song <kasong@tencent.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Arijit Desai <arijit.desai@crusoe.ai>
Subject: Re: [PATCH] mm/damon/paddr: keep the workingset classification on pageout
Date: Wed, 23 Dec 2026 16:59:07 -0800
Message-ID: <20261224005907.71126-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223-damon-paddr-ws-v1-1-fd46b02824e1@crusoe.ai>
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

Hello Arijit,

On Wed, 23 Dec 2026 19:33:57 +0000 Arijit Desai via B4 Relay <devnull+arijit.desai.crusoe.ai@kernel.org> wrote:

> From: Arijit Desai <arijit.desai@crusoe.ai>
> 
> Under MGLRU, damon_pa_pageout() clears the workingset classification of
> a folio before paging it out, so memory PSI does not count its next
> swap-in.  Keep it, as MADV_PAGEOUT does: clear the young bit, then cap
> the refs at LRU_REFS_WORKINGSET.  The classic LRU is unchanged.
> 
> Tested with a 256 MiB anon slice made workingset, paged out by DAMOS
> paddr, then read back.  Before, no swap-in was counted in PSI.  After,
> every swap-in was counted, as with MADV_PAGEOUT.

Thank you for this patch.  I will review this after the holiday season [1],
since this doesn't look like urgent.  Let me know if this is urgent.

Otherwise, happy holidays.  Looking forward to your continued Linux kernel
contributions in the next year. :)

[1] https://lore.kernel.org/20261223072347.65676-1-sj@kernel.org


Thanks,
SJ

[...]
