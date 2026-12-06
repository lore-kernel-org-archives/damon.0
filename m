Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796527211;
	b=dmwAVkXOMASOFkQIr7romOYVRUJ5+uc/1gz6tybDIfEIYfLX+84Oi2PXBSha3dBu7ARR
	 M51Z5c2iGl/4XWMf52GuZs9oGoDn6aV+Xohj1ZrqMy5Hkdmi8xR7/FG+r07Hw41rKIJ/7
	 IsOfxtpdHWYUjlcsUKl5XPrEFdXATJbxscBhKkPeNDpDbU30JmbGzKrOhDcvqZ3bMipc/
	 l1qh0TFz0jRiPfSXI9/zvsZP3yHTj4oJjpdj2Kd4HmnMIxr87qv0y/prSmAEt8d4O1JVC
	 rfDaWz3zxq2FQgkyFHPRPZnqbTXs4kpzmcHkmE/9LQ7EH2dhecKqRe3EPJ02VzWgKIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796527211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=NVSZlZ8gidL6PLiJa/Ku9Yby+gp5B0RkIl+tXohyPzs=;
	b=tmCKsLbh8M91MV/hEEdK4H1+UDsCpqYFEbvez0ZhypEoVVe57C7LMZaM/1MM2JbAqRiV
	 Kfzy5esVfhyfQfmXkzGfAoCrzmT3buKX02K4uQ71ciWpD1fSdDIIKZYBWuI8nY2/PL55j
	 tJQGc4blNKN7rXsuD4IPHAPFlHjUUcCvrWEgLUR2n0DhGu3IJOEN5uW83nNhGDMShLjG9
	 /eZQRSLA/d1h8wLeLjnHs4qay+5Hsetv0j3Wufs1LmfZEI+3BRTM5JhrmiPoPefMoD+/+
	 o6Ow/c4RQNDVuJC0+M731B/2tJt9dBdaq4SrMnf+tBo7IYDH8eMj4MCgVbx1QnBxujg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="M8SBoj/f";
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8747D606A33B
	for <damon@lists.linux.dev>; Sun,  6 Dec 2026 03:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8747D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=M8SBoj/f
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b6fc6923f7so6968507b3.3
        for <damon@lists.linux.dev>; Sat, 05 Dec 2026 19:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796527210; x=1797132010; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NVSZlZ8gidL6PLiJa/Ku9Yby+gp5B0RkIl+tXohyPzs=;
        b=M8SBoj/fkUqMFbu5z6GRccFylMP1kLRP5PusQfXBNnJAR2Eo8z3o8GNLFxlszR3CLM
         q5CjCJ0j0TUgXV6Bx/2xFxpFtyhuTeZCcdh5D7nKiw/stL4/t7ZOzFpnu946jvkKm5rg
         sd7t41HW6Gkth4iS4JstV5K8EDXM54UttpOxM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796527210; x=1797132010;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NVSZlZ8gidL6PLiJa/Ku9Yby+gp5B0RkIl+tXohyPzs=;
        b=1sOISRH2UHJHx8oi2JY+hocyW2iGuHX5o56IhEC5ClUddmlNBhbUZZBs+eDeyqawM5
         fELcX00nt20HFBDGL9unRLrMS1MlhOfHvqPoutAFfo7n3f1/lvu2dS9ew+IclOIy1CMj
         ffaz4RIPKYLNj4WzMBNiMse3LwRm1T9H7aDNO/q76vm+bjYEoaYfNTMYgdkgwnCIv036
         ZOVrzAbam9s1WDNcvME6PtLfnfK8nOS9hDPLnEQcfArGgEnWtFSvgvAX3tQosjXaW5B+
         3vvlRxCPnizTxx1XfepDvsfVB46qt8wmBubsciD/34J1LAC9G5NcIYaCRBWtMg3HifCh
         asJw==
X-Forwarded-Encrypted: i=1; AL+hErGWGO8TDo0ZrJm+aMmhqPU7LsaPzsWx3lIobLdmcBdYOQBFEC13maKmMox1cEWW+PAmQd909Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uEr6FfAdfbZrRROAKZ4XyoC/GC1/lA220IJwpdoFbprnTQT7YM6
	V4GCujhckC2EWzcZZwqmuUYgeZnE0XHjvgf6a+P7hQY6rj4DFmHdLQqGab+IVpheND8=
X-Gm-Gg: AZFdTZesoXCF4yYc13T7pThr2Z8NVmIq1VjtlSNmEmrRxQjGzOySWcuB4mgXy/HcL7t
	AujwmmZ40d2mBR9y5ONVgOJ1wlPB/1EYxGJL+isL6kIwXUXYBvYDCSeNlYP2EIc7Xm73AJJhr4N
	Ov4plI5FJkl0miFyF7DpLJl3kASfpLqdYt1U/Yjr5TY26dkhMp7KArWJfpVs0HQkORcQ0c3kfs6
	K1l4nTl58jiNK8ekJZUhuO/gKEUrUf6ZMQCNyOBgRcQYhE3k2VBqM8JTQArfOIywZYf161v87dm
	2datrN1393EByR73rpA+P6DUZqJHUsCbCrcYoQKMixfRhk/drzVpkX4Ejp1cT8jJpoZInjtt7SC
	/SCX3VPXiKEv81T7V1EXdQdPNFs0T4Rly3e/N/2umM2n+U5FghGlycyIepAZgDrQKkxBigPh6bq
	zxeiYb7w66ei/NPFjkV8YEv/MQzG5KsEnau60DnqG4YfZH6euwR9KB0q+EJm3oqxxZe+r/JKIsM
	/1gEekRvRPEkddFXdXWHDJbfd7/Z1TCgIkY2RKHz3F/SefhvOEtfCJkNlP6XQJHeyORBuQpNXLN
	q0aGjGYZc3rutgmzuMkUelFkNFXSHjS+k84UC6PyKEVpp6iLAXQLZBQAMKYKGRhpfimXic0/Lzi
	GkurgJzu9Cuw2ChqU9VUbgCFe7F3d+LlvsId2RObz9meFi9vnNHgLzyGaKOAYXiEfTrkOkSe+kz
	9xii52Ow6DcbVXBjZhobzKdgwmulkKcSc5ikllFFFE9y6FJojYgZwmOomAgJRMN/S0qFE9oXh4+
	KoLVea/8gUvnVEfCf1O2cU=
X-Received: by 2002:a05:690c:2612:b0:8b5:6e9:217a with SMTP id 00721157ae682-8b660d4fb59mr34435887b3.31.1796527210575;
        Sat, 05 Dec 2026 19:20:10 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6f9873297sm10395807b3.41.2026.12.05.19.20.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:20:09 -0800 (PST)
Date: Sat, 05 Dec 2026 19:20:06 -0800
From: Chris Down <chris@chrisdown.name>
To: Joanne Koong <joannelkoong@gmail.com>
Cc: akpm@linux-foundation.org, david@kernel.org, yosry@kernel.org,
	mkoutny@suse.com, shakeel.butt@linux.dev, hannes@cmpxchg.org,
	mhocko@kernel.org, roman.gushchin@linux.dev, muchun.song@linux.dev,
	nphamcs@gmail.com, chengming.zhou@linux.dev, sj@kernel.org, ljs@kernel.org,
	linux-mm@kvack.org, cgroups@vger.kernel.org, damon@lists.linux.dev
Subject: Re: [PATCH v3 3/4] mm: workingset: skip the root memcg flush in
	workingset_test_recent()
In-Reply-To: <CAJnrk1Y+QpbFhA7NZQYu_enEa9d_dp5ySL=oegeEn4SkkGE_HQ@mail.gmail.com>
References: <20261114002822.1043378-1-joannelkoong@gmail.com>
	<20261114002822.1043378-4-joannelkoong@gmail.com>
	<avvhF41RlOQSYFq6@chrisdown.name>
	<CAJnrk1Y+QpbFhA7NZQYu_enEa9d_dp5ySL=oegeEn4SkkGE_HQ@mail.gmail.com>
Message-ID: <axTUZhf4OQp9Q5uY@chrisdown.name>
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Joanne,

Joanne Koong writes:
>Thanks for reviewing and testing this series. When I was updating v2
>-> v3, I tested out what adding the helper looks like, but found it a
>bit overkill. It adds two new api wrappers (one for ratelimited
>flushes for workingset, and one for non-ratelimited flushes for
>damon), each of which has only one callsite.
>
>Maybe it would be clearest to add a comment directly at the callsites
>and above lruvec_use_node_stat() to document the dependency? I'm happy
>to add this in, or if you and Michal prefer the helper still, I'm
>happy to add the helper APIs.

Fair enough, two wrappers with one caller each is more than this needs,
so comments are fine with me.

The comment above lruvec_use_node_stat() is the one that matters most,
since that's where someone removing a stat from the list will be
looking. If it names workingset_test_recent() and
damos_get_node_memcg_used_bp() as callers that skip the root flush
because of the list, that should be enough. At the call sites, it would
help to point at lruvec_use_node_stat() rather than lruvec_page_state(),
and to say that anything read after the skip has to be on that list.

My Reviewed-by and Tested-by still apply with the comments added. Enjoy
your time off!

Chris
