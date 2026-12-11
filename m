Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004113;
	b=3meSBprA8WNWGsr+olP6NH7eh0YBWsnZ4D7M0Dn4mxOcqmw9m+kJa3vGy4f/E/rSOkqF
	 s45Ij0PlEfwft9O4kq6rdHb9AKJpH8PnMLxyUe8nk1uTqBuDB5g20sIuucjigklClcT3P
	 NL2IOdwMOMzX2L6uIHnW6JYdniC8fcMCZZHGrXMCPXUkfetc4xgcVsP6n7u6R7yKfyo9d
	 ZjOXWFNCDpJXmLnpHjcrCTsn11MQU6d8Uavifbse6lPcnMlF4yHwNrb2drqZvG0BbMwqq
	 5q4xT/NP6VNPplJxlkQSh+Jp8f/SCBamaqqBhGD8pzQu5Z/DoZuZ6gqb6DEtkUJwg2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004113;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GKcLRL5AmbOULSRiiRe69oN1tbuNlnN5ORnYXwcQcHA=;
	b=TtNRChvyA7T49HPY4LedpC5GSfgtP/NVtKgB6v9Use2JBGqzD9rXLPAzxP//eqKcTz/a
	 uSwORiZGd2u7vAFfzE+FlKlOM+Jq80l2YwZSGZg4IKFb9/3NQIDBMqVUkKkMtQKumEGWP
	 7x+S6TonrkDf1bF4teJA5QQexjeKtQvbaHekSLMvk69IRr73w6az/vc+4SUCSmAUk4lhW
	 6cTQjzQqfaCbiB+7kssRg0eGfT8qH1qOl7iaEvb90i/hyu2UCtIGn2pasfoH5tx/PtvOk
	 Ipf2Xjxq6sVbtxZ+TkZULDgF/T6HubsUZzQJPb99jlzIuIjloys2dnceYBiFF57MqiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0Bi+eWX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD4F606A31A
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 15:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0Bi+eWX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43FE81F01562;
	Fri, 11 Dec 2026 15:48:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004112;
	bh=GKcLRL5AmbOULSRiiRe69oN1tbuNlnN5ORnYXwcQcHA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C0Bi+eWXxKMM+5lFP8L73XQAwy46rbE+A4PG3Ah0i2mBe+8RftV+fJREBKs1A2dgp
	 LCwh4UF2/pkqAwMGC7JtYCRnFG0ZXPTchVDSA6UBuGkhKHEQb7O/0hMi/nKpqVxBU8
	 xZcdeQVYoRIIe++xGP5xnj7DoJ+syI363/tnY/pQBtKereDew0OJwZdvOHtNKv9D0A
	 u+HT3To/LN8t9RpceMknP6MG0On3+lXWkmohZo8v11R5d+lqOgnxPLB1mVdI9Rxmyy
	 Zt10EwfObWjxu2g2wAhgS8OW9kWb4NVNIvuKqFQw3J6BP8aUualgiuFvHa/ASGOIiV
	 vvzgWri6OL5WA==
From: SJ Park <sj@kernel.org>
To: liujinlong176@163.com
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	liujinlong <liujinlong@kylinos.cn>
Subject: Re: [PATCH v3 1/5] mm/damon/core: fix 32-bit overflow in age conversion
Date: Fri, 11 Dec 2026 07:48:19 -0800
Message-ID: <20261211154820.54652-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211030914.2026084-2-liujinlong176@163.com>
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

On Fri, 11 Dec 2026 11:09:10 +0800 liujinlong176@163.com wrote:

> From: liujinlong <liujinlong@kylinos.cn>
> 
> damon_age_for_new_attrs() converts a region age from the old aggregation
> interval to the new one.  The multiplication is done in unsigned long,
> which is 32 bits wide on 32-bit systems, so it overflows once age times
> the old aggregation interval exceeds 2^32.  With the default 100 ms
> aggregation interval this happens after about 72 minutes of monitoring.
> 
> The converted age wraps, so region merging after an attributes change
> works on wrong ages.
> 
> Multiply in u64 and use div64_u64() for the division, which avoids the
> 32-bit __udivdi3 helper.
> 
> Fixes: 2f5bef5a590b ("mm/damon/core: update monitoring results for new monitoring attributes")
> Signed-off-by: liujinlong <liujinlong@kylinos.cn>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]
