Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598404;
	b=BzRr+gIJr1djX/P/ctEle8l2JmqU4osgg5p+LbcsNSVEnbg+rRzo/1UQBQz+a9jeDJb0
	 Dxei76ME2OjCiMYfsViAH0rQyw3kUJQRSX2LGo6Y4zlhRSqKzVAHaTbPZdh59GU6251qZ
	 7yG1IzvOsvmGt715QaHDfkf/sK/QweWQCkRtjvFx6/8N41YqYwnHBDjHbs7cA6sRCBvBw
	 g+Kg6e5cBVPEh5166Qw0U5cD4c5tLiEORwqJ4i4IMz2Iaczt85oPCMYvTxcG8KcQR3sam
	 FqH67UyPQ68AOhm5LCVf6FEL/0EWhld0oTl0O8WcovvJY2S0L2IMzRHVfLwF/wnu+Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598404;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gi47R1H47ErYxULOoDmn1aYeOX6agEr35lc9844SQ/g=;
	b=CmpHmX0oo/j+6b+xz6NgDy13Uipo33u/7j0cfQVEbTsipgf6tjKaZi8Ir5CfYl9h4zoA
	 VBcYBjK5lY+nWi7EigyfpJyVVobGoFrpY7jlfEOxPDRKLVLaBkc6PpYsEiH5CWHcIptqC
	 NCvZLfoKa895pgUVhpnNmZsHsk0TfJ1uOgkD8ujrKjJ9KJ3Ed8kxkYfTddedwbi727kgn
	 CgP87K1oveQJpC5KqtDDEY44mfixwhWXPAvb6MlV59bYD9obOd6a7HYtdOtOohZrAQ2JS
	 AFojEvdcLPxm9mBT5IWXFFwN6eCe+8d204YccnUkR+cenkU13Ey+ZxHlGrcqQZJ0WVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I4hioUV0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50DCE606A6B9;
	Fri, 18 Dec 2026 12:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I4hioUV0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D4FC1F000DD;
	Fri, 18 Dec 2026 12:53:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598404;
	bh=gi47R1H47ErYxULOoDmn1aYeOX6agEr35lc9844SQ/g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I4hioUV0Dpj9JXF9NWjkwVs4lrIGhVhl4lPOmvhUkrCY/gqVM1+tR8PYRDENvByxP
	 oKwOys16qUq2Y+UoeZn8EG1aFyNYOdgMe8OC1xQjwWX9LlISxxa3T0ybR547sQOCML
	 oyrc6cPUaiPLo53RzB6w8kIZDxqudt1iIvvCwvn4IC7M/3Nd10/5fAI6b4+M7SEbHJ
	 555fDLmGUZnS3+rR3rp351LizAd6wzm/ltAtPr5DTMtC/IRTuZCtnQzLM3yIU48Pg7
	 KdWkT1cjYEXtN0Ux/+Dc+5VdIxOedYfKx/pFTpmDuFAjwvrE1UsjpqmW+RKWGpHGY3
	 1RvdYxtYztnlw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [PATCH 6.12.y] mm/damon/core: do not update stat for core filter rejecting region
Date: Fri, 18 Dec 2026 07:52:39 -0500
Message-ID: <2026-12-17-1-daily-reply-0021@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216150746.108099-1-sj@kernel.org>
References: <20261216150746.108099-1-sj@kernel.org>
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

> [PATCH 6.12.y] mm/damon/core: do not update stat for core filter rejecting region

Queued for 6.12, thanks. I added the upstream commit line; the mail only
carries the cherry-pick line.

-- 
Thanks,
Sasha
