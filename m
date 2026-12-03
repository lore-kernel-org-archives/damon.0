Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312794;
	b=RwfIRDtDuoLezkh6YgXdJyy0Mw9y0lnxEJauS2iak0DVziljgG42kVCLvMEpDkOdLrdq
	 g8F7ZELIaEmuRbP7HCalwWzXCjP41Og7SU5GKlIAg8M9Zdpm8T7UGmuHQtOr+a6MA3MVq
	 PAKWNjSnShg2CVaIvx5RxxB5HhZGQ6LC7ir2jakRzJIft5dvOTdim9mrLibBu97OeIfl1
	 bIi+DEY0l73PeeOfRC3etnxRUi3kUP/fLDTZsyG0vYSRSHT2SAx6OHPtGV36MlPfyh3UA
	 mrptt/vLeFiHxBcadwD73Aa4KxxaQYUHMt6pD1FEQuoAthIbGa5XsWQQSDCyfvXVpXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312794;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pFRItqJLe6PYiaG+MWFadRiLVOcqf980jXuqB0y2RJE=;
	b=TYtiDmybyXcquvfUlqu4YsWIdQHl6KiqWNkz8kY6195LY3JkHh4L1yAeYgk8uNOvxBsf
	 HoYrmHKCGjO1dwYZ+rRVfHBcMiU4TWtXG7uv0yeFfEpqpTTu+xaSKV4fPQ7nkgITVZo+i
	 7jnx1R7vF6LCefKmBSoRUdmAdbGIWtMV9MhcpDW4aa7LLA2Hgm+EUXrAHuJtH9wk9buVE
	 fITShoPykcPV+KYTTlRgDPcPoZiBMo/KtzvsJ54q2SgPrOhxDQ0g9NPgUEf6I6GD+ylMm
	 RFaY1Q4PQ8Vgk5OLYAnhEuXO6vmZ3S17Dg4Cpw2V/fZc0024ALFbxBNiPymB0vTKhqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmJaBI66;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A33606A33B
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 15:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmJaBI66
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5E661F000C1;
	Thu,  3 Dec 2026 15:46:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796312794;
	bh=pFRItqJLe6PYiaG+MWFadRiLVOcqf980jXuqB0y2RJE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TmJaBI660UzL7mm4T+/m6DWBYuZMeG7UkAU/P6UORGJhtmSQ2Qsf34VdGtSn93zBS
	 yC3PLUwSpIq9OQaugJuMbAAAkLyz0nvY+HXi+4qnsw+FWLmJVdd/wXlTfSaTAF7Ri+
	 7/49gWgxInVMjZaokUB4e4nRoUKUYkGGCxw8uZClbAEo1CTbVNI5izLuoGZeMTGLmA
	 rm5iH6PQA3WrJsnYJd+TfpQYLmhjYi9DR3OGhofoxHrFLWU4Dyk9AQHt6BTk11+Oy7
	 8X9ROlVZsHvcv3M+LYtUeQlyYi18IEEXeMKKvql53IwfKiGCMb5TCuNpc1aD3aqVXc
	 NyeWqwHGmWZaw==
From: SJ Park <sj@kernel.org>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH 0/2] mm/damon: aware attr-only mode in DAMOS quota region selection
Date: Thu,  3 Dec 2026 07:46:26 -0800
Message-ID: <20261203154627.734121-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203151352.731319-1-sj@kernel.org>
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

On Thu,  3 Dec 2026 07:13:49 -0800 SJ Park <sj@kernel.org> wrote:

> DAMOS quota's region prioritization/selection is not aware of the data
> attributes only monitoring mode.  It uses wrong information for the
> decision and therefore becomes useless in this mode.  Make it be aware
> of and properly work in the mode.
> 
> Introduce a core API function for determining if it is in the mode, via
> patch 1.  Update the prioritization score calculation to use the
> attributes monitoring results in the mode, via patch 2.

Sashiko raised [1] a concern to patch 2.  It is no blocker of this patch in my
opinion.

[1] https://lore.kernel.org/20261203154509.733967-1-sj@kernel.org


Thanks,
SJ

[...]
