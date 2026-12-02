Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183370;
	b=j+cUzBT/MSqh83XZenxzT+vcmVqWgbonmCyk0Ix8kjwGSj+jmG2R0/+3Ayf1ahqZw17U
	 CRveNZE7J/M2qWmf/FG97aDaotJYWBF+g2/BB9Mr0pv3gmpP/GdmOT0pZWAwAxFbsF41X
	 QF9R9sGZy/v/hdVZY+2Y3aP9iOGiVKLzkPfP4BA2g7k6yjjCXxWSSEPOo5kwC1gSd3GUc
	 JOEoXm/GArcjl9lHM7q5K7h7rDZeotrmgEC5BCLsxZtclmQWhu0X2xB2o2+AD/umit+uL
	 KwgmXJIFV17Lhvy+dGIEzM90aIRsisfSXwWk84AyWQTrF7Mzg/zwxbzj4WL6flpem2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
	b=ZUw7YrrM9nNEf5zNBYlhU+KTlp/eoj51HbVD7EQjlPw94onoIHO+xGSjbPmv6Cq2YtsL
	 vVi2yZsQTK/enZgMV0gIzv/DTOR3VXxKaqR9mc7W1pFXuWKEjv8wQtXKYmcCcvYq+ZBJc
	 0O7+ZgLEmF4a3MYHEMFzHaup1ZgoOM5NI1IHLvRQhnUjlDe2oxqXO1rd/+F5VBbNB6MVn
	 6jDmdy+xgJqJ+ZInl94XLbD00s9CqW+BVRqNEU3Kdy0IBRLy0owz/YhOpm4S/2WplzsZl
	 5OQywIYLBBK4iQO5kvr2pKazWzYjoJy/z3SA46gmb3KrGadIZsVwTgaSxJ1+FjxPkQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=XFif6ja4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89EB2606A329
	for <damon@lists.linux.dev>; Wed,  2 Dec 2026 03:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89EB2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=XFif6ja4
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cddac941ed1so5652627a12.2
        for <damon@lists.linux.dev>; Tue, 01 Dec 2026 19:49:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183370; cv=none;
        d=google.com; s=arc-20260327;
        b=T2VozCe2qlZqW7nlOZLb90HpyfeYiphaoV5XpEBDO86++XU0EpjiNQq5ihouZ8z4To
         SBSav7X/7oKEeR4UdPbyOeQEebRBm+AqYu50gEXMQsA5y0FRNF6GkvEvpUbK3b7Emoni
         OrR79EoiOAPCKX1rpFZwYYbXTkbsw2sJ7fgMBoKCyLGrmGBNPMTBoOpebxdJefH9Iez3
         R/0NaO+APbGssKIbxwGmPyAbks9UFSukMWDZnO/rBGr0YTGMWP0x0a+AYcqlCgM2V8kq
         mZRDE1BySUfQPqviHk1Yja2mYY9GWt5VwmncbJn2u93729ylWpuALdLEByYg+daTGZ8u
         iT8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        fh=cndZhTrzpO9xSp8+sekwlKdbnbVeH+GU2UWAkxtvjNU=;
        b=ab2bObW7YuqIpdZI8a107hSNpoJKJ6ZfJCL4GYZfP36QxCaGlw42EGLWU6B7LX1+5r
         Z4gaCEFObkwdn4hsv6LUOGkw6uQFKXstpN713lqx67/P1dqrwhUu+E3N3bm2K34IDEZN
         cuj42HQH1JofAIfuL5+liMj42d8mZpEn3L/HtcMpS7SnpTBtUOUMsEvSKrEyrg1rMDoW
         LvPL2pIRO0o3X82POmiwpdlFWV6XID8tICA9QKI+PpIYnM1A6T1vL56JQZNs7hdvQYWH
         o2Ti60fcYV8gjVCb1zwpeA3rGY4fh/CC8x43utF4UmTYuizi4RtgcC4wt0WDPYyEdUzw
         cV2A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796183370; x=1796788170; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        b=XFif6ja4ZDZbqSr0f2IqviwwrTlvW/vbBDXOzj15TgH4kJCIMqn3PkIWgJf4ezkZOs
         HTfGdn7xMKenvJl3DY8xkJF5xVN+f7ijKBwNnOAjYL/6EsxJRu36s51ny4vThKv9KRlr
         if2n+G9pq/cIGZGcrTtf+hKMvjeUN13aCLAhHLI/e/kaN1TbaxiJ/1zA2qSoZq0ckfSu
         3MXpvuuHyaoKwQ8ckxHyxx2R0rOvILC+S1KlxkhH7QF70ibne83WHRJdjYGU3oTvac4g
         H3TueMhsukzOzGgqk4mWRg6DI2rr0Hwu5HjMjw4zSLr8EZ5qY22eFH/SXA3KfZw9Hro6
         hLcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183370; x=1796788170;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        b=F8KoeQtORZA6NC3warYn9cQqCv3DoG0Lrv0kFVZovg/423G85BRFfvljmlA62pei36
         dSCjGS5mskW1BISKK5P2wh4Og2MLOlk30Ihehk+6WlobHTJ5Zw8M09IZVtDdT7X6V+3F
         Vn0mOfXirE2k/1c2SdRaW4jq48gBfrVLEXb7rt7Z2KEv9ZwRRvlx8AOGop3Mmp5eCy7R
         r+aHjffpcZCHdwitWGdlaiGj5DRvh5LJSxkjvtS/y4V//eQvivGd4QUQQpxkCF5IxPgm
         oqLNqU9vO/DNmiAvz9sWhULauXABLwmrOtnv1hRLKCYEm8mpz/YWXHVP/bHdNEl71+g3
         ppiQ==
X-Forwarded-Encrypted: i=1; AL+hErG4KRrwaTmZK21JVkkRI0GJ+nlKwtajMo7CA+OQ9WkSTqYY3kCUbQLuNdq3bIhU30Ena4LbMA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9F9og0qjA6VxIg+hetw7ewJq3gRSVNT1oS+F6ayIx2bYTg2uMX
	qEK+iRqfV2fTeH3tbtQvFZn/GRSYRwSoZN/2nkQvUlyYcnapvvVCRrGl1Htn3qn2j5TSq+4Ib7b
	/ksJvxyLIl46yVna+KqGAxavILpmw30YB2hzSpJA/
X-Gm-Gg: AZFdTZdMBU01RVOxfcmdKzqFyTUmkPcd2xOOMovgJB/+nyNAHkNXU8XZO+VSE7GiPL3
	HoAJM8kUB7WaZb5pRQwZWenMA9TMlbRppq2Js5raD/WklWlGhRLVhBiajlxEAGwLppg/m/RO52G
	qUdzgK7SjDklJ583mks3D65mlLaZ6nxf+js33aG1F6AlFUeK2RFjcBOADs00nZq0X8xeVsnaZKZ
	LPTr5OP2kKR9++U5IUVGb499Cqe4+Ljeg4f3oPmeRUJPe7hBwWb78vyD1Fxh7sJpb0JOhu10wMn
	VeCJ8Yqr6UywXDzOU6GfYjf3qwnaH6iYtekev7y5rPvKbY0hLgXQGXoF4BVyrCqc49XF0AE0VOw
	7Xm0oh6aPtBLMm0+lILw6U9TUznuEh48h8v0PvDSzNdZh5Z6jR7n35dBpYnLhHaUA+cTJ
X-Received: by 2002:a17:90b:1801:b0:3b0:9984:18c9 with SMTP id
 98e67ed59e1d1-3b41c8e16efmr37426913a91.11.1796183369704; Tue, 01 Dec 2026
 19:49:29 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261124-late-2026-vma-flags-v2-0-bf3fade93064@kernel.org> <20261124-late-2026-vma-flags-v2-8-bf3fade93064@kernel.org>
In-Reply-To: <20261124-late-2026-vma-flags-v2-8-bf3fade93064@kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 22:49:16 -0500
X-Gm-Features: Aa3M54rT2qnYy7emnbXES_ZTDWJYVOtMkgXZQVmc4-TDaeotIlxuH4o_hlxcR7w
Message-ID: <CAHC9VhRdwy2jBUMhBirO9PocVdD2Xm0d7fwUphxn1be4k5ESkw@mail.gmail.com>
Subject: Re: [PATCH v2 08/11] selinux: convert VMA flag tests to use vma_flags_t
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Pedro Falcato <pfalcato@suse.de>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Leon Romanovsky <leon@kernel.org>, 
	SJ Park <sj@kernel.org>, Rakie Kim <rakie.kim@sk.com>, David Rientjes <rientjes@google.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Oleg Nesterov <oleg@redhat.com>, John Johansen <john.johansen@canonical.com>, 
	Georgia Garcia <georgia.garcia@canonical.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, Mimi Zohar <zohar@linux.ibm.com>, 
	Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>, 
	Eric Snowberg <eric.snowberg@oracle.com>, Fan Wu <wufan@kernel.org>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, damon@lists.linux.dev, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	apparmor@lists.ubuntu.com, linux-security-module@vger.kernel.org, 
	linux-integrity@vger.kernel.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 12:11=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.=
org> wrote:
>
> Replace use of the legacy vm_flags_t flags with vma_flags_t values in the
> SELinux mmap backing file and mprotect LSM hooks.
>
> No functional change intended.
>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Acked-by: Paul Moore <paul@paul-moore.com>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> ---
>  security/selinux/hooks.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)

As it doesn't appear this has been picked up yet (?), I've gone ahead
and merged this patch into selinux/dev.  If you would prefer this to
go up via some other means let me know so I can drop it.

--=20
paul-moore.com
