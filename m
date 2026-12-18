Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559341;
	b=AVSaNkqsdy/Sh/QJ9oaMxtYOjiOOcRLjlk2IKgjFf1QTf39kmu+yxdjRwg9/orbXM3GU
	 +QQj9eK8DO3ZIiOI3WP62ve9j0Lld+MUzt/WiJTAq/OvYjAFZWz/EpqDencCaBkNaSOAv
	 xMBJ9dPB+1EX8idTbj+2FkKRSzA8ApmGdNw2x3x7dRJVLSaI5+QJfKQ04sr+T0UawguNp
	 XD3uCNAFdgU/CKGY4bDrNJ58iH/bsueGkWwWcmwrw9rNiWQps+l6qrkAjsmXad8oeX6kO
	 CPR0GCkuCtSDSVQBn8ugECmNVwsOU9hmCz3okzre1fTwh7a3diP0xV5aNjx+L/v3R2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559341;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xxCUQ7d6AUDiKZALJGH72ceTVKmf1wgLbuibFWd+U0A=;
	b=hP+vEnuoWXK3ztGtGhShmyG9h+KahY9BhBIZ0g16/xLiKuSyse7M/vGwrBXa9ZbjxZgi
	 DdX05VXQUUbuhNXx4KE2P4umkUkMh+478jtxADk5SmBQXZv/Ui4+HZKkVeV3E/fTyiZAX
	 0C6XIJJ34JlSXS+s3nhFFdhXztcV5DYAmfoBYkLVcmS1jbm8/YiLsdfzl/ZnyKvtcthBW
	 mIA9edrHSyfKvhV3uFboncGihgbzXBs/xFTWbsebxF6HLkyLZHXhgImpPTOjGkS+LlGIE
	 ZGIuvzigUcZfDtnj0EEbcDSQwGXXNiG92TIku4YCLF0vESdpHZpGtOIWna3R66eR1PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lju/S4jE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA49F606A6A7;
	Fri, 18 Dec 2026 02:02:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lju/S4jE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 691001F000D9;
	Fri, 18 Dec 2026 02:02:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797559340;
	bh=xxCUQ7d6AUDiKZALJGH72ceTVKmf1wgLbuibFWd+U0A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lju/S4jESnZE1XRLRUQv3d/ppuk2yX8l6eEePTygHOnHKOjOz8V3x+vvcEPk9Du3+
	 NOQNHYsssTJ0w39Ti/dF5ctEe/4eqwdcaYrBFX6Gbtk06MEvW/gDSFkrUXb4MfEDUe
	 JjBTuVM3ZHlbgSMbGp54WJy/kwbrlHs102VeCVWnpwI47SFGNXLJAASdOEBlKMThdp
	 oW2NRoMg5Pm9X88pKQ/IPqAvHXsbZwr6FfzSvENfel2AmgKI2F15DbS2LwCNNl9v7A
	 wjd+DcZMXO72nyzL5NUTqv3W34y1gwma65z4bGbqfSsTwM3Efd+3rJtCMDr++lyzxQ
	 uJiiYChq86pAw==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 1/4] mm/damon: expose busy report submission count
Date: Thu, 17 Dec 2026 18:02:12 -0800
Message-ID: <20261218020213.182489-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217205845.42772-2-ravis.opensrc@gmail.com>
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

On Thu, 17 Dec 2026 12:58:42 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> Report producers receive -EBUSY if the global report queue is locked,
> but users cannot inspect how often this occurs.

Users also receive -EBUSY in the case.  Hence they can also know how often it
was occurred, isn't it?  If so, I don't feel like we really need this dedicated
ABI.  Am I missing something?


Thanks,
SJ

[...]
