Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088242;
	b=Ur0gKKC0ncSHYQvHhtYeLFfUdKLvP2oisq0eRP+e/+2i2tjzh/lUgwA/vLmztdHGx8Dr
	 tde/EXUrZ8ELRyhjSlBwCrbh0IHPxj1tFIlHi/4J/a6krG7n7XrN6hZJwikW9qZPeyCrO
	 eD1ixFWKo1tYuy45ezTZ3kTf0sqieF5dbVNhenuQoskwroAsP/F9XsT/2cx1lacltUjn4
	 iMgLn0b+/igDclz4qgJi6Sh63Rc2QCZX40kgaV5S5wNQCZnS9Lv7q3dVWntfLmENr4/Xy
	 Zt0X6DhsSx0h9KREiWYlfc6XI9ZTeSKJsqJqCYf5CvAduq5c4w4CuWReCEl9b8jaj3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088242;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1KMhXL2/woYZ+712uXKqJwFvjJ8XEAnlvjWRoENbHAg=;
	b=AGJMlO4YvL0z49T6KoZcHHJuhyqSHrtv9wzcyAvJlI+xIR3a8PU72d8NM5iOoksfONJM
	 hSNzcg1rnMTCBJziFFcJA4B7nyhoLTEK/qaaOYeuB3S3T+/EPpBbXGcT+wkZVxp1uJBuH
	 I3uMHqg3EalBCSNjLEqnjE6tZwDNYyXe77fU9WYeFR4r/Njz/cRl1pU58irJmBxH/mdSj
	 nQQcH0AAnfqi99rASE0n7Ubjadou18I8qGg2AI+6Es20FWmmGZW3wpJ6MRIb4xNpuIYwB
	 YlYmf1hAcxOE/dZLAlagD8ZIE6GvzTH2VT0JfdNI236C8V+q6Z5zTuD7dmekeUEa3Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SdsYiW0L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACAE0606A31A;
	Tue,  1 Dec 2026 01:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SdsYiW0L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CE011F000C1;
	Tue,  1 Dec 2026 01:24:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796088242;
	bh=1KMhXL2/woYZ+712uXKqJwFvjJ8XEAnlvjWRoENbHAg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SdsYiW0LD6DWwWTKJByZSKaChTv6qNqEXmJUaYyxEGgh0t3hgEunj2gRBDiB4C82o
	 pf4h7ZGm8qbptJTKpV1vC6j+O90d9QUGplu8yO97VDf4aj05w/XlZejdaT+W9a9O6A
	 zr/9czc0sTdffWVIR7t5VbxC0MZk5xmPJD/5wDQIf623LhH5//jCPYzFN5L9PTmSoP
	 R3ARMs2hnJCRWZ2r+Wat9jzXQC7+526PygwPu2/7HgsJybBULwF8XSdQEJLObPyWjs
	 HQpFOB/n4jK60lTHnmMluwnskKkP1JRXH1aHF2cCcZOX+9IAGqufvUkFuYZl82NxAY
	 cHmNWi4nMtP3Q==
From: SJ Park <sj@kernel.org>
To: Aveline Noir <jm5905938@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] mm/damon/core: preserve region age differences during merging
Date: Mon, 30 Nov 2026 17:23:44 -0800
Message-ID: <20261201012345.120305-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CANOyQmFV+1XDcQhkXuSynXbmqUcnrBNvtRxheVLA_g=nXwUU+g@mail.gmail.com>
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

On Tue, 1 Dec 2026 04:41:01 +1100 Aveline Noir <jm5905938@gmail.com> wrote:

> Hi SJ,
> Thanks for your reply
> 
> On Tue, Dec 1, 2026 at 2:53 AM SJ Park <sj@kernel.org> wrote:
> >
> > On Mon, 30 Nov 2026 23:25:42 +1100 Aveline Noir <jm5905938@gmail.com> wrote:
[...]
> > > So I then tried lower limits.
> >
> > What is the lower limits?  Lower minimum age?
> It's the maximum number of regions.  The minimum age stayed at 120 seconds.
> > I'm not sure from where "300" regions came out.
> 
> I tried a few limits in this particular setup, and 300 seemed to strike
> a good balance here.

Thank you for clarifying.

[...]
> > To me, unfortunately, this looks like adding too much complecity for unclear
> > benefit.
> 
> Thanks for your advice SJ :)
> Your opinions are helpful. Looks like blocking merges based on age isn't a
> good approach after all, and tuning doesn't seem to help much either...
> Maybe I'll try something else then.

Thank you for kindly accepting my concern, and keeping working on DAMON
improvements!


Thanks,
SJ

[...]
