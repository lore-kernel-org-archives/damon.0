Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797477366;
	b=xgPKmYaGscpmnhhlDVGayGW38EMW+H+fkeUAC7C8bxwL1OpYDJ6eQESSA9onTUTMsZw7
	 lTVLIvu013wh3gUANVyR7Hk0eUV7AEZHURDiuKR8DaQmmn7XgSmG22ym9f1HqmbWpSXGP
	 poz1F5rsoSEDxrHukjx9WVYh4vSEyzNeGzAMu8jo08iFuN/d1Pz8mM/O2sqt6L/lNavYk
	 jAg1pNgbeUUU1eNM2trCtNNBFY5kSFQqhbEZ5nlDr81dArMbiwtrbcizOcTSXyRML0osi
	 icvmiw8l2rs8v8bKcBo79ET7W/3szGficvVBkFw/v35He6vjN1d7VU7SnUko/3X9mvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=g3iBdeVHJEuO81bXKcQuAwOJItGq/TeydH3qhIgV5FE=;
	b=tEoHjvbBmj4xUcH5bwfK/hLOkleh5Hhdc6UqS3kNnK2/zvpQzqASvhIfM1QZTy4gP2r9
	 NorGou71u7/bPJpSpnyMlZz/w5VBMpNCsiNbp/SetsVBD3twmwRsrgKwmB00DE8X5Ggl2
	 M7zxa5hcQLxZnM1qgsWyLYsSamNg/P3UP2KuoGjjUHpq3KAzLa1hrDU1jHRKPj9FCPfji
	 Xv1U8bbrHevNvzqYAmjm15WxJFf7ZkU0axH5JpBJazO8ZNm7xUh8YFxEtrs/Cych94TNn
	 Y0Z7vsUqxL0H/sWD2vrmkYT+vYtEqy/lTpT0BcQoDNH0inBT2F/GNz3u30tPxWYIeNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOsSkKBg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D01B606A31D
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 03:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D01B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOsSkKBg
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c7f70dd51aso332562a12.3
        for <damon@lists.linux.dev>; Wed, 16 Dec 2026 19:16:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797477365; cv=none;
        d=google.com; s=arc-20260327;
        b=k4WB6hqwEDla+tZVh+AAaoslfiERqeyMfoHEMR8xJWIMv8MJ6j10MC+Nvhf+b4INuJ
         uNv+iDXDqfId8vdPgcNQBBy3aG1iSQcIGznEHejFAiUfKVBcDKj2RHWN9xMySzhCBeMJ
         DbKlqUp2/vHCykyh4xViyyCP8/zep4K2x4OybotgdqTcQTrFJVAnA1RF21TNTQ7Ounlx
         SCWxl7rmVbBwyMB23p+2Ju2mDRhKKWXclOTyq5b/JhpXMKJmmk9r4eO4Sw3gLBianqDl
         f9Dkg9+zGIvKDt/YBaekJWwR6GuAmbVfU3prmQEj2nLkiiJJkbTHB5Ls5rUfSs3P3uYq
         3Wdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=g3iBdeVHJEuO81bXKcQuAwOJItGq/TeydH3qhIgV5FE=;
        fh=Ha+XcKH0Uz035fpi/RUvqAQOpjYiZjCJJULIFravZGk=;
        b=cBRNaWspp0L4eQB9QrCcHQFkjZopMXEu1BpfZatnGkSEUU3at/I5oecLbqM//tlzCZ
         1qzKH7c8I4OWd3ItQLhGFshyXjnU9SHfTevz32v9t8OzAOm8gPBEAn2BdcQlMB9OhezZ
         nAv0+ejpsczMih6OgyUy7i7YaPyMGo27Y3qfJiQt8zBiFXgBUEOnkTsi4th+zQtOqHqn
         BnEc/qOQBOnwWnN1C6GB+BwX/vLPehl80ablfqUZ7Eb7mQH2OiQrSFZYBqT4V5tCm38Z
         wxDF27zsjMOd7uB6NGOkyucLS3L+OBD0jAMAPxvFg23U8LqUx2matA7GPjzkuVLqZJxi
         MXig==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797477365; x=1798082165; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g3iBdeVHJEuO81bXKcQuAwOJItGq/TeydH3qhIgV5FE=;
        b=SOsSkKBg+l/hfhJTKXV/TkkiAnccqNc18wmVlVQQX3s5Js/wj8KMzW/jQahPvz/Ci/
         ElfRL4HonTXkaZn9LH5yVAKemHKPRjhRohr/H83w+0uXOOiffwCMQKF5IRK9p3bC5oKz
         wqAp8FbstKnbKfW6zFXcg1sEH8OS0mf0L4283QBwoufXKoQBBrxjfSmwj5raEkG2qk7p
         qBUM97ZF9AagxPzFySO6HD4csr+JkH3Ls4i7qNb/OOxrGKJ4j3a+81iVZK/4JoSv9TCc
         KJS1ulwoMoto4nvjO1wnsWQQHFqTizkxnlpLOf2LfXDseuML2jm/DvzJPLZUS3R2i1T4
         EfYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477365; x=1798082165;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g3iBdeVHJEuO81bXKcQuAwOJItGq/TeydH3qhIgV5FE=;
        b=U6RKX29Y5If8leis1T6pDCb0wnpwu/qVEt6Uu/LLbTgUnFJE5RiFF6Nsg37Vyo1K1a
         jOuEOV24P+QRWhpr+JWlm6BZC2X1eZ678eqFCfG+HvbNepng2teFONKtUw5maqDxoV72
         zat9y9pK3ym/EVKq7xJ2MhMwPjvCpPjk0PmPGY5GXFjntq+ZXXlZHqCCzINJO8/ni9QL
         XbD1iXgphvQTZfT6NSy3yhdz7JNE+KId+kndIHU7L4XBcf3WLjUwW8U0qQljO8603SUM
         5vVfQCZIdG2XRLqYHaeBZZn2um/f574mkbCFDIoss32m8Sy17PRFiKI52B2eSYbb7J54
         waWQ==
X-Forwarded-Encrypted: i=1; AL+hErGQHgPilXDuB5kAZxQYo410aezdkeB7GbDdZkm68fnMh/0EVm8IvZ6Qjpa+x97A+/v/ly0VpQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGGVwqi4r4vADjF7n6Xb1n/BhxmjNc+IoDgkWWqK7CzQcphHoBv
	Cz7JgAnQFOwvnThJBlAY/KcnP3u56P7Y/tD3xdSOqkK12ReTtJN4gN6CIIoFD6IUuWD6R5t6anz
	ogKpJob1uNL2ZI1fa3F0oDlcwxM9VGA0=
X-Gm-Gg: AZFdTZdweSwoycgXIlxdWByMNEsfVNjUXXBmL+qUbsk4kag3OH4Zn798Bz/6FvmSJzw
	QcPQnN6Jr/23Smz3ZpmS4tlTef27VuVjtGGsUE2PYNCfjFbKAOjNw2206iTpxRXdKn4ct8DIEcu
	zm+izi+4IYDfCLV+XD4A/xmW52g0ATUjjdS53rwcrT3LwSS0NEzVzxGPxYya+LU7jpa8MYBEquo
	jjE+dQt7zDvFSDc0Wvhz4+oOKUDzj/K1hbDBwF5CUamULxJ9H3Fg8NtFjqOq1NOvP56n6fDRznX
	AV8Sfo/5JiET2PUp0yRWDxZhj4zlB3Nut4XqSig+LD4bTcVVYrFbFvzH3lVOaOskig2BrNHXMUR
	8G6ubZAGgDdnOZMBMIK8OPM02veJSl+ulA6JemRi7Mb2qjyaUxtn4DJDpFYEIFkGoJyrMZjUyo6
	ACKWZZ
X-Received: by 2002:a05:6402:450b:b0:6bd:78a:2f21 with SMTP id
 4fb4d7f45d1cf-6cb34d8fcb2mr293340a12.8.1797477364571; Wed, 16 Dec 2026
 19:16:04 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: samera liu <liusamera@gmail.com>
Date: Thu, 17 Dec 2026 11:15:52 +0800
X-Gm-Features: Aa3M54oivVu1hYjRgqe9Uw3NsSuKOE_JaQPgihCfSA_ozlcO5xgX_Wd1tO73PWs
Message-ID: <CAPPqa9=kRy7uJhAeMC+3G23nPgEfaf1+Fr4xEip=fh0bQffhUA@mail.gmail.com>
Subject: [BUG] sched/numa: GPF in task_numa_group after disabling memory tiering
To: david@kernel.org, peterz@infradead.org
Cc: mgorman@suse.de, ying.huang@linux.alibaba.com, sj@kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, damon@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi,

We hit a general protection fault in task_numa_group() on an x86-64 KVM
host running a vendor kernel based on Linux 6.6. We had changed
kernel.numa_balancing from 3 to 1 while two DAMOS migrate_hot schemes
targeting DRAM nodes 0 and 1 from CXL node 2 remained enabled. This
kernel includes a downstream implementation of DAMOS migration.

Selected lines from the oops follow. Timestamps are omitted.

    general protection fault, probably for non-canonical address
    0xf4a60000f1ae: 0000 [#1] SMP NOPTI
    CPU: 24 PID: 348683 Comm: CPU 2/KVM Kdump: loaded
    Tainted: G           OE
    6.6.0-145.1.24.161.sfc.7.0.3.0068.sf6.x86_64 #27
    RIP: 0010:task_numa_group+0x50/0x2b0
    Code: ... 48 8b 80 08 0a 00 00 <33> 98 20 0a 00 00 81 e3 ff 00 00 00 ...
    RAX: 0000f4a60000e78e RBX: 00000000001454bc
    RSI: 00000000001454bc RBP: 0000000000001454
    Call Trace:
     <TASK>
     task_numa_fault+0x1de/0x310
     do_numa_page+0x2ad/0x490
     __handle_mm_fault+0x2ec/0x810
     handle_mm_fault+0x1ae/0x350
     __get_user_pages+0x16c/0x500
     get_user_pages_unlocked+0xe0/0x330
     hva_to_pfn_slow+0x64/0x140 [kvm]
     hva_to_pfn+0x87/0x2a0 [kvm]
     __kvm_faultin_pfn+0x79/0x2a0 [kvm]
     kvm_faultin_pfn+0x24/0x1b0 [kvm]
     kvm_tdp_page_fault+0x11e/0x180 [kvm]
     kvm_mmu_page_fault+0x24f/0x300 [kvm]
     vcpu_enter_guest.constprop.0+0x723/0xdd0 [kvm]
     ? kvm_apic_local_deliver+0x73/0xb0 [kvm]
     vcpu_run+0x6b/0x3c0 [kvm]
     kvm_arch_vcpu_ioctl_run+0xd8/0x3c0 [kvm]
     kvm_vcpu_ioctl+0x21e/0x640 [kvm]
     __se_sys_ioctl+0x88/0xc0
     do_syscall_64+0x55/0x100
     entry_SYSCALL_64_after_hwframe+0x78/0xe2

The faulting instruction at +0x50 is xor 0xa20(%rax),%ebx. The read
address, RAX + 0xa20 = 0xf4a60000f1ae, matches the reported address.
This is consistent with the PID check after loading cpu_rq(cpu)->curr.

Using the cpupid layout from the crash analysis, (0x1454bc >> 8) &
0x1fff gives 0x1454 (5204). This matches RBP, the index used in the
preceding lookup. CPU 24 was executing the code.

Could a slow-tier access timestamp survive a move to a top-tier node
after the mode change?

A review of mainline at db76e4b3b62c shows how this might happen.

  - folio_migrate_flags() in mm/migrate.c resets cpupid on a tier
    crossing only if NUMA_BALANCING_MEMORY_TIERING is still set at
    migration time.

  - DAMOS can call migrate_pages() independently of
    should_numa_migrate_memory(). A slow-tier folio could therefore move
    before normal NUMA balancing replaces its timestamp.

  - task_numa_fault() in kernel/sched/fair.c only checks cpupid_valid()
    for a non-top-tier mem_node. A later hint fault on DRAM could pass
    the stale value to task_numa_group().

We have no per-folio trace linking the faulting page to DAMOS and have
not confirmed mem_node at the fault. The migration sequence above is a
hypothesis. We have not reproduced the crash on an unmodified upstream
kernel or tested an upstream fix.

Would it make sense to clear cpupid on slow-to-fast migrations even when
tiering is currently off? Is there another path that should already
invalidate the timestamp before the scheduler uses it?

A related discussion about the cpupid check is at

https://lore.kernel.org/lkml/20260320092251.1290207-1-donettom@linux.ibm.com/

OpenAI Codex assisted with the source comparison and drafting this
report.

Thanks!
