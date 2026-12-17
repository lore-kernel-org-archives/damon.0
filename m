Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484205;
	b=W2SS7GgHk/23ljwzV67lpKgaSFv+dAodVjiLX7WuG23QTc4PGjJtg9aqJickscvASLDn
	 6lF5988vJpP6/AaZvvD1fa/Gh5MUb5tn0hjfg/hOtQJYek9WrhYxgIlz12Dr8hbHdgOKt
	 lBtgZvOUmZLERD8rowRlpUH5L/bnlYBsvnZgQeP3vhLgfNT89T2tMC5nt9iSkN+sMAknp
	 xybEfoGtuqd8CSi2mVp/rt7qzySZtT/sv3X//eC2730uIDLOVJVaQ4ivs3RLPIoxG0o99
	 lOEZULmWuDsXbcf/FRWMmrcW2jrJmsxhyDORnsQRf0U89K6YWQkGjBqJEoGMAaIwWpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484205;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kNLTQV1+BrAn6KBzoSH35G87/M/WtMYOhhnC/aRFEpA=;
	b=AiuiKah59tEq5Q0xd+AuDVCOR8pqI0mf1GM0ypkOfCa7MrdROU17KDnC1dL7wG0gm5Uq
	 82M2HDe8oofTS+hGeysOkUYWcjtMHu/E44M++8DkxHcMTcrMBysOg+rdV2vrnwYMI9YUa
	 bLXikfQ2LANxHtn3mZvWG9j3VKvsTt6bw+c9gLSDx0CcIe61TZR9EOLA3/vHuMBT/fO9X
	 G1P//ZHuOribW1tn8ptqtUkqo4TQVFpneGbd9tqrcqf5wAkDDLuHh0NkZ9tvMb34J78pZ
	 A1KKdTzWGWJm31gcqe7oVYvMFyhdO/RSRk6KIJTEZBSDESVcymo6dXJ3FICdo+DvQVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mvJSqLnG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86AB606A31D;
	Thu, 17 Dec 2026 05:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mvJSqLnG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 680431F00936;
	Thu, 17 Dec 2026 05:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797484205;
	bh=kNLTQV1+BrAn6KBzoSH35G87/M/WtMYOhhnC/aRFEpA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mvJSqLnGuduMqYhPelCdMETaNbjofEQsMXSDDwb1kIY8YEU5qjpDo2ByeYcjWUime
	 mDCrUdj9eUDsNF/ZWayBbRUG+aTc2GcMhJMIDph6HLXtMGT5KlequNonBkEefXt+3d
	 frmE26/ccaA/iUHKP7j0trn0Qw2+9HhL2lehE/4vc/0NU1X7MIV5SUanf+bX0Q+oxB
	 QPvmYYWJf3dGksx7v0oagBD3cAFUGmBYNQEyDVgQ+qfDvw+kTkYz8pZPKwuFay+54p
	 S1cftgU0PbRbD5vvoRpq9gph+ylj3wxZm81FSgW0LYmPC+1BIQVsoaDjWI4Y3CO9u6
	 Ms98lUSeKDCWQ==
From: SJ Park <sj@kernel.org>
To: samera liu <liusamera@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	david@kernel.org,
	peterz@infradead.org,
	mgorman@suse.de,
	ying.huang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	damon@lists.linux.dev
Subject: Re: [BUG] sched/numa: GPF in task_numa_group after disabling memory tiering
Date: Wed, 16 Dec 2026 21:09:47 -0800
Message-ID: <20261217050948.160703-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CAPPqa9=kRy7uJhAeMC+3G23nPgEfaf1+Fr4xEip=fh0bQffhUA@mail.gmail.com>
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

On Thu, 17 Dec 2026 11:15:52 +0800 samera liu <liusamera@gmail.com> wrote:

> Hi,
> 
> We hit a general protection fault in task_numa_group() on an x86-64 KVM
> host running a vendor kernel based on Linux 6.6. We had changed
> kernel.numa_balancing from 3 to 1 while two DAMOS migrate_hot schemes
> targeting DRAM nodes 0 and 1 from CXL node 2 remained enabled. This
> kernel includes a downstream implementation of DAMOS migration.
[...]
>   - DAMOS can call migrate_pages() independently of
>     should_numa_migrate_memory(). A slow-tier folio could therefore move
>     before normal NUMA balancing replaces its timestamp.

I'm not sure how the downstream implementation of DAMOS migration is made.
But, it sounds like according to the theory, the issue can happen with not only
DAMOS but also any should_numa_migrate_memory()-independent migrate_pages()
callers.  For example, move_pages() syscall.  Am I correctly understanding the
theory?

[...]
> We have no per-folio trace linking the faulting page to DAMOS and have
> not confirmed mem_node at the fault. The migration sequence above is a
> hypothesis. We have not reproduced the crash on an unmodified upstream
> kernel or tested an upstream fix.

If my above guess is not incorrect, I think trying to reproduce the issue with
otheer migrate_pages() callers such as move_pages() syscall could help proving
the theory.


Thanks,
SJ

[...]
