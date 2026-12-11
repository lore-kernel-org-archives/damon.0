Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953766;
	b=w/wTCb9sZ4niZH8LM99/keJyUMtujDCS9WxEWCtAyybkfK/YoUmU4MFghkJfQa2y6bcx
	 X+Mj9bcFBCUqFfO4VtBdUNnr7Gu1/QW5VHdAiW4QgGBnGqz8cUDY6Km8mbo9P+MjLn8ak
	 MzaEF4mCgYWbaLG27LqV0qNZbT253fcOB/qgEOoXiNTxd3TA7CVcNajBUCOvlL1l6bLNf
	 Ydq/X8Bemu4hqH+ylB5cY97Hj+RpkHfFuHvfadYDoIXa8TYPd0oyPIAUV0RPBoLWGkl2+
	 9qcMAyfa7ooZxO+7UTYSxhVrQsdg+cfvSk5QZiIs3pIVwD7aberhxJZVshKyIdeXCNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953766;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rgbau/grmiksLU0e3UAYD0/ecOEL/cHHjWUpUz0otRk=;
	b=ZvJM+uNh7L5g+X7KrvfAjz9GNd/W2bVcvwJEXc7eK2/5cfFosQ0thQgXDntaR9wOh93Q
	 B4hq8manfTs6aFQM9nhgZkbyYf0g9/y3kQOX+UybIhfIoTATQtr/taoOsNBQxybFxiGDF
	 HT5TM5gtVR0oDnZxyGOD6X4TNTUWZ0MwAe+h+27eik3LnIUQfxqp7seTrcIM/8aV//J8N
	 dwqNtLskFCGGMYGmyDej3f6pVRDxGvVqfaYGJODhqOERJM0MMZ1u4xBIcPH8A7cwJyARt
	 itgiwemvppAEerC3M3OHX5wKHgSr4cnOS8S+06xyXdQwKkpJSzmTpBBFJ3NJ2BYcmow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RmIpVF+y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0C1606A31A
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 01:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RmIpVF+y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 044C11F0092B;
	Fri, 11 Dec 2026 01:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796953766;
	bh=rgbau/grmiksLU0e3UAYD0/ecOEL/cHHjWUpUz0otRk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RmIpVF+y0pQv4BGuKX9FzofKcBEN3TfZdAhW0r9cTSze/wBggRcab9RTM0ogkQOK1
	 459WORMjarf57VlYOo4Q5CmBbVadjJ58WJnV7pElEqg8n6bP/bux7j0P7ChM9MCKd/
	 uZ/i90Q1vzTQ9cANX9T2iIohwbvSitdxXE1+TkagAz0RZyW91AR7Sh86P8Rp9dPCN6
	 r84fZQz2A6qpQaUYd8rmth1rBdaWMe9xes/X9z5ipwSmvlCcU+UjLeFVEFk/COgodD
	 zbYLjcuLSj0tPluH4W6fU860f3T9GuYL7wnVhBMRCdamsQ/0NDlFXchf2Zl725TknP
	 1GT8q512FSSvQ==
From: SJ Park <sj@kernel.org>
To: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Krishna Iyer <kiyer@crusoe.ai>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: mm/damon: CPU TLB hides THP accesses (damon-tests THP 'always' case)
Date: Thu, 10 Dec 2026 17:49:18 -0800
Message-ID: <20261211014919.93383-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210161528.13158-1-bxrrosbusiness@gmail.com>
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

On Thu, 10 Dec 2026 16:15:27 +0000 Guilherme Pinto Barros <bxrrosbusiness@gmail.com> wrote:

> Hi SJ,
> 
> On Wed,  9 Dec 2026 18:13:40 -0800 SJ Park <sj@kernel.org> wrote:
> 
> [...]
> > But DAMON show some access after the program access >=2GiB memory?
> 
> Yes.  With THP, 2, 4 and 8 GiB of hot memory give 18, 17 and 18 out
> of 20, while 1 GiB gives 0/20.  The cut matches the STLB reach of
> this CPU (1024 x 2 MiB = 2 GiB), and masim stairs keeps only ~10 MB
> hot at a time.

So increasing masim's working set size in proportion to the system memory or
STLB could be one of options to make the tes more reliable.  I didn't have a
time to dig deeper and prove the approach, though.

> 
> [...]
> > I'm planning to try both when I get some time later.
> 
> I saw DAMON_PREP_SET_FLUSH_PGIDLE in your damon/next tree, still
> without an implementation.  Could I work on it, starting with vaddr?

I have no reason or right to block anyone from doing something.

Nonetheless, I'm curious.  Could you elaborate what exactly you are trying to
do about it, and why?


Thanks,
SJ

[...]
