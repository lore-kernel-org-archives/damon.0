Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209334;
	b=LfvHxm0MTGSz5ATAzqcmDFQK9g5rgaPgGHHRCBFCMN+Ce1QaQDk3I72kmkEkjFNz52bD
	 J/L6vYuV0hloeh+OZsGm+u1JNR24LZcQpZi2yhHaTHRTEqi0e8A0gYc+9Vl+LHTYj/5A3
	 wLR6bW5QCDNqzuKEgFI6zlsltsrXUbYUAFRsG5v7FTMRS7XwCAowSdt5ejV3PYu6FM48H
	 msrci3Sq1VIwYyAZH3Lmq0V/48p4zq7J55iIgRtYBGnEAE8JNni0q2SKzwkdh45jkmuBF
	 oDgpaPkew5sJjntId/q1UMu1u+mY9DYaGSL5NUw9ybcMcazjjRDShfR+c8hqqrKyg8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209334;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GNSYAG4HEO7Q2psFLIEXatrPMJUzIwLtgewq1lI3x6Q=;
	b=KH8VwG2krAQKWNggE5D8edF6sbV2nJ5gLVeGiNZ8NdphNGcbHPnINd2/7pX0L1JiqUMY
	 7Bsg43TgIPVxpuodCAIoHpiOMKwC0Esa/tRJhNWShO1IVBUv0ZZUH5I2IOo0kGRo9WONa
	 IOQuCtH12fg6jx837DK5/QHJYtS4kHi3aJuosXjS9hvgQRHXOR7ro0TH81HOKNc5a8Rdp
	 xdzttZm2xh50BiuHSyom0vWxYEAwkdue0JuYUmF6jMe6iOPAxPffk1/26ig+WljkUnV7q
	 DzhVmUsZfC1kda2c3Ain3mp7YOjH9kP1bnFbByN0d8NCgZknuTzq5w/F9oCQOkBxG9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oK+Bhps8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 451FC606A31A;
	Wed,  2 Dec 2026 11:02:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oK+Bhps8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D26F71F00919;
	Wed,  2 Dec 2026 11:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796209333;
	bh=GNSYAG4HEO7Q2psFLIEXatrPMJUzIwLtgewq1lI3x6Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oK+Bhps8N28HY3+9/kzZ6tIwXLbtyJIX9fQFobK/9IE4PVslFk5WaLBJqjVMGkrmn
	 jJP6xoWAq0WTCyVrq98buSDEKiaeeWo6Q5rhHtoIWW0ak0elBZYu11bJt/b+QLOfHA
	 QnJBx2X0xamRnSWNCyIYacaDAe2i4lZM73Wk1y3+VEx6HhTwoOwt38bUz+Xx2EanPE
	 OsrYmvb1cMC9D72LaeSKiakMLcch3ICyfkJC3HGRgTUvqYY8qJTKqHKCnyKKuQR6wf
	 X+DYPnzJJeTbSVqep7syBdHgX8JqYN8VCvVJ4z+BgZs9TzF+avQ9G43NI2+PmV0yy0
	 aUsxO3wnJ3mMw==
Date: Wed, 2 Dec 2026 12:01:52 +0100
From: Christian Brauner <brauner@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>, 
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Pedro Falcato <pfalcato@suse.de>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Leon Romanovsky <leon@kernel.org>, SJ Park <sj@kernel.org>, 
	Rakie Kim <rakie.kim@sk.com>, David Rientjes <rientjes@google.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	John Johansen <john.johansen@canonical.com>, Georgia Garcia <georgia.garcia@canonical.com>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, Mimi Zohar <zohar@linux.ibm.com>, 
	Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>, 
	Eric Snowberg <eric.snowberg@oracle.com>, Fan Wu <wufan@kernel.org>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, Ondrej =?utf-8?B?TW9zbsOhxI1law==?= <omosnacek@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org, 
	damon@lists.linux.dev, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, apparmor@lists.ubuntu.com, linux-security-module@vger.kernel.org, 
	linux-integrity@vger.kernel.org, selinux@vger.kernel.org
Subject: Re: [PATCH v2 05/11] fs/coredump: convert vma_dump_size() to use
 vma_flags_t
Message-ID: <20261202-buche-abtropfen-uhrwerk-c21869630581@brauner>
References: <20261124-late-2026-vma-flags-v2-0-bf3fade93064@kernel.org>
 <20261124-late-2026-vma-flags-v2-5-bf3fade93064@kernel.org>
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261124-late-2026-vma-flags-v2-5-bf3fade93064@kernel.org>

On Tue, Nov 24, 2026 at 05:07:57PM +0000, Lorenzo Stoakes (ARM) wrote:
> Replace use of the legacy vm_flags_t flags with vma_flags_t values when
> determining how much of a VMA to dump.
> 
> The flags copied into struct core_vma_metadata remain legacy flags as they
> are consumed by the binfmt handlers.
> 
> No functional change intended.
> 
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> ---

Reviewed-by: Christian Brauner <brauner@kernel.org>
