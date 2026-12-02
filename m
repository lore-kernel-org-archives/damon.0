Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240426;
	b=KfA5BDnx7phJzaG98XlL9ldMxcJy4N8JBl7okCU08QA2z1c+zjhSi7sbDshCOzHKA5j2
	 lqCxWne1Vx2uSH++KfwYhv+XA1cJ6vK/TtamxHEXuWeB9TI/Y/mPdPphH3xybjdnUmGpB
	 erQZ2JC6so+JUY7ucZwEIl/RrGpvImA/Ru/bpS3dZUah/Ui15MdeYr3VP5GpClOnUsZ2H
	 5ERnhxQ91Szge8B/UfGipDakPY0MJKAPumhbr//4hz0v4/na3Go2BHAjK4FqftPbtNDOX
	 dfbi6E7qZxYgJnLT++bEMJu+QuxPrWup42J8WuS1vKFAHFHP3PcxZSWxJI8VlRWs7hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/ECRGuq6xPowvepcHciqUQbMv7lPPJOZgmXyPfRTPAM=;
	b=eT5MB8e6Qqr8seJyZ0gWodgkuWbGyY6GvyVEwm6rYRc9QMxXSr9I2ah6jnUXLXdbrdQJ
	 vjYwxUjY2/QTYeuulms0vh/e9aXP/WZQ0suWjAn7F6NGgW7+XUs/kW+fmMbR/XVbEjCgl
	 n7GtA97ptvofM95Zlst/Npr97h8kRNbsM2vWuqyhxuUMdZHO+Wj+ZCuNuRRiI4Ce+7iNO
	 FcPg+JaJZVuYL5+UzmK6h780Yvnow3i3kUw+tefWrpTVX/lEyWN9+TQrnuWBI/6OhOuMD
	 MkeHr5PeW8ifnHLGKUHFYqmxpn/bcP7coqLd0h5QKk4FsAkd/K4jJajeVL93vu/ssuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NM809pAZ;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C669F606A322
	for <damon@lists.linux.dev>; Wed,  2 Dec 2026 19:40:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C669F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NM809pAZ
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b4d009162bso33660887b3.1
        for <damon@lists.linux.dev>; Wed, 02 Dec 2026 11:40:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796240425; x=1796845225; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ECRGuq6xPowvepcHciqUQbMv7lPPJOZgmXyPfRTPAM=;
        b=NM809pAZwcl+MO1agUSgSmrlLpMScFkXcNvzRL5xERvjO7uzgaqJVITmO185o8WueT
         XnTcSSz80GDsdoFN/NQsdTzKFekrtfkugk6RtvbCNCpbPwv+OSGEj+0oaTHVMMaa/lP6
         N3aOJcZHCtsiM4+FsVV9xm040Fn8sIv1JHepyslEXSKSkO/aQeK97nzk06jnlerlbD2q
         AiNdFYjlLPYrIcZeKMGt+Ykwp/7quPKRGcpbthfbSrnNaleayRJZsssbzp2C6iL8ENYO
         wSxr1mhI/sJAwvSrofDOjuNxMe0tnIAL/8Qv69OA0KflFivi2v/dtAazU7BmMV5XBesI
         k4Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240425; x=1796845225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ECRGuq6xPowvepcHciqUQbMv7lPPJOZgmXyPfRTPAM=;
        b=POeTJZJ48CWz/sGyY55LGQjyYTFHGFrw4tQzgUMiPWoRxgoZ8hXsBsuxl9bq429/LP
         +Jk/HRL7xuLVoIOep9VLF5sgMxilAob7EAn2swTrFYevQEh6QpA329wMqIEw7nz0RC/5
         6cUa1u7t2SUBW5WBic1DBQmdKEvdGaRnwhhd+8vqRkgSIOQTFbzHod00I3hrp/vgQCLc
         mLTpM6/+eNI7O1hZgmAVUbv2J/WGGVmsUXzPcXat09eASAWbeaz+/udXUxicynRuCiEB
         ztkS3HU+e0J9U5pYpNcbA78QUtOm6hG6FtVvXs6nhstCfhE9cyKFN07p2wlRRpr8sw2O
         zHhg==
X-Forwarded-Encrypted: i=1; AL+hErFYQD94jIiq0Fg782GA4BQ4/cH0eTH1UzKEwSg1WdN/8y9YuGhj6mo5xyNjYQyqwDAiuBDqWg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9MG3aA3qx0nl4SGX0Z2kG7VCRMqEef9pAid7ARk76vmngui0iY
	DgNZ4Wae0HMbC+zzHRH3raNALQxlKg6uxOqREVyAZCoAYk65l7RWPWs=
X-Gm-Gg: AZFdTZdbMY/9oOcpz9fCfQwnxFiNYRe0ecUTGKE4T4dtmQL8fpdLcEZj5QLWC5o7QUp
	0hzVVs+KD6wg2RoYdp6QqKk9emZUair0jUeGo+pDEBGGwVhWsS2+Qpweo3LE+rmbwEchGSFspZs
	LImasgcj8hVpmqZtCZ1gU5hZ77zdn2W13cIdSC1U4j61QMriwrLaFXI8UWc4fELWLBg61ngvQP/
	NuG40yC2DoWV8tmMWYQaq/EK03hxVO+mmffbXl61v9eFDLZGNAuz7pN4ifFE2O99UGWKfnXx8TV
	vYzvgBIrS5kQaGVloBfMHWd6toEM65BJv6p/AtM4yKOD4pq2vaBK/T9l8VIgbKKsmfJs7peZdTu
	3/3/p2DMHmnQjWH3AEIDJQBYQMXjlcZCMrvaMVyrZyJpGGt9M1ClEQu1pW0w50qSnGNDH1OJhtE
	0+fJaX3KBW73gmNVvD8ViQw9WKD7/0fT5XURA0oO5GMxUCqIVuhtpYlNSIDfbOKvEjeQEwSOLDL
	CmzLBiWzhJ8QzMWfizEYzSIC1oSd2nQAMo/PU8YuTwH9ZMg+9WFxkymrAciOEhIxYGGwb04wTcf
	Ez89Ia8Osjb3yaNnpCJsTTPCns7ubF3R+9OxVTEAurUZqPa/toDctyuaVIHAQ0zavAF/WOPZ
X-Received: by 2002:a05:690c:7203:b0:8b3:35d2:c49e with SMTP id 00721157ae682-8b520556fb8mr177898577b3.68.1796240424621;
        Wed, 02 Dec 2026 11:40:24 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:3059:e86c:254d:9760])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52033f617sm159518627b3.39.2026.12.02.11.40.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 11:40:24 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH 2/3] mm/damon/core: apply damos core filter in __damos_valid_target()
Date: Wed,  2 Dec 2026 11:40:22 -0800
Message-ID: <20261202194022.8775-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202151518.618069-3-sj@kernel.org>
References: <20261202151518.618069-1-sj@kernel.org> <20261202151518.618069-3-sj@kernel.org>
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

On Wed, 2 Dec 2026 07:15:16 -0800, SJ Park <sj@kernel.org> wrote:

[...]

> One consequence of this change is that DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP
> will be aware of the core filters.  It is a sort of behavioral change.
> But it is hard to imagine users who really depend on the old behavior.
> The new behavior is rather more intuitive in my opinion.

[...]

> @@ -3218,7 +3224,7 @@ static phys_addr_t damos_calc_eligible_bytes(struct damon_ctx *c,
>  		damon_for_each_region(r, t) {
>  			phys_addr_t addr, end_addr;
>
> -			if (!__damos_valid_target(r, s, c))
> +			if (!__damos_valid_target(r, s, c, t))
>  				continue;

Hi SJ,

This breaks the single context memory tiering setup [1].  Each scheme
there has an address filter for its source node, but
node_eligible_mem_bp needs the eligible memory of all nodes.  With the
filter applied, the DRAM node is never counted, so the goal of the
promotion scheme reads 0 and is never met.

Could damos_calc_eligible_bytes() skip the address and target filters
and apply only the others, as RFC v4 9/9 [2] did for probe_hits_wsum?

Thanks,
Ravi

[1] https://lore.kernel.org/20260131195408.66514-1-sj@kernel.org
[2] https://lore.kernel.org/20261005-damon-perf-rfc-v3-send-2026-10-03-v4-9-b03452e137f3@gmail.com
