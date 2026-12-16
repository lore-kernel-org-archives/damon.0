Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443819;
	b=jiwPHRc8nHt3BjUiTjnCXw4s1h0Xy27WCys8iVjUQKaiOxHek4ulwapfHls44pmcviQW
	 gNsRlZzFGVeUvjd16p0BYJwr65/CIJN3A9bLHvzJQ5LIsuKtCGUh/Ae4Egke9RnPT4APO
	 cY+UeTj9uIrFuIQFKduRTip2lOTO+/AQg08L2WzE7biE5f9l+Etm9nY12GqbM1n1hF+hV
	 zYVqukhUhpCd3rdsiLAXFFnMcqXRDGSAsF5fwsC0wbq/0k3zx8ccqxYD6y77HwJUC6ofz
	 jEipNnNrk9Ck9JAXgPi+eHrFIpRnGJyvVIrOrZottA6xRH6eIgAyAXgPFlvY6GYquGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=qNVv/a63yi/WXhtPAG1r6NdSGb/x/Bsf7kNTlbn2DF4=;
	b=XiQBkPiATsGvkcb6onb34mk+k7GMIZaqzLDZFTZ62wQunJ5IWGjLc+Ua+vhN/L+li7bk
	 iMDIgFtskJ0dXCsycTn5n9BxKweTNq7xr+BuRTVSs9ocXeW2PM2PDc7H/7Ojq+Ow7Ydz5
	 9I0dIhB5ZR5eejIIj/3qc4EDjbwJDL5x5Bb+t5YO214dl+Qq3EpHfvN+XeDZlxSuis/Cx
	 utQfS2D3Ji3sxgiems18aFkZrjJK/0OmKRhGbJnvXKj4IdmJ/GWNpjUCvZy9WJALnBUD+
	 pRXNM2WKVM4+rN0XhTYe7nYMNsmOmcQd+wrXiFXabt8JdxGSXaSbveetEbe8mdUq76Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ho25Nv0F;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D4E4606A33E
	for <damon@lists.linux.dev>; Wed, 16 Dec 2026 17:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D4E4606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ho25Nv0F
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94b0361b7cfso208383585a.3
        for <damon@lists.linux.dev>; Wed, 16 Dec 2026 09:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797443817; x=1798048617; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qNVv/a63yi/WXhtPAG1r6NdSGb/x/Bsf7kNTlbn2DF4=;
        b=ho25Nv0FE4vOeDuRex6Vn1M/q12B/TRCRATtt7D4Q2A9kuG47RwrJ0utyLrodSt7DY
         NBD3w1o/TZqaKWk9BVVwoJKp5VRRJ7U1XkHKMjHDtyJJ7Iw1SiBufnBpl5Q9+cw2F37r
         RG3gEP+xAYLNBWna8nhsZvTNsblXtlIB92Upd72Zk4LOQjqk7IrPlq9jfU5J+7EL0p25
         7KzyIEVx3Uio83oBhTftRB2ek072bikGjjK3LYwaqPS+gw12jlemvas0ELBWBSWdcV75
         2kH53h+cePDXPnE1L4JuOP9guQSz2ExkGRyhBLNHmVhEITKMzWJa/4DuL/1UZlmxLVzh
         ox7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443817; x=1798048617;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qNVv/a63yi/WXhtPAG1r6NdSGb/x/Bsf7kNTlbn2DF4=;
        b=WsgjVE49JuRYyoGETV1g/felo4lIIITztHWI0AUIxk3vb3J9XYz8/dCX4PpBPsVdcK
         CcYEW2p935bqlkNpNSs84dJo4AReXzeQ5M7d9F4tgPnDd/uUrNjuTgm27DDccI655jzO
         L3AkYD6cquylO4AJdLvXo+cXBYFQkiOqCdrAcaaNop2HPGmD4Zqwq6OJpe+jAP26T8JY
         Kkv1qyTnn0BRYYJALdCXY07cD57TtINYB1yKu0MhKP5RXtSBowB1NAISYCQkG6QsPtTh
         jlGt+WMb8RUlitkOkMlZNqRGfHeypFq4jsKjyP4LY1E/kaieZMphWBXHafUWNgiQpaC/
         YlJQ==
X-Forwarded-Encrypted: i=1; AL+hErHPU+lTWioqd80MSFN5hMBIUz33JT0lEIBoL8oUARlPJdlHsnenUMV+uzylBjl67f5jBOkIOQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEU07DVdp18+6oOffSo87ZQnBDztwZK4+9Ytv2CBKONx1LPPm9O
	10I5lJc42uSRngxTjpZ01nxFhqDNIPzFh8lxbtb1PJazq5NHQSsmzFRgnUKIskKGh68=
X-Gm-Gg: AZFdTZdQb2P0RVUNaSyrBNh9nEubwUgca+ldYI5UyW/yCDaiM2sYFdtC23FZisYlGvx
	hZJYjRfY9xRcsTkD6ttirDMT4aXbuHcPWlspTJhD1jm0H9QD5GGyVNT79zQQxXOBoYmQHwgk0zv
	Ck8t4d4zQ1nttcZePOsMXTWZK4gp+gJaXaDbDjwHu2iY4TIMdut0kX7FRVwVYzrJPeaqrCS2D4m
	nh3IKSxQYUHrANZNDQlXXKDKA7KkEjOn9NmKo69G56xtNXLH1FJRvsMnz8MtnKma27E8cRqC61p
	x930bbSaPB1xWD4sG40ek+SQePwAZYHltx/LuBzGzjaA5U0+Uf2Xs6EsramwL4EimmFiIiiFUgH
	yrDWDHQy5aZdacrWr3TsaiAkpiiXWb6tl5csGQSdvbJx/nwWw9GhsxnL+UCVmJCQPRse6wwEBa7
	9SCgIylCq9/5omhygoQJPD8cG0k+7KWNlNAnBkilwt5kwI7XKMSCvI1G7LI8bktpU7xCNttZ4r4
	Vc02fJrD43oO0x1Y+2zbRyHHvo6eznM8Iiu3ENJEWuoaojWCRh+Cp0gwrBY7wC60Oq7SSU+uvrk
	qLPg+1HDTu6piA3xcSZA3r16FNIth8BWmSbSgxVr2nU5Q+EGh8qz7FApgeQ63zzhcUaqb55TSYq
	oqQwbZyJaJDT0q9BveyOLKyNC+js=
X-Received: by 2002:a05:620a:408c:b0:94b:5b51:c346 with SMTP id af79cd13be357-94d487a122cmr652929985a.24.1797443817397;
        Wed, 16 Dec 2026 09:56:57 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f174353sm226176385a.41.2026.12.16.09.56.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:56:56 -0800 (PST)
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
Subject: Re: [RFC PATCH 1/2] mm/migrate: allow migration target allocation
 to be capped at a zone
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
Cc: sj@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev, 
 linux-mm@kvack.org, david@kernel.org, jgg@ziepe.ca, jhubbard@nvidia.com, 
 peterx@redhat.com, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, 
 mhocko@suse.com, tatashin@kernel.org, pratyush@kernel.org, 
 linmiaohe@huawei.com, nao.horiguchi@gmail.com, osalvador@suse.de, 
 gourry@gourry.net, ziy@nvidia.com, joshua.hahnjy@gmail.com, 
 rakie.kim@sk.com, ying.huang@linux.alibaba.com, matthew.brost@intel.com, 
 byungchul@sk.com, apopple@nvidia.com, hannes@cmpxchg.org, surenb@google.com, 
 brendan.jackman@linux.dev, harry@kernel.org, kasong@tencent.com, 
 baohua@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, 
 axelrasmussen@google.com, yuanchu@google.com, weixugc@google.com, 
 baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-cxl@vger.kernel.org, sudaraja@quicinc.com, sukadev@quicinc.com, 
 pdaly@quicinc.com, obabatun@quicinc.com, djakov@kernel.org
In-Reply-To: <20261215113757.1239042-2-georgi.djakov@oss.qualcomm.com>
References: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
 <20261215113757.1239042-2-georgi.djakov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:56:55 -0500
Message-Id: <179744381594.1830275.737200575510357968.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-15 03:37 -0800, Georgi Djakov wrote:
> diff --git a/mm/migrate.c b/mm/migrate.c
> index ba7732389a84..64f515bcc00c 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c
> @@ -2336,9 +2336,35 @@ struct folio *alloc_migration_target(struct folio *src, unsigned long private)
>  		gfp_mask |= GFP_TRANSHUGE;
>  		order = folio_order(src);
>  	}
> -	zidx = folio_zonenum(src);
> -	if (is_highmem_idx(zidx) || zidx == ZONE_MOVABLE)
> -		gfp_mask |= __GFP_HIGHMEM;
> +
> +	if (mtc->zone_idx != MTC_NO_ZONE_CONSTRAINT) {
> +		/*
> +		 * The caller requested a specific destination zone ceiling.
> +		 * Reselect the gfp zone bits so that gfp_zone() yields that
> +		 * zone; the allocator still falls back to lower zones if the
> +		 * ceiling zone is full.
> +		 */
> +		gfp_mask &= ~GFP_ZONEMASK;
> +		if (mtc->zone_idx >= ZONE_MOVABLE)
> +			gfp_mask |= __GFP_HIGHMEM | __GFP_MOVABLE;
> +#ifdef CONFIG_HIGHMEM
> +		else if (mtc->zone_idx == ZONE_HIGHMEM)
> +			gfp_mask |= __GFP_HIGHMEM;
> +#endif
> +#ifdef CONFIG_ZONE_DMA32
> +		else if (mtc->zone_idx == ZONE_DMA32)
> +			gfp_mask |= __GFP_DMA32;
> +#endif
> +#ifdef CONFIG_ZONE_DMA
> +		else if (mtc->zone_idx == ZONE_DMA)
> +			gfp_mask |= __GFP_DMA;
> +#endif
> +		/* else: ZONE_NORMAL ceiling, no zone bits needed */
> +	} else {
> +		zidx = folio_zonenum(src);
> +		if (is_highmem_idx(zidx) || zidx == ZONE_MOVABLE)
> +			gfp_mask |= __GFP_HIGHMEM;
> +	}
>  
>  	return __folio_alloc(gfp_mask, order, nid, mtc->nmask);
>  }

Maybe i'm missing something, but i fail to see how this isn't solved by
the caller just passing these gfp flags directly in the mtc rather than
having the extra field which then just selects these gfp flags anyway.

If the issue is that core migration overrides certain values
unexpectedly, we should fix that shouldn't we?

-- 
Gregory Price (Meta) <gourry@gourry.net>
