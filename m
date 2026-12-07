Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656832;
	b=T4vHhjCyDr3HRM9isVdjCPrkkH0yzt+2zp+YNOwq1OBB5K7T/5nauNJeErMcp8XRlsFi
	 lXdoET2pZS/utaEMK2DyEGEkNq6n2o0zUOkyr73SphpPWMwJr68tOQvrmOVT/cQZrqZzw
	 aklpBa+h3VwR3XaUyAJqcb017nyFmmXywi9k35iIEWPBOeZaK71TyfFZMj29nTGkzMoN4
	 kw2l3ggpVwoMb6AfKLPYhMKmiOxMUacmBvsKT88zALZj/ehp2P7maXQsti62zVtfW08Dw
	 6x93g0uv9ZdZr3KifIUv5AZeR1oC3VmYQhQeh3eICagdOVtGpRDy5Ujz2dnSSi7GFfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656832;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LnzOotecdgzkbgngNky+bdW7H3xylKDGQ/D87PbYCMU=;
	b=rdKBItFMi+L5OLIx7RhpvTecG6MRLKrGjcavmNAkeHRxBMXFfq3NnoCHoNw533Bgp8t1
	 hxcY6RyaPyZzwvi7HCEsXLbmv305LgEKXBXdJHGYlehIJieMHzx3pgAgqReUcpqKyJJcI
	 QqV2XWkwUO8ZeCkN/prQTV7LRJwn8ml7Re7UVUjBW+3T7RLMjccgaKBv4rTTCaLTq8WnK
	 gke5FcsVGksWSkl545y2bhOj072HucPeVz3i9Yznhdng78F5HKFNm9IN51ohcSxYFtKhF
	 thn787SUxQVqqlsnso2XZ4Ov5cisYC2oWkDdAJWv7qyCnOs+OKiGRUddE2RIJylVGfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AlEYgxJI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0FEE606A69A;
	Mon,  7 Dec 2026 15:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AlEYgxJI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CD561F00A07;
	Mon,  7 Dec 2026 15:20:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656831;
	bh=LnzOotecdgzkbgngNky+bdW7H3xylKDGQ/D87PbYCMU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AlEYgxJIzhn+OxHtysTMv0woYo33Y7LUh/vSSKlN61CJpl7m9iYtQoSfvsFAYofyb
	 fT/VQLLCnBMonBeMq3i5qbInfeh9/P/USxX8GZ/wR6Fge7afPqhQrXnI4sUuRtVKCS
	 8h+k5Yu84tiWcNq6XtWW6wW9yD0gwgvpOpWMv4HHZfqhsslCHFvaYOG+JlDdSBQJzG
	 DvhzKFffd9MBwHOSuH+Vd9/ZsopC+tSMr2eY3rPHHzMeLzOkEzcASWtV11GaIOhEpG
	 78jcXo1Hr/Bc34r8eyveLLlkdC+RpwJwhJUfhfS1yNkijptVHE6udg4RPgvOr8hhi2
	 mZ75kHE6OH6BA==
From: SJ Park <sj@kernel.org>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Aveline Noir <jm5905938@gmail.com>,
	Honggyu Kim <honggyu.kim@sk.com>,
	Hyeongtak Ji <hyeongtak.ji@sk.com>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 0/4] mm/damon/paddr: prevent address wrap in action walks
Date: Mon,  7 Dec 2026 07:20:23 -0800
Message-ID: <20261207152024.88566-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207151050.88453-1-sj@kernel.org>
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

Hello Andrew,


Please ignore this.  I will repost tomorrow.

This is for a hotfix, so I based this on mm-hotfixes-unstable.  For the reason,
this will cause merge conflict with a patch in mm-new.  I was thinking we could
fix it after this series is merged into the mainline, by rebasing mm-new and
mm-stable.  But, depending on the timeline, we might need to send mm-stable PR
without such a rebase.  So, I think this series is better to be a part of
mm-stable PR.  I will rebase this to mm-new and post tomorrow.  Sorry for the
noise.

Please let me know if you have any different opinion.


Thanks,
SJ

[...]
