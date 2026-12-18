Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561638;
	b=Sp3Twoo/TIGZEYdgObnmBaVhY7EkDjfVjwyMM2sBTzIiAJzVMnjXewJ/gu6b2Sr7oTkf
	 p7BO7sKjGp9ufLShYs21OLvHhIn0vf2ltO9UtpD1wc5J3ahOEDFJA5TnAuPK4MOsqypHa
	 vhtj1tRYNfW+K/9XM8H5RkdSDAfTkHh+ANiqX0sCiT5eaB7v+Wibid5ptO+5BbULszcRt
	 OCaKj5bs5EN3vWE8/fRm1ZUnggSxuUvUkvQqDevRnfxusW2Rkqlj1bCEisbbyoe/ht2Fz
	 qIeH9ltNJl0Ik7mkwzw+x70RZZjdi+w2NHowpqgNj9PkFKBXjp6byofo8j6ADYZtw7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561638;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CkGt+YSv73G5uOcdKXTFFNEWnzZZLairjPmbbf2n3jE=;
	b=rvgBQMtlO/8q8fb9HFNSpAl4ED4rMg997ALNcmeE9eMIYT/xUlTNzDi3YsMHjtKXHd4o
	 g/zT78MIrA0mxBuZjGD4Dd2aJdR9f6eA4AP+ZGsW9i3l0kRYoEGqKKUzbRKcEUc8w48Gt
	 PuD3t5/fL/jqpfeezr1Tsege6agXVhfcUReHE/QKe0SrfoWPhH+F7Lfhl3Tcg5sMQLejv
	 IS+DREDsygm1bAUGf/QSql/c/7a02SiNjAXHUwuu9I4cG9V9iPv4LWGI4KAWCSGUj8rhm
	 idfrIcZTA9pxiZGIugX/sil7+dkac9p7DpRpMycI1svXcFXpczA3uWLVoEmd97VyXiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ViNaAk1E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBBE9606A334;
	Fri, 18 Dec 2026 02:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ViNaAk1E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62A6A1F000D9;
	Fri, 18 Dec 2026 02:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797561638;
	bh=CkGt+YSv73G5uOcdKXTFFNEWnzZZLairjPmbbf2n3jE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ViNaAk1EAFxraLsfUxyqGr49pBL5FlQuhpMb+U3RWuIMlop0HQxc+IohvSqiJULxu
	 HWlWkCGvmV0vo5kVgfdq1wHBhq9t+/82lSEYH8TW9EjMObHhq5UbygAuaAR4632zny
	 5zUclJuOq8Xagf+vhFhjiErHKHJmFHHIaA5q7WB+RF6kQ0tt1Xr44cF02YbqCZIA0p
	 zGEY+9CXjBenMev/nymYG30+5hM+EBpDSH7vTD0991KqMauG/n3cHZFMZ04GI32GU9
	 jWXNFFZ8OAvuS3e6lueqmZMmUWVSUtOmiexfk7+6FlX9kiAtZTT9WT2rRAZX3fakgx
	 SvMVADNLbInVg==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 0/4] mm/damon: harden report queue validation, accounting, and tests
Date: Thu, 17 Dec 2026 18:40:31 -0800
Message-ID: <20261218024031.183307-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217205845.42772-1-ravis.opensrc@gmail.com>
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

On Thu, 17 Dec 2026 12:58:41 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> DAMON's global report queue currently has three gaps: busy submission
> rejections (-EBUSY) are invisible from user space, empty or inverted
> address ranges are accepted, and there is no KUnit coverage for report
> submission or queue behavior.
> 
> - Patch 1 counts -EBUSY submissions and exposes them owner-read-only
>   (0400) at /sys/kernel/mm/damon/admin/reports/nr_dropped with ABI,
>   usage docs, and sysfs selftest coverage.
> - Patch 2 rejects reports with end <= start with -EINVAL before
>   timestamping or locking (without incrementing nr_dropped) and updates
>   tools/testing/selftests/damon/sysfs.sh for empty, inverted, and valid
>   ranges.
> - Patch 3 is a preparatory refactor for patch 4.  Submission and
>   lookup currently hard-code the global damon_report_queue, so tests
>   of ordering, wraparound, or busy accounting would disturb active
>   producers.  Extract static damon_report_queue_submit() and
>   damon_report_queue_exist() helpers taking an explicit
>   struct damon_report_queue *queue argument, so KUnit can pass a
>   private queue instance.  damon_submit_report() and
>   damon_report_exist() remain wrappers passing &damon_report_queue,
>   so production behavior is unchanged.
> - Patch 4 adds KUnit tests for public range rejection and private-queue
>   timestamp cutoffs, ring-wrap replacement, and -EBUSY drop accounting.

Thank you for these patches!

I'm not very sure if we need patches 1 and 2, though.  Meanwhile, I like the
added test coverages from patches 3 and 4.  I left a few detailed comments for
all patches.


Thanks,
SJ

[...]
