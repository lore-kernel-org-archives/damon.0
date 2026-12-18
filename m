Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560541;
	b=5Uqmtp8YCoHtuOqqXujS1pm2ZpIHDB3VhEez9C61RpkOsaqezneond8gJHw6x3Wn57JP
	 EAuLefa97k+sZCCRRRs5PpAbwRNTYMxOrNDvkTnBJDFWK3Dinf1PNQjKkM8WzUNFVdi6E
	 4Y92WBYULYqld9wHEssvQrZdCncxun58c3jGsdf3MMOBrM/3YHJjEjIQ4LLDO1aaUDTEb
	 oOTbsc+i5xjETJYvflgm9IB7CPiQLngvPNz4YqlLUZQ8iuYIKwPbFcl6M/lUioqhMZNu1
	 n4ykcAyFt1mEk1Ah+9dlNpf4C+vatBG8Smv02V3o/ZgEQIviWRV52Y2OyD7xeudXMqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560541;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6UfE6azOnRj+Pg91RpkWr8Y7omb4XghaK90FT46TVTw=;
	b=nWVVs6g9sXfTbk9HmHoOvz+fYBSz/cBdxdSjsluI9CU8bH5j22Bws0hQk4sLsxr2jddk
	 EAeopXkKfH41D58nzxWeCCQP2RMrzCErchIGDyg39q3FmUfOwzm1ujohbPXim7OF0TeUM
	 6V/On/AX+dzIpBgjaHy2Ud7ECH43SvdaE+4t9R8EzgEJ5aAolmuB7rPvt9Z4YRSfOBZe2
	 tEfALAI8gSlwKUnEXhtPVKYkiinTecP3delwT1pKrSsKR0gjKqfWjIrxv2bHlrXIBCdOt
	 DWzFlhV6Il+2fELuL3L8yhd/R7g54DkeOLtEEypgnau/vbkMpgX4Lvs9bFNccLi5YKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lpKruJ6l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 222D8606A31D;
	Fri, 18 Dec 2026 02:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lpKruJ6l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88E5B1F000D9;
	Fri, 18 Dec 2026 02:22:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797560540;
	bh=6UfE6azOnRj+Pg91RpkWr8Y7omb4XghaK90FT46TVTw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lpKruJ6ldfKY2AFhXR9AWM7IBqsC56YzGkfgv5jvitegASUBYQfyoaoZMBHmTNKEf
	 SYRxVR6wA1KAcUdL/4vm18iHn/EiZeH4xMv8pVVT+1H2OUplM4zlZaq9/ZW7AlSYMs
	 DETo7r89xwXpsZDf4ZDdKy1+JqvUi4uNEjCODKb+AceAtzGBMGhOVofd6zZin137PN
	 rx7X8cVUvdqZg282SYZAbBT9pZdVwnmKOyWrRTvjecWhYwQkJBTrhBcZ70yZl0jpsq
	 UCFkZFmdDukKNxDcTj2o9i73DIKzJtp0gqAQpsv3lQ7QMr8tYVrQO8ubp4Kza1PvgV
	 BWfew1/RriTug==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 3/4] mm/damon: factor report queue helpers behind an explicit queue argument
Date: Thu, 17 Dec 2026 18:22:13 -0800
Message-ID: <20261218022213.182914-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217205845.42772-4-ravis.opensrc@gmail.com>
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

Hello Ravi,

On Thu, 17 Dec 2026 12:58:44 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> Report submission and lookup currently operate directly on the global
> damon_report_queue instance.  Unit tests need to exercise queue
> ordering, wraparound, and busy accounting without disturbing active
> producers on the global queue.
> 
> Extract damon_report_queue_submit() and damon_report_queue_exist()
> helpers that accept a struct damon_report_queue pointer, and implement
> damon_submit_report() and damon_report_exist() as wrappers around the
> global queue with no behavior change.

I like this change overall, thank you Ravi.

> 
> Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
> ---
>  mm/damon/core.c | 60 +++++++++++++++++++++++++++++--------------------
>  1 file changed, 36 insertions(+), 24 deletions(-)
> 
> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index 9e3dfbc54753..6f098a60860c 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c
> @@ -2365,23 +2365,14 @@ struct damon_report_queue {
>  
>  static struct damon_report_queue damon_report_queue;
>  
> -/**
> - * damon_submit_report() - Enqueue a given report to DAMON internal buffer.
> - * @report:	The report to enqueue.
> - *
> - * This function can be called from any context including the NMI context.
> - *
> - * Return: 0 on success, negative error code otherwise.
> - */
> -int damon_submit_report(struct damon_report *report)
> +static int damon_report_queue_submit(struct damon_report_queue *queue,
> +				     struct damon_report *report)

I feel like I might not be able to quickly find the difference and the relation
between this and its wrapper based on only the names.

What about __damon_submit_report(), or damon_submit_report_to() ?

[...]
> -/**
> - * damon_report_exist() - Find if a report of a given condition exists.
> - *
> - * @report_type:	Type of the report.
> - * @addr_range:		Address range of the report.
> - * @jiffies_old:	Oldest jiffies to find the report for.
> - *
> - * Returns true if the report is found, false otherwise.
> - */
> -bool damon_report_exist(enum damon_report_type report_type,
> -		struct damon_addr_range *addr_range, unsigned long jiffies_old)
> +static bool damon_report_queue_exist(struct damon_report_queue *queue,
> +				     enum damon_report_type report_type,
> +				     struct damon_addr_range *addr_range,
> +				     unsigned long jiffies_old)

Ditto.  How about __damon_report_exist() or damon_report_exist_in() ?

Other than those, looks good to me.


Thanks,
SJ

[...]
