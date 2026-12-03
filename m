Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796296463;
	b=tusOHh3lYLt2s9/eeKRbkuIcYLGjbhmyKDV47S4NoQw79WUxYusY3D6GcM2BWTufY7st
	 xywtzNhyf55sMn7n/+ICDF4i40S2ZA7rpEdyI088LSIL1CLcSKk+7CicFVkc12K/AWbXR
	 wgZTlgo8KgiNP+Olx0au008FOlZ6gGRKiP5aWB1P7k6mHzRbuMIHtuuRvdYNZosIig3Jl
	 yibQ9hkIGxafwARA8d4UxGMVnjgbALqmBtp2IjB7u4+pcGHj7SeeNilhVOFG/iKavrptV
	 puOPnkwPyMLEYDnCjQgl9SGNWSlE7l+46/XbqC6Irt8EhaZ13+51qCsOBrK3qT61qhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pB4pkVLQNWazZUYENLV4N0+ALA0YC3h7uHX1V0SvbqQ=;
	b=NoxNZ+PxucRtWvKCklTLoVC8RPTKnf13HbXdSNyN1nLZyZ4xtfdNfyFNhmBvx1TxA9VQ
	 V1LN2j4p1lUm5X3cTtUV8eBvET63YzNlF9VNUXaTLpobZ4Urn53lzdZSux0vC3prDlvKE
	 kIdNKUpQIDkL3/FUYNsIf4ncM1xeeqPyjvrVp11SHVAYc2sFaJjfaX4Tmb249xA5LaLo/
	 kzB4CPZqddSK2ebM+34GfN8WHwWzfFYfnmZzWnRbMdy8KOyGsmVghAShWVBsg4dLHUHrB
	 tiNisgwOJquZ5ZIR4mEQOFOWoJfF6ME6LFV4WJRT6eCGy4qAa8Gulq2ihsCqs2zxRJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJ2jofCw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F28606A322
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 11:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99F28606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJ2jofCw
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c50e26763a4so1472529966b.1
        for <damon@lists.linux.dev>; Thu, 03 Dec 2026 03:14:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796296461; cv=none;
        d=google.com; s=arc-20260327;
        b=GbAqvGqKeIwVWskwD2lWO4banIs+RUlcJQdKXv8t6EWV9cIAtczQSYIZO2y5oC5MZZ
         wVMqEXxVKk9zI4TNm+Lq8xaM4PRD333HOOzS3zy8Yubxy0GC1JUILpJNMfOUkG6vg6Qm
         1NR8GrJS6ogg8LEUzqCxF2ci0xrLgwhHZyL3kA2tX1V4KB9KaVExxwOofr6/KFh9+1fj
         epy4avJCx9YCOMI5Tt6Gy3owvwHWRNtMiOsx9x+63bcrUSTvmUfwa40+ur+BfLGAD6Yj
         ZWZM83EmJINFt2mM6og7sgIqZO5WgVATJq+3QMEWkGFqh1NSOPNdBhXHNZNQEh3/LZD8
         PiIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pB4pkVLQNWazZUYENLV4N0+ALA0YC3h7uHX1V0SvbqQ=;
        fh=3YjZHW80YhTK+F3fo3E0UNUSe96xjC+rbsB3rk1rTxc=;
        b=dGMo5j38NBWCopcq1UHCPYNJgyL5eb0YxMZgl/JWKx9NMJjk1anlJCU0Uv12Ypxwu/
         GiUiVQtyaG5Puy1ARJZY960pvCNQzUZ7skCbD9s2MrQKhYNXDym9U3OpOR82oPHb+Eea
         iBcwf7hbdhlhiCiZECIBMX5f3Ys8JBwpfS8j/xo4GkcPRaAKuIXyI0Z8P3b4alsX9mJi
         yolt7DF8bK0cXq7BkwkpIXGp0p2FjkQdzBKsTQV2A+ei2t4H9A5sgZOlKcE6s1CASZZd
         d423pA34wLk6v17l0cyqc8YYbA28ErKYkwCKD6hfs9cOD4DGwEKvudQRn47Nl4yEp3l/
         2rBg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296461; x=1796901261; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pB4pkVLQNWazZUYENLV4N0+ALA0YC3h7uHX1V0SvbqQ=;
        b=uJ2jofCw7lsSf2hjCozpxD3PHuognPJ8Vlvf+rKrKRca7kBkvi6pdQAKqodZZRbjE1
         PRQM1KpikLaFuvJwugjVWE39C6LWGQh1vfjABwuiWJqbkVAP3s7pgn4UnI7rHgH42kD/
         JPnlkxgXdHH49ttWwp67SeqZXB/GwC2x2snPTxbhXXOzNs4EsVr6gwPQfDVgUPG+YMw3
         LPBUuwUHFOUqoCRgis8wMHZ548GTCw01hokCBd32Pi2oCZeajjGZKtmSSnK9wuhkbKmC
         Oecv9DuirA1RcuPpnjnlwIe2gGkvIvazMnPuv2xYrfEOmaP53s35qzOlmQAwJZp8/kiO
         hh3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296461; x=1796901261;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pB4pkVLQNWazZUYENLV4N0+ALA0YC3h7uHX1V0SvbqQ=;
        b=v33jeLf7qQzK9AvGQLsT6h2wwlhGmuNAGdYbNeEez9sQq8N3VYKeL9+bmlJHVDuYC/
         qZpSvmjbVD4mb/hVfxHUVKnoGmlgwQ8kJmc3jCxolo8TjhPyU6ZEDL8xTSIjWGUCKNBG
         xRwE16alxdCMcMUO8TQXOqbKGZEuiNC9P/TqzmxiCaddxl5/rPZS4HoHMdrN+iYAHMz7
         BbhBeusz+sy4D1ASEj+boiTeQjuZg88C81FkNp3bTcs8vVMnXnaWRA0cdVnb5DNFs6L5
         RrZlkHo3L0Yv9/uuqTL65lHzUKz40RbiftWTIinPHGgKrwIxN4845He14Nh7xZ5WVg2V
         ORYA==
X-Forwarded-Encrypted: i=1; AL+hErG9xQkSOhAdU635m92A2FFA2K7pC8PqTEEHsSB4R69bpM3W++Et61YHT820n0vJC2kNDEv9/w==@lists.linux.dev
X-Gm-Message-State: APuU4Z92qHN3bs96dIxZlvzj5dBQclGx7l7RllkfIXw462UmLDimcrju
	A87mI3z+BSqUAGTuCyRjKMr7YUX4G/mB9qvWqybWh3YpEUMtZB5zODXEVd7CP6IFpCLsSn4LKt9
	UmTDbd696sX27J34Y5rwQqb9x74b0WbM=
X-Gm-Gg: AZFdTZcVni/wM4+Hk0nGpw2Ds5etHi7R/q5KxoG1uSY2HdVXgbrL+j480ncWEpPE2DW
	FPFMd3FNSLSaaKG6NKo7ZU2XswpNLoHy5Z3mJhDig9SW19UaAEv7Z93y7GzmXfg3wzcjDF0SDWk
	eC1AV47FrKAFpFZIMkrodchqy4m7bI0R6GE4C78lKLPD4g1M4vxQwaPsSwES8psySZ7oGdKIzOJ
	7z7XseEu/NtekNDDZ3cMM2CJHbBl4/2EIDW7wf8P036oCm4Vmi/CF8h8IV/Xnqupkw0yI2kO0Nh
	YiTS7iveanrb7NMa3ZN+kPBeyIJXo7jWnq5Ozd34ZQOtTEUFAisc1kEpBvmSOjDVn/wo7NMO7/A
	ZV/dx+XVuVLmyPU3mwQfkQTPiSfKsLmGv6VQBxcTnq0kOp9W1/UHUIJP8W3jqz+l6njgO1RugCQ
	O9xrVkxoluaZybn8Q4
X-Received: by 2002:a17:906:1310:b0:c31:8984:7fad with SMTP id
 a640c23a62f3a-c513a999e32mr2797200166b.15.1796296460704; Thu, 03 Dec 2026
 03:14:20 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
 <20261201192218.3cbb143406a2744a33e555ec@linux-foundation.org>
 <aw-9rUJdAUxHUOG1@KASONG-MC4> <20261202152744.180bf9f8e34d55a88868f3be@linux-foundation.org>
In-Reply-To: <20261202152744.180bf9f8e34d55a88868f3be@linux-foundation.org>
From: Kairui Song <ryncsn@gmail.com>
Date: Thu, 3 Dec 2026 19:13:43 +0800
X-Gm-Features: Aa3M54p6mwIvxokFplqCLjemEdrh93-ZTIUNgdrpvJhS0pOsJru28KQoXNDTboE
Message-ID: <CAMgjq7Deg+VT8SuGArC-BFF43E2_tKbrvsf=pbdaJBR3RAqp8Q@mail.gmail.com>
Subject: Re: [PATCH v7 00/19] mm/mglru: frequency guided promotion (MGLRU-FG)
 and flag cleanup
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, Johannes Weiner <hannes@cmpxchg.org>, 
	Muchun Song <muchun.song@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, 
	Baoquan He <baoquan.he@linux.dev>, Nico Pache <nico.pache@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, 
	Gregory Price <gourry@gourry.net>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
	SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, Yu Zhao <yuzhao@google.com>, 
	Vernon Yang <vernon2gm@gmail.com>, Zicheng Wang <wangzicheng@honor.com>, 
	Tal Zussman <tz2294@columbia.edu>, Xiang Liu <liuxiang.277@bytedance.com>, 
	Ehab Ababneh <ehab.ababneh@intel.com>, Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, 
	Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
	Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, linux-kernel@vger.kernel.org, 
	cgroups@vger.kernel.org, damon@lists.linux.dev, linux-doc@vger.kernel.org, 
	Ridong Chen <ridong.chen@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 7:27=E2=80=AFAM Andrew Morton <akpm@linux-foundation=
.org> wrote:
>
> On Thu, 3 Dec 2026 01:25:14 +0800 Kairui Song <ryncsn@gmail.com> wrote:
>
> > On Tue, Dec 01, 2026 at 07:22:18PM +0800, Andrew Morton wrote:
> > > On Wed, 02 Dec 2026 04:18:40 +0800 Kairui Song <kasong@tencent.com> w=
rote:
> > >
> > > > This series implements MGLRU-FG following the idea proposed at LSF/=
MM/BPF
> > > > this year [1], based on current mm-new. Depending on the workload, =
it
> > > > improves the performance or reduces IO by roughly 10% to over 50%,
> > > > fixes multiple long-standing issues with MGLRU metrics, and drops o=
ne
> > > > page flag.
> > > >
> > >
> > > I gave this a 2-hour workout on 64 vCPU QEMU.  Everything checks out.
> > > It might have found one thing:
> > >
> > > : The test gives a 128 MiB cgroup a 4 MiB file that it reads repeated=
ly
> > > : and a 512 MiB file whose reads force reclaim.  The 4 MiB file is th=
e
> > > : hotset: 1,024 pages we expect to survive the cold-file scans.
> > > :
> > > : With three hot-file reads per scan, the kernel before the series (A=
)
> > > : kept all 1,024 pages after warmup.  The 19-patch kernel (B) sometim=
es
> > > : evicted every one: in 6 of 10 cycles in one run and 3 of 10 in anot=
her.
> > > : Reading the hot file then took about 2.4-3.2 ms on B versus about 1=
.3
> > > : ms on A.  B also scanned more pages.
> > > :
> > > : The result depends on access rate: with one hot-file read per scan,=
 B
> > > : kept the pages and A mostly lost them.  So the series helped one
> > > : workload but regressed this more frequently read one.  The trace po=
ints
> > > : to hot pages being selected for eviction, but the run did not estab=
lish
> > > : a safe correction or isolate which of the 19 patches causes it.
> >
> > Ah I see, this is the typical hot cache pollution vs code cache
> > pollution issue. Here it's trying to fit 512MB + 4MB in a 128MB
> > cgroup, so clearly it won't fit and if the 512MB is the cold part,
> > it will turns the memcg LRU over about 4 times.
> >
> > Still TLDR (as LRU related things are always complex to explain):
> > It's a trade off and I consider it a good one, and the problem will
> > be fully covered by refault distance with no regression.
> >
> > I'm not sure how the agent actually conducted it, and maybe in the test
> > env LRU_REFS_WIDTH is shrunk?
>
> I asked.  I'm just playing middle-man here ;)
>
> : The test used the v7 patch's one-bit LRU_REFS_WIDTH.  It was not
> ; reduced further by the guest configuration.  The 512 MiB file was read
> : once per cycle, so I agree it became a repeatedly refaulted set rather
> : than a cold scan.
>
> >
> > See this table which I collected from my VM (30 rounds):
> >
> > setup    | 512M warm + 4M hot (3 reads)        | 64M hot (3 reads) -> 7=
2M hot (loop)
> > baseline | keeps the 4M (27/30)                | keeps 64M, FAILS to ca=
che 72M (fd)
> > FG       | LOSES 4M (14/30) try cache the 512M | keeps 64M, fully cache=
s 72M
> > FG+RD    | keeps the 4M (30/30)                | keeps 64M, fully cache=
s 72M
> >
> > The 64+72 column is to demostrate the stall-LRU problem: 64M is scanned
> > 3 times, then it loops on the 72M set. Mainline over protects the old
> > 64M set, so the new 72M only gets 64M cached and thrashes every scan
> > (cost ~473ms per scan).  FG demotes the old set and caches 72M fully
> > (only 5-7ms per scan now). The stall LRU issue is harder to handler
> > as it could get stuck there forever.
> >
> > Clearly for the 512M / 4M case we should not try cache the 512M part at
> > all since it won't fit anyway. To solve that properly we can use refaul=
t
> > distance, which is described in the cover letter (refault distance
> > can help the workingset shift go faster too in some case, in this
> > case is can help to prevent invalid shift). This RD code is also
> > what I posted previously:
> >
> > https://lore.kernel.org/linux-mm/avd5bI-b9y1nKWw5@KASONG-MC4/
> >
> > Also results on Maxim case here:
> > https://lore.kernel.org/linux-mm/CAMgjq7DDUHrHEXiGDnPn6+keL6VxWWMabAr-B=
RrNM_bwsKPZnQ@mail.gmail.com/
> >
> > With the above refault distance adaption, FG + RD behaves better
> > in all rounds.
>
> The tested v7 series doesn't contain RD, and the May RFC may differ
> from what I tested.  Once that's ready I can redo some testing if
> that's useful.
>
> > > And it proposed a little GUP speedup:
> > >
> >
> > This one looks good to me, thanks!
>
> Cool, please do whatever you like with it.
> (are you sure that function should be inlined?  It's pretty large, has
> several callsites).

Seems not that large? Just 10 LOC ignoring the kdoc and the sanity
check. But right, we'd better change the __always_inline to plain
inline: it has 4 callsites, and the compiler is free to not inline it
if it decides that's better.

> I had it prepare and test a userspace repro for the possible issue
> which it reported.  Hopefully useful.
>
>
> : I reran the attached C program using the attached guest shell script in
> : fresh x86-64 QEMU guests (64 vCPUs, two NUMA nodes, 16 GiB). A ended
> : before the 19 MGLRU-FG v7 patches; B ended after all 19. Both used the
> : same effective .config, with later queue patches excluded. Each run
> : used ext4 files, a 4 MiB hot file read three times per cycle, a
> : 512 MiB file read once per cycle, and a 128 MiB memory cgroup.
> :
> : The A/B/B/A runs each completed ten cycles. After the first cycle,
> : both A runs retained all 1,024 hot pages after every large-file scan.
> : B retained none after six scans in its first run and four in its
> : second. Mean hot-file read time over cycles 1-9 was 1.52/1.53 ms on
> : A and 2.48/2.13 ms on B. B scanned 1.75 million pages per run,
> : versus 1.28 million on A. There were no OOM events. The shell script
> : and C source hashes matched in every guest, and all guests shut down.
> :
> : The whole v7 series again loses the hot file in this workload. The
> : 512 MiB file is reread each cycle, so its pages repeatedly refault.
> : This comparison does not identify an individual patch responsible or
> : test the proposed refault-distance changes.
>
>
> #!/usr/bin/env bash
> # Run as root in a disposable guest. Keep mglru-fg-hotset.c alongside thi=
s
> # script, or pass the C file as its sole argument. Reboot between A/B run=
s.
> set -e
>
> src=3D${1:-mglru-fg-hotset.c}
> cg=3D/sys/fs/cgroup/mglru-hotset
>
> cc -O2 -Wall -Wextra -o mglru-hotset "$src"
> dd if=3D/dev/zero of=3D/root/hot bs=3D1M count=3D4 conv=3Dfdatasync statu=
s=3Dnone
> dd if=3D/dev/zero of=3D/root/cold bs=3D1M count=3D512 conv=3Dfdatasync st=
atus=3Dnone
> sync
> echo 3 > /proc/sys/vm/drop_caches
> echo 0x0007 > /sys/kernel/mm/lru_gen/enabled
> cat /sys/kernel/mm/lru_gen/enabled
> mkdir "$cg"
> test -e "$cg/memory.max"
> echo 134217728 > "$cg/memory.max"
> sh -c 'echo $$ > "$1/cgroup.procs"; exec "$2" "$3" "$4"' \
>     sh "$cg" ./mglru-hotset /root/hot /root/cold
> cat "$cg/memory.events"
> grep -E '^(workingset_refault_file|pgscan|pgsteal|file) ' "$cg/memory.sta=
t"
> rmdir "$cg"
>
>
> /*
>  * MGLRU-FG hot-file eviction reproducer
>  *
>  * Compare A (without the 19 MGLRU-FG v7 patches) with B (all 19 patches)=
.
>  * Use the same effective kernel configuration and a fresh boot for each
>  * run. The reported case used a 64-vCPU, two-node, 16-GiB x86-64 guest;
>  * the 128-MiB memory cgroup, not guest RAM, provides the pressure.
>  *
>  * The companion run-mglru-fg-hotset.sh script performs all guest setup,
>  * runs this program, prints the cgroup counters and removes what it
>  * created. Put both files in one directory; inside each guest run:
>  *
>  *   chmod +x run-mglru-fg-hotset.sh
>  *   ./run-mglru-fg-hotset.sh | tee /root/hotset-run.log
>  *
>  * Run once per fresh boot in A/B/B/A order. The script does not build or
>  * select a kernel; boot the chosen A or B kernel before invoking it.
>  * These are the script's guest operations, shown here for inspection.
>  * Run the commands below as root inside each disposable guest. Use a
>  * disk-backed filesystem with at least 516 MiB free for the input files;
>  * /root on an ext4 guest root works. Do not put the files on tmpfs. The
>  * guest needs 4096-byte pages, cgroup v2 with its memory controller, and
>  * CONFIG_LRU_GEN=3Dy. Prepare the files outside the constrained cgroup.
>  * CONFIG_LRU_GEN_ENABLED need not be set: enable MGLRU at runtime below.
>  * Check the guest before running: the commands below must print cgroup2f=
s,
>  * 4096, memory, and at least 516 MiB of available disk space, respective=
ly.
>  *
>  *   stat -fc %T /sys/fs/cgroup
>  *   getconf PAGESIZE
>  *   grep -w memory /sys/fs/cgroup/cgroup.controllers
>  *   df -BM /root
>  *
>  * The memory controller must be enabled for children of the root cgroup:
>  * after mkdir below, check that "$cg/memory.max" exists. If it does not,
>  * enable +memory in the parent's cgroup.subtree_control in a guest with
>  * a suitable cgroup hierarchy, then recreate the child and check again.
>  * Stop if any prerequisite fails; an unbounded run is not comparable.
>  *
>  *   cc -O2 -Wall -Wextra -o mglru-fg-hotset mglru-fg-hotset.c
>  *   dd if=3D/dev/zero of=3D/root/hot bs=3D1M count=3D4 \
>  *      conv=3Dfdatasync status=3Dnone
>  *   dd if=3D/dev/zero of=3D/root/cold bs=3D1M count=3D512 \
>  *      conv=3Dfdatasync status=3Dnone
>  *   sync
>  *   echo 3 > /proc/sys/vm/drop_caches
>  *   echo 0x0007 > /sys/kernel/mm/lru_gen/enabled
>  *   cat /sys/kernel/mm/lru_gen/enabled
>  *   cg=3D/sys/fs/cgroup/mglru-hotset
>  *   mkdir "$cg"
>  *   test -e "$cg/memory.max"
>  *   echo 134217728 > "$cg/memory.max"
>  *   sh -c 'echo $$ > "$1/cgroup.procs"; exec "$2" "$3" "$4"' \
>  *      sh "$cg" ./mglru-fg-hotset /root/hot /root/cold
>  *   cat "$cg/memory.events"
>  *   grep -E '^(workingset_refault_file|pgscan|pgsteal|file) ' \
>  *      "$cg/memory.stat"
>  *   rmdir "$cg"
>  *
>  * The drop_caches command discards the guest's page cache, including
>  * unrelated cached files: run it only in the disposable guest. Verify
>  * that lru_gen/enabled reads back as 0x0007 and memory.events shows no
>  * oom or oom_kill. Create a fresh cgroup for each run. Repeat with fresh
>  * boots in A/B/B/A order to see whether results vary between runs.
>  * Check that each run prints exactly ten cycle lines and exits with 0;
>  * retain its source checksum, boot ID, output and cgroup counters. A
>  * missing controller, OOM kill, or failed read invalidates that run.
>  *
>  * Each cycle reads every page of the 4-MiB file three times with pread,
>  * reads every page of the 512-MiB file once, and uses mincore on a
>  * never-touched mapping of the hot file to count its cached pages. There
>  * are ten cycles. The 512-MiB file is reread on each cycle: later scans
>  * refault pages from this file, so it is not a one-time cold scan.
>  *
>  * hot_resident reports the hot pages present immediately after that
>  * cycle's large-file scan, out of 1024 possible pages. hot_ms measures
>  * the three hot-file reads BEFORE the large-file scan in that cycle.
>  * Eviction reported at the end of cycle N can therefore slow the hot
>  * reads in cycle N+1. The observed A runs retained 1024/1024 after
>  * warmup; B sometimes retained 0/1024. Compare paired run counts and
>  * timings, not one cycle alone. mincore observes page-cache residency;
>  * this program does not measure refault distance or establish why the
>  * pages were selected for eviction.
>  */
> #define _GNU_SOURCE
> #include <errno.h>
> #include <fcntl.h>
> #include <stdint.h>
> #include <stdio.h>
> #include <stdlib.h>
> #include <sys/mman.h>
> #include <sys/stat.h>
> #include <time.h>
> #include <unistd.h>
>
> enum { PAGE_BYTES =3D 4096, HOT_BYTES =3D 4 * 1024 * 1024,
>        COLD_BYTES =3D 512 * 1024 * 1024, CYCLES =3D 10 };
>
> static double seconds(void)
> {
>         struct timespec ts;
>
>         if (clock_gettime(CLOCK_MONOTONIC, &ts)) {
>                 perror("clock_gettime");
>                 exit(1);
>         }
>         return ts.tv_sec + ts.tv_nsec / 1e9;
> }
>
> static void read_pages(int fd, size_t bytes, int passes)
> {
>         char buf[PAGE_BYTES];
>
>         for (int pass =3D 0; pass < passes; pass++) {
>                 for (size_t offset =3D 0; offset < bytes; offset +=3D siz=
eof(buf)) {
>                         ssize_t n =3D pread(fd, buf, sizeof(buf), (off_t)=
offset);
>
>                         if (n !=3D sizeof(buf)) {
>                                 if (n < 0)
>                                         perror("pread");
>                                 else
>                                         fprintf(stderr, "short pread at o=
ffset %zu\n", offset);
>                                 exit(1);
>                         }
>                 }
>         }
> }
>
> static int open_file(const char *path, off_t min_size)
> {
>         struct stat st;
>         int fd =3D open(path, O_RDONLY);
>
>         if (fd < 0 || fstat(fd, &st)) {
>                 perror(path);
>                 exit(1);
>         }
>         if (!S_ISREG(st.st_mode) || st.st_size < min_size) {
>                 fprintf(stderr, "%s must be a regular file of at least %l=
ld bytes\n",
>                         path, (long long)min_size);
>                 exit(1);
>         }
>         return fd;
> }
>
> int main(int argc, char **argv)
> {
>         unsigned char present[HOT_BYTES / PAGE_BYTES];
>         double start, hot_ms, cold_ms;
>         void *mapping;
>         int hot, cold;
>
>         if (argc !=3D 3) {
>                 fprintf(stderr, "usage: %s HOT_FILE COLD_FILE\n", argv[0]=
);
>                 return 2;
>         }
>         if (sysconf(_SC_PAGESIZE) !=3D PAGE_BYTES) {
>                 fprintf(stderr, "this test needs 4096-byte pages\n");
>                 return 2;
>         }
>         hot =3D open_file(argv[1], HOT_BYTES);
>         cold =3D open_file(argv[2], COLD_BYTES);
>         mapping =3D mmap(NULL, HOT_BYTES, PROT_READ, MAP_SHARED, hot, 0);
>         if (mapping =3D=3D MAP_FAILED) {
>                 perror("mmap");
>                 return 1;
>         }
>         for (int cycle =3D 0; cycle < CYCLES; cycle++) {
>                 size_t resident =3D 0;
>
>                 start =3D seconds();
>                 read_pages(hot, HOT_BYTES, 3);
>                 hot_ms =3D (seconds() - start) * 1000;
>                 start =3D seconds();
>                 read_pages(cold, COLD_BYTES, 1);
>                 cold_ms =3D (seconds() - start) * 1000;
>                 if (mincore(mapping, HOT_BYTES, present)) {
>                         perror("mincore");
>                         return 1;
>                 }
>                 for (size_t i =3D 0; i < sizeof(present); i++)
>                         resident +=3D !!(present[i] & 1);
>                 printf("cycle=3D%d hot_ms=3D%.2f cold_ms=3D%.2f "
>                        "hot_resident=3D%zu/1024\n",
>                        cycle, hot_ms, cold_ms, resident);
>                 fflush(stdout);
>         }
>         munmap(mapping, HOT_BYTES);
>         close(cold);
>         close(hot);
>         return 0;
> }

Thanks, that's a neat reproducer. I tested the refault distance idea
with it, using the version I posted previously for Maxim's case:

  baseline: loses the hot set in 1/10 cycles
  FG:       loses the hot set in 4/10 cycles
  FG + RD:  never loses the hot set

Worth noting FG is just a bit too aggressive on workingset shift
here: the "cold" part is actually "warm" because of the shadow entries,
its pages are refaulted, not freshly accessed. So they get promoted.
With a genuinely cold scan (a fresh file every cycle by dropping shadow),
no LRU variant loses the hot set. And baseline suffers the LRU stall
issue.

I'll keep this covered too in the follow-ups.
