Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347486;
	b=NRkZLM07hpCCkxaBxspG0NIqjWJOp7saC0368W5vAnI8+jndBdam47CNSViPuj+KI08a
	 veU0x3XZEiolP1jBgp7hO3Apl0deXCqJAMYpLuTBRXw2FS9Uc9ZGUxVt3UCFhvCz7KRgZ
	 3wGIPXnhdoXidJmZWBlCxeOWdVQ1wdpHepKzgMaCC3d6fTTuEwrQwXgItKr51uK+w39E1
	 7EZdlyCP0lwvpy2LRhnl6byecLIg6FoN4xXc+snP2dG13FFjYHN0kP+kmpgfKVoXQloBK
	 ES44M5uXh40xtagaJq7dLTrjvSC79f7P5uAE0ntaOSonfce0oV67ukQX0TaY1DFMF5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=x+sOwGigx3vJK8Wvht7PePX6DpIpkI+kKH3tDWKXWwU=;
	b=5ECSPXuOlj6MIQhsSCsjENjKUsbmpobkDAqL+f+h4XeRDEUYrIkOaueMgmJo8BJNlEwA
	 0pnVGjCzbR5Y+6c899pbYJZtrJXVmJIQ3C+WLAUviMMyDFrw8wMmHvAao5LY++CdakDj2
	 lp8TMgMcon/nLYedFD5ADCsgXhk2ZMV8VezqsvwzP2585htB2I1p+ArC3q7A/e76pLWdV
	 oex8n7B5L2GjUS4rWXrzuj2p/h59cvP8JV92nOeKvCWQ95u3YQVUXCEQawDW5cXKj34CS
	 RcbHk4hopBgJR6BSp+oEsK63PjVfwPimqRkDRoj+Hx/wAnJFgawW3Bqa085JNHh60DQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqwVyavC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE76E606A321
	for <damon@lists.linux.dev>; Tue, 15 Dec 2026 15:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE76E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqwVyavC
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67bee1f693bso649933d50.1
        for <damon@lists.linux.dev>; Tue, 15 Dec 2026 07:11:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347485; cv=none;
        d=google.com; s=arc-20260327;
        b=qEcbJkXrZwaZRkxXPTdUzyh84UQinxhRIH9Au0msT5q71iRXJ62CG4Vku7OA9kLgQc
         D8RbmnqA0ZzwPjMwsNbg1z+KCzCJKDan3vD9UbMzbkLKIJnEAVWPoKoOInRNUCYIRUn0
         CAlvbBbUHIqooqqX1e6RyTXFxcPZmo307GhaowuhRxeXaLDL6s8K3RiaETA8+gIUR9aw
         l9UYC/j7XZ+glwpt+M/biyvGi4p8pC6T7hu/PXtk385IT7Ysgd63yY68ERsF5Bxn+AQi
         6gVbeewUmJ28YgjS0mb+HFQtQ7vAHvZ9vsMFhzrRG5w6MDkWEBlzX0XbKzXRGqN9BL6q
         VRwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=x+sOwGigx3vJK8Wvht7PePX6DpIpkI+kKH3tDWKXWwU=;
        fh=HYZQ3S5Mm2vCftgd7Atqp0USCfz4oRwbXTTx5u0DNIE=;
        b=CqyV/LEJJBcJLQ20EdEJ6dtCOF8M3axvVFLf7khuxXtsRjeQ4xMhtIEROY1MduIUPr
         pTIwQC0FfFOwEpCEFD80CCspAZqkd5CFPfrWojbLfl1Wc5DhfNKpIysGcBuJ1ZdXD3EQ
         yuXAVn7cmrb6CAVizLCKRJ/BlGGiZA/KLcsq3g73eWFZOS5l8aa8TwLYhx3q4YD0bo1r
         CEQ6DV2j3mlXQ/8VLwtrFkC/dMzMOWAHF4XX6/4dB9OXuTlewWnY1uYeGVjLTImRFJKy
         9pv0vj3c9IJkioAMQY6nAqg+7E1ZwZukP8vSrguHZEUtuTAaBhnJH8uchXJKISUpJGrQ
         BrHw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797347485; x=1797952285; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x+sOwGigx3vJK8Wvht7PePX6DpIpkI+kKH3tDWKXWwU=;
        b=WqwVyavCPoDHIcO13S64yQj9vDJs70c7uLsEtnyEwMQe02M9XmzYb1E5wK7f0/pd6t
         n55QuT+zOKdsTmIJzcuGhuMefAUeWWxeJqXaBJGWdLS7j1nwnjmRFSAswFSynCLai+Wi
         6aR9Am2UU2IWl9JqY8fNrzP7Dt1eFUGCsy8OYpzSGvBw05AGGsTo1JOBxJJ0usTjevn3
         3jCXQJ/mxORIzTTgi3OH6rY3Qw0TsmdH0RLz1WquFvUhE4dVh0hqF5XlR1b9NHb02lPj
         5bG2lXEaO1Ey7rVgsG2HlNWP1Wx9rL+F/eYfgxpWUgUkBquvG1btqmYKDbY4+C3fSjAO
         jeGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347485; x=1797952285;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x+sOwGigx3vJK8Wvht7PePX6DpIpkI+kKH3tDWKXWwU=;
        b=mssA1/U/3ApvayFZuvr2sLawDVEGvZ8NaGSf68d/ac+P+p3bzLA9vuR5iu01LV+Otk
         Y7kgPdaOIYlQfflWp2k7jx9tQtVyKbTLbNx0j15w2o8K52knMpEjRIlXkwdw6mAEFvvG
         I7+UPwwMlZyh5O9YV5v3zBVYH3y8pigLHN8lLQ0B4XKqq67LuOYzbhe1ZxPzIg130jR4
         hRAUUIpOioXcihyYWLbxrCw+AiS9gPStc3iuznVeUH6RoMnyZZO72+tJOu9eYpe2WPzU
         Y3lPioEAHkPEH+1MnxvLfsSYRgwSXj6o7+xCfFAZ4k55Q3epArPbUYp0IeZE6EeIimiW
         X3hw==
X-Forwarded-Encrypted: i=1; AL+hErHDfCj+hC2zyFrqxBORoxhKmW+kWcPAulrMadHF7EH5qsYDn/dh8xQIb707dX3knkzJi6xTbw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG4s59gerzj480vrWDZNGSzEcuWFf+CFz7SKdvmQctjElY3UFy9
	DD8Hx2hSHR89tRo4wDqsIqqHWkQVzjYcRy7hEPnlT4jPP87Mh5dz8Rcl6ga870VSzPKglcIzfZi
	R0SPRpv94ROuY1dJttCGOTHHdUDhFe4I=
X-Gm-Gg: AZFdTZd+ZY0Rxy8CwHckyJdEeuiZDmpJhifjduNtdjhdlphBeoYwE1CnwJqRdyQMuaz
	1YBZ3MnZ7WVRWM/kktV3A2ErBK94b64uEjvc4e4a6tjcNz9zRctP8U2Wq/QiPqoK4HAZCbjT8rq
	P7o6kTkMVKP2Te1zySA4ie0PIsjJWqbqSlpwrzw7mHq72mQPn+ACGsuzYx9DJ1LFp6IvY4sXGBW
	sZJQJLCslVPy8Ecp4atyIBRO2QJUNSPjwgNw9QQ7j7PlH8Nutx0wn9/VgBnuRdy/3/ambwX97Ra
	jSSPizXC8hLScfUYRTTYmuoNJgRVmDVpAHXCYg6hejgpevmcLykiPMoLFw6RC5PJ8NK4srI22vn
	Zxai5tqG9VeR+5xTgSJj/V3kjhxdcMeUZCQ==
X-Received: by 2002:a05:690e:1202:b0:679:9e0b:dc48 with SMTP id
 956f58d0204a3-68093de3518mr1316741d50.102.1797347484511; Tue, 15 Dec 2026
 07:11:24 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
In-Reply-To: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
From: Jin Jo <jinjooo0321@gmail.com>
Date: Wed, 16 Dec 2026 00:11:13 +0900
X-Gm-Features: Aa3M54qldcl-ta08nJnA46qCqWd9fqbAsMl9thY2oKiLtubBjLWN7sXN85PoXo0
Message-ID: <CAJBmuSge1pyBKs1xBDC6Fz-u6tacw=sPJG2fck6y69uGXhsgAQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm/damon: migrate pages to a specific zone within
 a node
To: georgi.djakov@oss.qualcomm.com
Cc: sj@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev, 
	linux-mm@kvack.org, david@kernel.org, jgg@ziepe.ca, jhubbard@nvidia.com, 
	peterx@redhat.com, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, 
	mhocko@suse.com, tatashin@kernel.org, pratyush@kernel.org, 
	linmiaohe@huawei.com, nao.horiguchi@gmail.com, osalvador@suse.de, 
	gourry@gourry.net, ziy@nvidia.com, joshua.hahnjy@gmail.com, rakie.kim@sk.com, 
	ying.huang@linux.alibaba.com, matthew.brost@intel.com, byungchul@sk.com, 
	apopple@nvidia.com, hannes@cmpxchg.org, surenb@google.com, 
	brendan.jackman@linux.dev, harry@kernel.org, kasong@tencent.com, 
	baohua@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, 
	axelrasmussen@google.com, yuanchu@google.com, weixugc@google.com, 
	baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, 
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-cxl@vger.kernel.org, sudaraja@quicinc.com, sukadev@quicinc.com, 
	pdaly@quicinc.com, obabatun@quicinc.com, djakov@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Georgi,

> Figure out if "ceiling" the right exposed semantic, or should it be an
> exact target that fails rather than falls back

I think an exact target would be more appropriate for the
ZONE_NORMAL -> ZONE_MOVABLE use case. If allocation falls back to
ZONE_NORMAL and the migration succeeds, we incur the cost of copying
the folio within the same zone. With an exact target, if allocation
in ZONE_MOVABLE fails, the folio stays in place and no copy is needed.

Is there a DAMOS use case where falling back to a zone below
target_zone would be useful?

Thanks,
Jin Jo
