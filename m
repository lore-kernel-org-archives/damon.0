Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272699;
	b=RWr/O0MTpohaH74AJJDBhR3RISW70ZyluI99X2r75wtVilB88kukAr2M28oR//i3856U
	 wW4KixpZmjawRWPRdvuIQ6VlMKikmm90iScLuT47Vzp/LF1SedNRcyisp4hYhqooZBlfu
	 L7/rJYW12Rvwl/fE5FL03z6tb7StHJ8NZCoiMA/aF/IMuwWhNiduSAtrf5eQ2J4w3hvoy
	 M//7fuI+tyA6YLb4OfpXkfC8qnq6hFbvxgvgCrjVTXs1pZmhgLOtXjCiCw+x9UP+3Oky3
	 YGLsoSqsX8zUf9CnpCUS4Vd4rNH1gVroguM06GaDW7zi8RzNPWR4bh6MfAxsn1fLFEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=8qddOiU6bU82hEgBdCYtHEB7WPbjKms7yk6Q9zKSA7U=;
	b=5AwtPvfCyKBFQy7V6PFwLArke5m+HsmWfwiOMlgrwPO/TdgFJ5Vsj/hl/Oqmf93edKlK
	 Y65CiKFA70zsPmsj95BQe4SKYtqxrVpkJm8s0EX2S/6e5ykyT4V+pHLctnsQe9tlYteo1
	 aJAYuX8ckXz7De2/XfWVOtDaiLFPc7nQkRsUj6Ox0XjbUuR9KZL5NVisAPuYfjLl2A5sM
	 4AC+gSWj39mxVQtBBBh2MeE4ptVT2wjUXNmMsG3lzCNwZY9e0vO3dTFPXU/ad8jWeBWlg
	 nq+1MouHq5PPAmKFcVt+Bgbo1hTtOz6F/wlgO6jWwp+GUdpIQHslYyEXy4hA9mk4G6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hu0vKaip;
	arc=none smtp.remote-ip=74.125.227.200
Received: from mail-pi2-f8.google.com (mail-pi2-f8.google.com [74.125.227.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D06606A31F
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 18:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D06606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hu0vKaip
Received: by mail-pi2-f8.google.com with SMTP id 41be03b00d2f7-ce1ded15ffaso265439a12.0
        for <damon@lists.linux.dev>; Mon, 14 Dec 2026 10:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272698; x=1797877498; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8qddOiU6bU82hEgBdCYtHEB7WPbjKms7yk6Q9zKSA7U=;
        b=hu0vKaip89v5OOsl4dQ0qSvwAY8ndpWTVmIacBM78tp9ImkOUa2XT7leJZeF2PTek8
         FavCQnhvgd0P9H4diPvHiU1UkjZkKbhlTyV64b+UjIk1+t6OsgsFT5oeN9cECNKw5ge+
         2hsaRrrANDTm4xZ6alOoNHLFAPm1mkm3Gciewaw+EKJc1Ax7gMP7gZOcf1jh5yJSkm/R
         UCud8Td5zm7HksPkc7dmdk+jungcjyc6qlI/IGn1SwN/YLj/AlzvnPx7OrjXy3n9xPrL
         ZUt2h9WjLBoE3YFP6IqDnw7zaG489ly9IIzqDe5x7EpkHp8Qb3kCr1a01vQMXwPZzuJT
         ealg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272698; x=1797877498;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8qddOiU6bU82hEgBdCYtHEB7WPbjKms7yk6Q9zKSA7U=;
        b=e5zZcdxKD66SOMNs71HEEj+aaYfp+ElnUwkLu4t8k1SoD48YG1JzsQPoACCB0GPyhm
         KL9v/0Z3oLXZj7uHum/0qdLKTkECBw2GvUIIiNja0p5zhddIfdVIlbGGUUQ9g9vhvGmR
         gMJBhyyO3i2Rja97zrnjz8ZTEuVwQ6+RI2JyMRS5YlFrioeKvGPXoXr6tx7SRbFZzrz+
         m+GF3BByz2eYHWHkVa+jzntdBUT1N35eCcO5bFi8ab6FuT+ovpnD6NtYXIzxrSjlssKB
         Zo+/1gPKS6AsvKx5dgWWkgCyVimjVCa8ZOpSR+HR39fqPWyY3qWAg40tgEEngOiTPSk2
         MUCA==
X-Forwarded-Encrypted: i=1; AL+hErFCHziLMQgA7df1zOF9HmCAOqeFTyjR7Yhta3bdigsQT5yNS7YT5oYFQlrEMYrLKScaeuUe5A==@lists.linux.dev
X-Gm-Message-State: APuU4Z+KA0pP9pGzyNltXS1qwV9PoelodWx/WuLDeWrBBwh79DXnUc0F
	gUMgOiXKbrC7Ea/Czo1A90nC6QGImueAwongzPY/BCd891S2tMQoL3j9
X-Gm-Gg: AZFdTZdij4Y7pGZkAmnRzKzTX7DBKF+rHJ9xWx9Zlk6X4BW9NVDKaAVU9V+HRGI5Dpx
	A405MXaTq8X/hUttOAm11SuybhMo0VauCxMG7aZ7uRUGP7BGaxWjQMf3/JsUJGVqw9g6vTJkeoL
	PsvXgt/mkbiklO3if32UKkpq+ZbP/zmR8CDZRjfJqQN1lGOqZsKrOpJ4yMtk6fg/+K0gdFHkqvG
	64zYMlZ6waSkkBD308VB+jz3lIJ2iW9Vqc2Nj/iPgUwob1Y05rxqavtRKQA2Z/5jEusXpo7ViCs
	YrzT6lqVPbV2GdY3uDdsiEOGuedUV7uHVeKO2HYRBm2dDuBfYqzszqaTPX/ndo/xVBXL+drTyZT
	6xLH+avaxtx9mBdZIbcfuD+o5D8joLme4ISZz4TD+TncBFfJ4OfkAfbt2bW7Jd3bmmC2eKX8Ya6
	9UH9WYm9y2GIrzzEECmgzWHWSyNJEum9OhJWt550yzWvnH7GRHk21YT1pYioHYHysdIyKkyMLZt
	kqpdS7R+7TZWMh70L/08X+wL6+ixQ6vih9/6Puilks7yJ+ABt7/HIXPVr3P+oWXWeJy69KmHm21
	Ms0lIGFfph7SUkbtw+fdoCOkQrpjC6F/pZ2x5O5yt2bFDXKYaAqqIcqi8Hl/EwyHZ9GCN1tw5qk
	7JcQ5kuUDCwZtAHfsCXCx7ThbMdmdqKZVKV+81EsH/miD72ybAE35P/ZdxOiHHQ==
X-Received: by 2002:a05:6a20:7f95:b0:41d:8af1:cf0 with SMTP id adf61e73a8af0-42341e1b65fmr6717438637.55.1797272698048;
        Mon, 14 Dec 2026 10:24:58 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.24.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:24:57 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] mm/damon/core: add kernel-doc for
 damon_set_target_pid()
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:06 +1100
Message-Id: <179727156642.61.12723590220041605912.b4-reply@b4>
To: Enze Li <lienze@kylinos.cn>
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, linux-mm@kvack.org, 
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, sj@kernel.org
In-Reply-To: <20261211133750.62094-1-lienze@kylinos.cn>
References: <20261211133750.62094-1-lienze@kylinos.cn>
X-Mailer: b4 0.16.0

Hi Enze,

On Fri, 11 Dec 2026 21:37:50 +0800 Enze Li wrote:

> damon_set_target_pid() has only a one-line comment that does not
> describe its parameters, its return value, or the ownership of the
> struct pid reference it takes.

Thanks for documenting this.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
