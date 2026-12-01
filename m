Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091164;
	b=rk1FawRDWRbo1svoaiha285GMcJ8PTX7RD8sFmp+TY1kN8KxdtzTJrrExkoJRiBvjALc
	 lAg8NBh82S3+LYj3pdlZGCEe+By5M3RWCcNkCancrURrzZB/9PLDhNaJLpOS4vFerU0T9
	 oQZ79btkS6JxOGuVcViZ0SC97QVb/b70VJ2jNiNxD37tbqRHRSljCAJytpTtW54SDlBOV
	 voOXLLWg+FnWymWqSSPeb24TPtmD/01/MUS1F5h2VZgU14H9tyu2a+tbjZDqTT4pEnGxv
	 SH/0yq0/2t2cUEE13Tn32B8RBqswwKgEFwD2ZJLA2pj2GpGxIL7GAz+akcychgSEO1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091164;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3zmmiri/wErpcROXVzy6MtNtF4o5AlCjO1Cx4/g65P4=;
	b=NTASO4XIcnEgyGAwNB8ct9ojHQ1XLbMEIn8iKYIbymWXtlDyR64qYJXsDB8AQgHUf223
	 YtqJnnlCDtoz17dwOCXr/7hO4ugqlapvbizqb7P4JaDY/xfY/0Xb9MZAc20nq8HUdzVyy
	 rMzIqxx7qXqKq3mDmDT4EqmwcSTil5jBfPWEBXL+5TZZiIYuN7y1wS3QOkXDVsP5P12Z/
	 6hj1CQkkq+OG7m+xoQBD2y7gbVFnfUzILFO8GCKdCdZIOmbIz8VSRjxUcIBcHoao9E3WO
	 LRwTu97I8M/ikrmSAzQ5FNT5l8lf7EzyiyHmE2LbKybQhn9QxgM6gh0RsQClKIdYp9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOD4zjkv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD480606A320;
	Tue,  1 Dec 2026 02:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOD4zjkv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7F581F00898;
	Tue,  1 Dec 2026 02:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796091163;
	bh=3zmmiri/wErpcROXVzy6MtNtF4o5AlCjO1Cx4/g65P4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gOD4zjkve65C03V+8PeNdu4M3YUzYAHJhiwxH54ND4jfbYppCgw0KCk0MwmXlRmYf
	 HwJH2E+MpWGFApqmkrwnWtaWuadyUzLs7jPmW2KOUan4otaqolbtAzPjtLHvjzyLKN
	 l+YrcG1EwjpG/VPWbUn+7u+lbaIPsv4GKyJHlabvPSof420EbGX7AtK1yCkptFy9zw
	 BNUS3l+2vhxdMggMZkecI23TAB6ZZsBXOpKZ3dXrhRM2mWSckUTvJYAKWqmkrD5L9l
	 95TjXnD5HLVCN2Gy9byGY1doo1gDsejUiy8g+aoYiPyjgP406C3UbYgzmU2V5rhHfP
	 hMpRHu5jc3fVw==
From: SJ Park <sj@kernel.org>
To: Arijit Desai <arijit.desai@crusoe.ai>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: Wrong example command for auto-tuned DAMON-based proactive reclamation, and solution/workarounds
Date: Mon, 30 Nov 2026 18:12:36 -0800
Message-ID: <20261201021236.121662-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CAFb32_CXuUi=ntyNqKCS7ZPmqQbayLdHQuFNGgZs=VLxqSHskg@mail.gmail.com>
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

Hi Arijit,

On Mon, 30 Nov 2026 14:01:17 -0800 Arijit Desai <arijit.desai@crusoe.ai> wrote:

> Hi SJ,
> 
> (Replying to https://lore.kernel.org/damon/20261122202258.161562-1-sj@kernel.org/
> ,
> as the original mail did not reach my inbox.)
> 
> On Sun, 22 Nov 2026 12:22:57 -0800 SJ Park <sj@kernel.org> wrote:
[...]
> I tested both the age_ms filter and a small coldness threshold on a
> vLLM CPU inference workload.  Both work as expected.

Thank you for sharing the great test results!

[...]
> I'm also sending a patch that makes DAMON_RECLAIM apply its min_age
> via an age_ms filter, as you suggested.

Also appreciate the patch [1]!

[1] https://lore.kernel.org/20261130-damon-reclaim-age-ms-v1-1-595659163211@crusoe.ai


Thanks,
SJ

[...]
