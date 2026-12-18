Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572922;
	b=Nvf26qDdVaPvv1Qa1DtpFtdZ94e0dTwys+gjbKviNRc+FagsRE98NW7wG0HkU4NAbCaj
	 t9oVolUyC+JMRnAbPIv1FzrPR9DvB66chtePKdAydzIoGS3t/LbWBirNL2RuL4GzTWNHR
	 B8fc179JzHYddKfv5ivYW29+49s4Y8hbQLyLAWqc7tMY4hXr1kiKQeFKVVP8wKzh3HVz6
	 yldV4RL2HdZxtqHpLMBIlSnIM5rEXomJkXr6SHm3emkF44PK34cuFArV1MEyhUqWXnJiE
	 NaBf+oD3vulTovDqytLpCdamGd5NTkBKoq38ciADTbCzv6eAXWLYeSxrXgzeL1+iaRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572922;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qvSISy0x6QThfKxaaWAEjzb3enmfXFYhL3hY+wU5KiY=;
	b=Ej3U8Smd6Sk6p992IXusiDIrtEfzSeb+DKNFWYoJHIRe61HUZGrWb1e2U7+k6zzhaGcd
	 mx1LjyptcKi9GMLcG8dWdBJyNlAK6x425NKPuBfuRNXaO+SVL/qJFd0/4QMzTP3piPMD7
	 5zC9qadNuc5cymAiaMjx7ALBnar0IAax/znVpi7kum6oVRIYwG+akliC10O9K2WSlHg4z
	 PHqL6X/mp95pNaP8p4Hl84ViPhK14A22gUMZYSOALZY1JBhnByyQLb+KuRfkqTp2M5beo
	 4oUzpIUuyPSmBvvYB8NFwJu0EtDwFFbEHj1sUSXzQBiaxF9UwFk1JUFlU/LfYtWStRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WKnB/JJW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A723606A32C;
	Fri, 18 Dec 2026 05:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WKnB/JJW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4F0C1F000D9;
	Fri, 18 Dec 2026 05:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797572922;
	bh=qvSISy0x6QThfKxaaWAEjzb3enmfXFYhL3hY+wU5KiY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WKnB/JJW2xa58dDcWoZiHriHN1lpwe8RWhmHuZyzabJTsvZtD1GfioxLtZaPlth6e
	 nzLtXcBUjXuBXmiokz5OpAiMWQmgEtDCf4dN1yUeqe122oW+CWxFuT4pFfX/ZObSwa
	 jz6LQmc8hPzss1kNzk7oLT+Es/Cixb0Sx/RUvIaHh7DpFb7AEnO4wzXJoyhDRleAs6
	 AjsGgXG9LzBeFxW2bUlORzqXwiUNs0zRqE31j2zHloJw2VQo2Yewq8rxqcuZrNCfqt
	 ovfbLr2J1a/XDqxvkAac0g3EdnOryNypcHenM7ngwp+Cte1LY7sBFe5BGlE2tqS3ND
	 LEFRzgdWlL3XA==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	dave@stgolabs.net,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	gourry@gourry.net,
	rientjes@google.com,
	weixugc@google.com,
	corbet@lwn.net,
	bijan311@gmail.com,
	ajayjoshi@micron.com,
	honggyu.kim@sk.com,
	yunjeong.mun@sk.com,
	akinobu.mita@gmail.com,
	lianux.mm@gmail.com,
	kunwu.chan@gmail.com,
	jic23@kernel.org
Subject: Re: [RFC PATCH v5 0/6] mm/damon: PMU-agnostic hardware-sampled producer
Date: Thu, 17 Dec 2026 21:48:24 -0800
Message-ID: <20261218054825.184609-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217210002.42911-1-ravis.opensrc@gmail.com>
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

On Thu, 17 Dec 2026 12:59:56 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> This RFC lets DAMON consume hardware-sampled physical memory accesses
> via DAMON's report queue and probe interface to drive physical-address
> DAMOS schemes.  Following v4 [1] and SeongJae Park's suggestion to

Please update the name.

> prototype alongside milestone 2 [6], it rebases onto the global report
> queue and reports/producers/ [3] on sj/damon/next.  Patches 3, 5, and 6
> build on Akinobu Mita's perf probe proposal [2].  Patch 1 fixes a
> lock-free publication race in damon_submit_report() and
> damon_report_exist() so timestamps follow publication order, readers
> start on completed slots, and slot fields are snapshotted inside the
> seqcount retry loop.

Thank you for continuing this.  I will skip detailed review at the moment,
since this is still an RFC and the report system can still able to be changed
_a lot_ until the milestone 2 completion.  I'd rather focus on completing the
mileston 2 for now.

> 
> Questions for reviewers: what blocks this from moving from RFC to
> PATCH and merging to mm-new?

In my humble perspective, the midlestone 2 completion is one of the clear
blockers.

> - Does reports/producers/<N>/ align with the direction for hardware
>   perf samplers in DAMON (overflow producers now, Perf-AUX later)?

Yes, I believe so.  That's the direction I'm aiming for, and gonna confirm with
milestone 2.  Because I skipped detailed review of each patch, I didn't check
the detailed interface, though.  Also still many things are up in the air until
the milestone 2 completion.  So cannot surely say something for now.  Hopefully
more things will be clearer by the time of the milestone 2 completion.

> - Is any ABI naming or shape change needed before this freezes?

Again, I didn't review this series in detail, and therefore I don't really
understand the interface for now.  Adding a patch for usage.rst update would be
useful for faster high level review of the interface.

But in the high level, I'd suggest not freezing anything before the milestone 2
is completed.

[...]
> Reference sysfs configuration (working mode):
> 
>   D=/sys/kernel/mm/damon/admin/reports/producers/0
>   echo hw_sample > $D/report_type
>   echo 1 > $D/perf_event/type
>   echo 5 > $D/perf_event/config
>   echo 1009 > $D/perf_event/sample_period
>   echo 1 > $D/perf_event/sample_phys_addr
>   echo on > $D/producer_state

I think the overall direction of this interface makes sense.

I'd prefer more human readable values for type and config file inputs.  I'd
like sample_period file to self-explain the unit by its name.  I'm not very
sure what sample_phys_addr file is for, with only this snippet.

> 
> QEMU 2-NUMA run, reference implementation/test harness [7]:
> 
>   Sample source              DAMON consumes        Action
>   -------------------------  --------------------  ----------------------
>   PERF_COUNT_SW_PAGE_        hw_sample reports,    Hot pages migrate to
>   FAULTS_MIN (perf PA)       probe_hits_wsum       near node per
>                              filter                node_eligible_mem_bp
>                                                    target; cold retained
>   Wrong filter_producer_id   Reports ignored       Zero migration
> 
> Bare-metal hardware PMU runs and live CPU hotplug remain pending.
> 
> Once the shape is frozen, we will share references for automatic
> tiering built on this producer.

Looking forward to that.  I will try to prioritize milestone 2 completion.


Thanks,
SJ

[...]
