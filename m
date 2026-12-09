Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827848;
	b=0vlYELcJLNp5Rrr103QySJLO4oLSe1A6hWpzPUCEBib02icXqO4Ex9ZINbx80WagGyI5
	 X7D71sOj12i4YMr4/JBakP4GHGD+mkmH4u7dftvuzz74fIZNkkSbRTfhttHZfuls+8Bdj
	 aaLfjJpHKjvEzcsW9OBmphkNwW6q0PtWIr55/viIrY72+YXE4FAkU8KuW9RctzXoCfDOm
	 JPFIyVS6uKzU8Xs/nSpICqRWvTRI/IPcFPzoc7QbrU02kflidZ5S8U+XiK+zAJ+axfgXE
	 iIRwR4xp6a6G5mde56Wl7/FrItrd+G2WD6c6OQsWoHQtj2/fJof3e9r7m4BN1zWRBWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827848;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rgn/NrebTemypy9V4xA5Uj+Mi9cfTlAIpEzDv3PVXLI=;
	b=kec4yA5czVToeQgXcvhHhJJJN8ZRHH+8hl58jJ/onTSPFXk02D1gCuFa1W4E+SLWVs8i
	 2Tb1IHuwhXOjwpJFj7xIqGDgTsWFEbCynKZbmgyWz/9iWgRYmNgvFgNJ4MAbNO0zJTgUq
	 d8A1Dy1sukwgXeWlnB11EzuSEuAAs+rjn8VuGXn1CmCctXE59gxinIM+nmkShTZXLsteF
	 vD5EWEcBp5EmGJzemcC2VlPBXkzBWJ/pBOIH6aBF9SogapSw0wF8Y8La9eNNUHGsKyIBd
	 NtkkY+bCgY6XzZNhg+Oauq+tF7LcMTtRm9WkN1eNyiRFdzDag1+4oAAKePJ91RLXwJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajSjZ7gt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE4B606A31D;
	Wed,  9 Dec 2026 14:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajSjZ7gt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57FD71F00936;
	Wed,  9 Dec 2026 14:50:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827847;
	bh=rgn/NrebTemypy9V4xA5Uj+Mi9cfTlAIpEzDv3PVXLI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ajSjZ7gtYo5DaYyA0E+SKVMKrm11CUte88uaCOTeffOLbzq9rxl+MdVa2D+pZ24FS
	 rySU3ytLY3J9VeNjFGoTYrggO6sg3zM1CUqEg3YLXNy/Anj56nro47lpPV8HAIhsPa
	 L4egQXjV6fV0RMH1AgE9q3bpWxuBnZNN40MWlk1lXDXu53VcFSGK8PZwqhroef/IZF
	 3/rpIsNiPy5Iimb3geHtqvFFFvdita5/NKnTHfYgLosylNm5MX1xQGaZRWZlNKpA1Z
	 kAGCBQQX6fS1evEcqN/eNQ3wRZaM7ktTf/66V8N7yD6N1+IC0AYU37AjQChE9nEYBD
	 oPfyPktuC6W2Q==
From: SJ Park <sj@kernel.org>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	stable@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH mm-hotfixes-unstable 0/2] mm/damon: fix infinite folio walk loops from PHYS_PFN() info loss
Date: Wed,  9 Dec 2026 06:50:39 -0800
Message-ID: <20261209145040.88952-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209142639.87202-1-sj@kernel.org>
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

On Wed,  9 Dec 2026 06:26:36 -0800 SJ Park <sj@kernel.org> wrote:

> The DAMON physical address space operation set and the core layer could
> have infinite loops under certain theoretical setups.  It requires the
> system to have different types for physical addresses and pfns.  For
> example, Physical Address Extension enabled 32-bit systems. Users should
> also use DAMON with regions that have very high addresses that cannot be
> covered by pfns.
> 
> The issue should be only rare as sane users ain't set such DAMON
> regions.  But the consequences, infinite loops, are bad.  Fix the
> problem by limiting DAMON code to use only pfns-covered addresses.
> 
> Fix the issue in the core layer and the physical address space operation
> set, via patches 1 and 2, respectively.

Sashiko found no blocker for this series.  Sashiko sends its findings to damon@
mailing list [1], and I reply those if anything needs to be clarified.  Please
refer to those for details.

[1] https://lore.kernel.org/damon/


Thanks,
SJ

[...]
