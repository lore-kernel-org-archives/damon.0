Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015418;
	b=eQR5uuQyikFtiU4s4D/PKYLEHXCC3sNjLZPP8hpc77lUy/mz85Gc294siA1fcA1fdxH8
	 9Gzuq3qdGYTnJxwVtVI3smEM7xF+cXAaX1+ergSOd3uIIx8/muUdLrAoWoYQQEyKggtvP
	 7fGygrpnDZf+MQMpAYO2wrdYD3e50A7Bnlf19BmFkoNjzr4FkDQWHvr7or/yw2gLPjSp3
	 lwJPaefhszv6wTqYnmDG7mrVuBf6WlgNVZ648xzJFKuq6pMb/1QLT4d3f8eaxwkFvaX35
	 beFoBNNyC+n2sx2cd3Aend1FhxRS0Fyipl/ofck6jI8gE8n63NYzqq8UQ/VQQy6QEmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015418;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=o4E0iISuRmtJGtNxNWGcKDj5SofT1lttAU/MXnODK7M=;
	b=LE4MHbRuMjiusrMt6G6CvzBcBDzNxMyEkwJ5jl2YUGp/YfygP6nsecfNdCR0GyLD3hRq
	 RwiJ+2P7cgv8AdayVWt9JCOBmSNQKZh+JojtY3Fo83C7ehibwL8jm4ksfbKfTG/rFxTna
	 9A0UGr/g75YvD1f+fZv0G2x5aj0Ej+HTQxAxrF/ctAW02h0kkGa0mfDAALb451L1ve7H8
	 v1ikYNOe4QUSYpK7cmQcJYv0lWLEZ7pBVRBkcH8IwMH9zrUXt4T2iTQQ2LR9AjQCd78q2
	 oLNsyP1D3sqv9oS7otjj1ANhr9MaojAJPnrNlvewU0iqNWGB0mmmF9B7R4tj2JctMcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Tk/AAGjc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555A3606A31A;
	Fri, 11 Dec 2026 18:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tk/AAGjc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 213C31F01565;
	Fri, 11 Dec 2026 18:56:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015417;
	bh=o4E0iISuRmtJGtNxNWGcKDj5SofT1lttAU/MXnODK7M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tk/AAGjcpcf/OacczstO7OHbq3GywxmwCYNbVA9/8eItK834Yloww7VDVjupDJed6
	 f7UANZzp6MITLrhGE69cUpdNa3hqkquiPRGhzBLG2sNow8r2LUCU+f5NlOIYW/G1aO
	 m+ocu4k301JGGTiZ8QzvNp2LnHIU/VG1xaf4hzKiOdkaOXkSrYeDs+/0wjgNEErU9b
	 N8mdh4sEIhpfrGvY6K4XDGPRsF2f8m871f8lbNXh2/mnw00TTMSD1Nw+eZi+5ytKq5
	 IKuFJbF4o95doDNDNC0JEZUzfSbwkT8zJdZq64/eoOGx05F78PagX+/3uOEntTAQIz
	 sW66eFlI4CXuQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	damon@lists.linux.dev,
	Yifan Feng <evanfengff@gmail.com>,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Carlier <devnexen@gmail.com>
Subject: Re: [PATCH 6.18.y] mm/damon/core: fix damos_walk() hang with zero watermarks interval
Date: Fri, 11 Dec 2026 13:56:28 -0500
Message-ID: <2026-12-11-1-daily-reply-0014@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210145739.98617-1-sj@kernel.org>
References: <20261210145739.98617-1-sj@kernel.org>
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

> [PATCH 6.18.y] mm/damon/core: fix damos_walk() hang with zero watermarks interval

Queued for 6.18, thanks. I added the upstream commit line and dropped
the diffstat from the changelog.

-- 
Thanks,
Sasha
