Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268413;
	b=CHZYqEvo5x7vBLGIjr4AISwtXq42n4yYhfFVCMSGrz6wZw7tixi9SttN/NhgSQM8sag2
	 lhCh6dQTWKktZohN8vNDQUtW9IFHtHgusHsls19A0MFEX9VOSAiA1onpLQqlGowZMc96V
	 MXUE8LQ8r63nYzjKM0V3m7+cSoROq4XUXh0MUq5oa0VJC5czdf+6SGtwW28hU8HP8HDtH
	 l9GXdf+3oYUnxJ0p00hTWfEzm9eYSK+HKstpA9ImkiKPpr5p2thujkMwMHOaxZ6PDhdh6
	 iGGkbWvycJSXWgkuGUyyXrnb9ccSEVDBwSy8bmEm9j6rwUI5aewU1eZFsz+xzrQGOyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268413;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WeATwRXHdns1weBIiNKTTB6OSEsp47/NfTPtsch8W+M=;
	b=Q8CjWP73x+blRvoSgkG7y1r9nvWaRdIxHbTrfS8iSIjybP9qji2nr+Gzo0bdnKpH3RvF
	 RtYcW0oOyyjW1lnNe2N5hj1+PRwitqwUjI1LSeEu5e0QO5I2/XuZEk7xy0h1nQxhKkXmL
	 ClsHoa4lCnhcEnkgen1hAR6WdsqFfaf7ffL03zHbLQeM0uufqrNObxt6OusrhBAopT91u
	 Qgd10Heo62odaOKaBt0K/vMUI/RIJT0Qes0KW8m0ta4EBVKO0vFbiRC9A3k60vQu2Tfiy
	 wfWagj8N0P0y+bX9jkcMWgJwe641ul9ioUWEdpNkMqrBddgmd/GWq1CdUYBtIqt2fmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OD+cgopS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC665606A682
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 03:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OD+cgopS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C52E1F00898;
	Thu,  3 Dec 2026 03:26:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796268413;
	bh=WeATwRXHdns1weBIiNKTTB6OSEsp47/NfTPtsch8W+M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OD+cgopSdEUMIjVSw1NvQXaLCWMPxV5d4z03KmFSu1DQEBREdjYogcQVSy6dYB+2b
	 cG29BlTjprAaScRHJ7EH3OdYMjvbKe4W4ea9EEwxRBG6P+Y/mPpJefqRPt5ku2rrcF
	 3D83WS/rx8saYbuxnDEXwtflcMfWgt9rGu8gHA77RR04IuaatZc7TR75kahweYBjR5
	 tMGEKbeUQ7rMxRGvSj3ohgd+GqqAPdxVDgJDSLem4LR6ht+nnK40tWn5spPyGXQVgO
	 H9mFlduaGLa+E4yOAm6Q/SmepKva2VSK2Vl+nWJCMS1MjRgdRi+oxJKgicfRDd8GGw
	 JWglTn32OPrfw==
From: SJ Park <sj@kernel.org>
To: Aveline Noir <jm5905938@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [RFC PATCH v3 2/2] mm/damon/ops-common: use probe hits weighted sum in damon_hot_score()
Date: Wed,  2 Dec 2026 19:26:45 -0800
Message-ID: <20261203032646.1144637-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CANOyQmF_OGe=geeevstXV+YMauJ2ieZbkhjcW1JCT=F-B8LYgg@mail.gmail.com>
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

On Thu, 3 Dec 2026 13:24:39 +1100 Aveline Noir <jm5905938@gmail.com> wrote:

> Hi SJ,
> 
> On Thu, Dec 3, 2026 at 12:39 PM SJ Park <sj@kernel.org> wrote:
> 
> > You're right.  But it is hard to imagine if this will be a common and real
> > problem.  Do you have specific use case that this can be a real problem?
> 
> Yeah, I don't think this will come up in normal use either. So it's up to you
> whether to change it.

Thank you for clarifying.  I will keep it as is.  We could revisit this later
if needed.


Thanks,
SJ

[...]
