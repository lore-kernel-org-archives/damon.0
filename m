Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868834;
	b=qpsCSfxGJ5+6w7Yq8e+mGuNzzhXi78PaKTqWvn2zA6t36cdGNrPDjD/NBv9P4DUQOQc+
	 PcM+Gx/uLElywCQ6S8F2dPCrcfLpeieq/U77vyTnd6C+3F2TiB2NCPng+71MvTKuCnw5t
	 ECpWZ+YuYo/wtk7VpqJU9DkOj+XMDfBSl5A9ya+DXZhETXOwDnhABViJGx8StJv1O8nmu
	 UPHFWeT90ZzDlxsRgYWC499RhJ9ma+mmSRzaHROhPdBZevqAJ7R632mj+rnDBjRBxsGDZ
	 21/PluaR9xfVkznTNSwvLhNcoqRJ4Io0Xdblk2UBgSiQrMHMMdyMTEvQkIGn4eBmiyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868834;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WLxznVP6tA3p6iRW8fs4dlCaKYjjQvTZ0679n9JZhmI=;
	b=zCFNcPnP5bRdw/8kgXp6gDo1JuLY6X+NSdtanB6m3aniXjjcK6XWp78RHZjNCMq7Bok/
	 RECsSpMzS48dobrhOBZVg8dJ2ufHN7lnVLyA6JHjuNGI+je6Ecm59+pb815CkZqbMf4Zv
	 3U+MKT0eKeEfLFO2e7fu9XgJuhpW0uG3A+VYm4z/7R1ZkAk6XifCpjy6fMBFWq+sIpIlC
	 g/Y6Yu4gwdEbLyq7LMDxZEghD6HkG2ETfFdCQ3G1T3gSGXKUX3KuU+68SkV9z1BXRmJBA
	 9G3pJxRRph+YJdsgqD5su4kHV5BgIzG2bE1HrOLF7XeMFLIyDp+KX7JSMpwYW0iJ2FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PhhD5v5c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DA3606A31A
	for <damon@lists.linux.dev>; Thu, 10 Dec 2026 02:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PhhD5v5c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 617C61F00936;
	Thu, 10 Dec 2026 02:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796868833;
	bh=WLxznVP6tA3p6iRW8fs4dlCaKYjjQvTZ0679n9JZhmI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PhhD5v5c/zD1KCmi1IITlP4v69bEP6JjBSbXUazMucQ2o5dHwWGJtdnm2J3TiSR3S
	 q7qzm4lHQxmqih9tl7wBjnRU+iFipWjxRAKXZpfzIa/9nIW/ze6WZd1wAV8QmmGRTg
	 GGjqYDaOW7enXOXaJRVF3+rUBKRW9EeZoG/+XWSjPp7SpNeg9YZz9v/fPTt6POxoN/
	 LK8piMbHBtsTzfuC5ZkivsYalJUVZ1iHgPRp15QUyFsKqdXS+wSiGolAzrdFc41+iA
	 mXsdx213DnUOUnsBt92itAvdRUOifbKs7PjD9/0fDQTmGUO4hKbqwcf3h+WhAb3sBu
	 0Kjr2cN9HtBrA==
From: SJ Park <sj@kernel.org>
To: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Krishna Iyer <kiyer@crusoe.ai>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: mm/damon: CPU TLB hides THP accesses (damon-tests THP 'always' case)
Date: Wed,  9 Dec 2026 18:13:40 -0800
Message-ID: <20261210021341.94285-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209192616.314864-1-bxrrosbusiness@gmail.com>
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

Hi Guilherme,

On Wed,  9 Dec 2026 19:25:45 +0000 Guilherme Pinto Barros <bxrrosbusiness@gmail.com> wrote:

> Hi SJ,
> 
> On the hugetlb series you asked what the real impact of the TLB issue
> is [1], and the 'aging_flush' half was deferred until there is more
> data [2].  You also mentioned that similar reports mostly came from
> small test workloads on large systems.  What I measured on an ordinary
> laptop is such a case too, but with THP "small" means up to ~1 GiB
> here.
> 
> TL;DR: the THP 'always' case of damon-tests' masim-record.sh (disabled
> in 93dd611) gets 0 MB where ~10 MB is expected, because the hot
> translations stay in the CPU TLB and the accessed bit is not set
> again.  A one-line change that flushes the CPU TLB for THP brings it
> back to ~12.7 MB, inside the test's range.  On this machine up to
> ~1 GiB of hot THP memory looks idle to DAMON this way (with 4 KiB
> pages, somewhere between 4 and 16 MiB).  aging_flush only flushes
> secondary MMU TLBs [3], so as far as I can read the code it would not
> change this.
[...]
> How much hot memory can hide in the TLB
> =======================================
> 
> On bare metal, a test program keeps writing one byte in every 4 KiB
> page of N MiB in a loop, pinned to a P-core (one pass over 1 GiB takes
> ~4 ms).  DAMON vaddr monitors it via sysfs with sample 100 ms, aggr
> 2 s and min 1000 regions, so the right answer is 20/20 everywhere.
> Size-weighted average nr_accesses:
> 
>     size      4 KiB pages    THP
>     1 MiB     0/20
>     4 MiB     0/20
>     16 MiB    18/20
>     64 MiB    19/20
>     1 GiB     19/20          0/20
>     2 GiB                    18/20
>     4 GiB                    17/20
>     8 GiB                    18/20
[...]

Thank you for sharing these details!

> 
> 
> Questions
> =========
> 
> SJ, is this what 93dd611 means by "On some systems, enabling THP makes
> the error rate of masim test too big"?

Yes, this is the reason why I disabled THP while running the test.

> I get 0 MB both on bare metal
> and in the VM, so a wider range would not help.

But DAMON show some access after the program access >=2GiB memory?

> If the tlb_flush
> preparation action you suggested in [1] happens, maybe the THP case
> could come back as a test for it.

Yes, I believe that [1] could be one of the ways to make the test more
stabilized.

Nonetheless, the user_report [2] might also be able to be used to make the test
stable.  That is, we can modify the access generator program to submit
user_report.  And setup testing DAMON to use report_made type probe filter.

I'm planning to try both when I get some time later.

[1] https://lore.kernel.org/20260830180411.103772-1-sj@kernel.org
[2] https://patch.msgid.link/20261124153636.91854-21-sj@kernel.org


Thanks,
SJ

[...]
