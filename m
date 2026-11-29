Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795918760;
	b=0xS6JBiMF0Hgo23ejl05UxZZzn+Nj8Xn1OFWcadYolbSlYCZ/lMFqiE0mA2q7A6LLgZ/
	 J/0ct+RcAqvSfQSqro7W/RWxfLABwO+HM0hlWtbChyV8wRaDy9W0UD/5AoYc0ogghAwbB
	 1uI2ohA2E6z8o6HOZWTGQzvK2/ds6rU7v/tg21pQjnfGEkkOqdBYtc+TAIcqO7xJFr+zo
	 LBL4Mi3wxR14n0e4cagjIMRemaDh2HkkuKrom6yfx4LLEwX8boRkaI7OuZqwjUe0h/R1i
	 nw8ifw8CXgA50PlXHDnLlGbfVuiAKq6Upld+Gbgi1pKeBrQkF1l0ko0wn2IjRKmkSaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795918760;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IQg11T/rhRAjZYOroylhjMNjz0ayJnin8GYDmR3VASs=;
	b=mzy3P6YuV9DTCyVVfSKJOPov0P+mEjRe818D61EncbMPQA2Lt20zYIniuq1IcYMzXG4+
	 gfIhZkXq5r2ng0IQmeGwUvvR1VzIo1Bqr5Dut08SubMHl7rr1FNNO6AyLb2Eu4VLUVhUi
	 0A0K8q+tHq703Pki0JTXSHJh4zbRy6ky1RHTrDFXQVinL4+9lZEw8rjR9qMKW7t9eKsrA
	 ICVeGlfx0x70Id3gLLGGT6JdNC+lWR7Bnn4yM4WL6UXmudoHRtIVWY1n/J4k2jWgage6B
	 GkWm5l5Ri3XHfhM0d2qwoYq9TxsZMbN+UU1tAsgBzln24cBF7UoCXt1FYlk057vHAXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4Uy2Org;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269FD606A31C
	for <damon@lists.linux.dev>; Sun, 29 Nov 2026 02:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4Uy2Org
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CCBA1F000C1;
	Sun, 29 Nov 2026 02:19:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795918759;
	bh=IQg11T/rhRAjZYOroylhjMNjz0ayJnin8GYDmR3VASs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F4Uy2OrgRVseZR7k1sPoERHhM02KJn5P0LnfgBKFXJx2pJ698huwe4WbUg5G6AGDx
	 mhTWot5tUR2InSEx9QXntru83tQXUkidWBWmkiJM4Rl5PlttBva3vys22p8QXDvjw2
	 SDi9Q16V/zHwY5Yon9KCliU24mLYTqNtLyc45CjPUO35pR43bJelBURfsQwh9sTNft
	 CvBy86AJtmOPh+fDqCdiB3jWLdg9PzopsGSG3lXrTJHK8q9qU2m4B5wHmsTerjciKu
	 kXQ5HiV07KpwYyy+h+9qMk+F2+509I2juNuJxURHzuqfk6wtjtaX9Ys+7I1kgrdgIg
	 J1nzoLOO3HwKg==
From: SJ Park <sj@kernel.org>
To: Enze Li <enze.li@linux.dev>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Lian Wang <lianux.mm@gmail.com>
Subject: Re: [RFC PATCH v2 1/4] mm/damon/sysfs: define damon_sysfs_cmd_name type and array
Date: Sat, 28 Nov 2026 18:19:11 -0800
Message-ID: <20261129021912.158977-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <91ff543c-613a-4416-9f34-c9efbfc40bd0@linux.dev>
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

On Sun, 29 Nov 2026 08:51:17 +0800 Enze Li <enze.li@linux.dev> wrote:

> On 2026/11/29 06:29, SJ Park wrote:
> > Define a new struct for kdamond state file user input handling.  The
> > struct explains what user inputs are for what kdamond commands  Define
>                                                         ^^^^^^^^^^^^^^^^^
> 
> Missing period between sentences here.

Nice catch!  I will fix this in the next revision.

> 
> > an array of the structs for all existing inputs.
> > 
> > Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> > Signed-off-by: SJ Park <sj@kernel.org>
> 
> LGTM, thank you.
> 
> Reviewed-by: Enze Li <lienze@kylinos.cn>

Thank you for your reviews, Enze!


Thanks,
SJ

[...]
