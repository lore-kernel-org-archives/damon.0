Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506593;
	b=wO6eEpiKLcCRZphncJOFYXZyJ1tvb0JEoPRqB62dV+begHaUn4vAOKIE2FZoBqlYGUVQ
	 9gxieAGDAPDxaFtCrN+05NkfShx3obVLZyi/6cdNLJH3+as1MORArXATxGuREArS6rJpL
	 gOvQBeBekNZzFD0n21jEGkrwZy+UNSbIVIaKdejmETSCqczWjqY7ZccMFFs0Wbl7yFE+R
	 QibXMYYbmrK8DyOWffQ7MVSS002l5udLUJBR2ffD+0YaJIHEVk+eaacB5jTiKmGLb8nKI
	 sH9GFYy6IkaOZptU+uON1Cdh9KWsR2R39+x3lYmDPkAcVNdHf4EpX5ub/upFFOoORYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eIW4jtmB8rcpKwbrXJFaJ9IQit8xEiX6P8vqACB1WcM=;
	b=DM76Y5zEkZJ6ZNhueFPLIe+YfRkQUUAg69/ET+ZLS07BJQJPdvSpgNvxxqZz/cKbR02g
	 cQsbzEqJxYL4+cTi4Le+rL7r/J0UyeztCt9pK6huT2q3NA2+eny2IOMhbVmYthT1/KNXD
	 LDtj/Tum4jrgYl3YjrtXM6rz2gt2A+2m9YCVSATgdrLagICkioFRInc0CpbiizDYpymy2
	 5YHTPICCT759ELi4T8C0ZrboLBOcuyX5XMpaymzSRHdEqj31j1jYDsD9dJ2rGTlJMpwU0
	 en5+FcAZ/u74ej9l/ne86UW3WuUfq2ylFLREdvstdv6yNfs37psvnKOksYjwseTymIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZRFajXOw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1928606A32C
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 11:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1928606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZRFajXOw
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c8e6b96538so597275a12.2
        for <damon@lists.linux.dev>; Thu, 17 Dec 2026 03:23:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797506591; cv=none;
        d=google.com; s=arc-20260327;
        b=KAlYQLn7zqEfnrWu55/PDo7qWfTcHYtq1iT7GrPgfRdBRFBAP5LHfbYax7c5wVIVDd
         cpk0tiYWjsmIRWFPpHDNWlxr+onAMerjEfIE7R3O1/+dnAWlc63yMhhtnOaSEimp/Bt2
         yMdQ59tkyCFN4kbDui8bIUNHlVNKDG94K2uu1+rCa7a6QNm46A2/K37u+juvKyf8vIir
         YrAJgB64ijEDncXA7iSUPhrelZb/br5Gs9tYsLMg5gcHDfrQJsBoO7p5PIJelBdg5saY
         wSsZnDOsQsmGF6s1Ue3r19GpLLDJnfIZoY5SXercqbggCAB45fT1SVEexVu+5KZnC0jE
         yRtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eIW4jtmB8rcpKwbrXJFaJ9IQit8xEiX6P8vqACB1WcM=;
        fh=T9P7YAKGmZsLcBFCyn1Flof5iA07lYWTf/Jw62gmEJM=;
        b=FmnjL4NR7xcRWjWRuI3i1hEwxaX8GhKkNT5HQA3EVQ7ANIRUMDMrdPhC1ti/JatOVI
         0ftodiT195FXHFpCVkfxXkxakXQXNxAy0zbRH8S3aHByPRW7QbgsLZcmoNcOTN4Wjjmt
         8qfYij99T1chweviokl1/re9L0aYit74zMEmCIw1JG6402sXNPPcwFLxeFXGGin4Aw+a
         fS16+25QJcBlAIXdxbh2EwlVFp15splw0b7ElIEmrpDAhDeVLDDMrDj01te5mvRHxR3/
         /ImLCFI2ErMAGvLUUtacvPou/z1XMddOJrC+Pu0yUrdGjKjUaXA1vAAc/sum9YNXwt9j
         bqcQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506591; x=1798111391; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eIW4jtmB8rcpKwbrXJFaJ9IQit8xEiX6P8vqACB1WcM=;
        b=ZRFajXOwxBDI2kNV6/6LnmFVKomNaMt6fPjucmtyRE6+0R88MiZQrohwzvCPoZJJEx
         5/eyWdlJydRzwd1EiE5/jZir76mcbHTvKCJ/61e1+f1WUA1L77H10PbxjsbYCvKjOYop
         a8xIHLgZmfaR2DAkPLY0CzmhuXp71IAzcna7hSWudVmrBBtuA68Xua88axDldgyVZ+o3
         8mRHFeyEaOhGYTAAQqxMIYrdvYYcobNlVMIQ6MQ38WDAldPb7sy/91V4uPD+Vr8tG/4j
         nYMbBP/jN5Ew3eE6wOSBedG2DI2MOcATt+JPPzqfmlH5Ac544P+RY0AcHPS7VJ/ZNgak
         oQ5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506591; x=1798111391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eIW4jtmB8rcpKwbrXJFaJ9IQit8xEiX6P8vqACB1WcM=;
        b=b3lF601/FaWsU0OdUJxT4x8Prr5GdiNtKyGAAH+l/6LLhO9GUCcqkZ/zsZVy5yExZ/
         7i17FvKp4Y+84LaaOTvhzHBbMumrr+jBu5nSmHE2RvpkTfyCcmo8iHqhRf6fZOvm65k6
         xqKIrrQtlfMAEnKCJPSq8FJO96zBB0HP0LVL71NVO9mR+C/83v7EM7cvRNE6L7uXJdW9
         Xsc6OGayMBaidTH6Tsub/q9pm33qdvUsBb0iHNtVuKV6n/XHlCmBzFE/fZBtv2KMJg9b
         Le9Q6/5NT7I93+X9jA/4gujrj/cMqo+xUiqU2MMN2EhK+U++H5N4j0hYOc+z/d2ZhsVl
         zrVA==
X-Forwarded-Encrypted: i=1; AL+hErHBfgKsynl1vUYITAQn83IBMo8umsod9VH1hisVM0amZF9xCmOkZF1CP5zEAa/aWfK9QqkPpg==@lists.linux.dev
X-Gm-Message-State: AB4q+uE3ADQVGO+yZVLYseo2Km1YeITkzL/L2TvIh600TWShWNrAhBQ3
	quMgBLUmJL9OhybICAAfCFOs+fYGPdgTXA3ItSqlWGgrXUrBpTwmS3drGfXKP3cXRnzXhB+qo1l
	uTm3QGxeV/69ybkFfoQhRkP6qrfVu0jA=
X-Gm-Gg: AZFdTZfYMpWSLSTd6e0J55FWYOSKZOoLw0aCo7TNwFkoV6CLmiT1kJ1zLNFJkpotHdD
	QWMZZuVeQ9Bpz9W0uKezqI4EPnWwBOOYGdK+LB+7E9N5FR2bRf00ohzGOu1O8chU32GCP6Tf8QV
	SshaqF5BMW5AeHq0lhWypjQgbjUkaJ1+14FlLlCx9kW9Xw7kq9HfCI6zRScbrUGyKyH1gaWLk0V
	Cns+C0aS+Whn4V7zs+5Fu3icEU3pf5iFB5oyT1/+K0pbYrnYwk7kB4ZDcTJfs8we+ZgN03ckhuK
	1odbbJ55aP0ckLap+lX6mKjkEXfooFn2g+FinLFypMsYnSGw91F48G7DQ/bFK++k3l0dO0UzeS2
	m4YI6lL05CstJhn0R0CduhlgwK/GvlQyoQ3ukuUxos3Z31bOluyfnBHlM2Uo=
X-Received: by 2002:a05:6402:2347:b0:6bd:2ed4:d103 with SMTP id
 4fb4d7f45d1cf-6cb3595d52emr981208a12.33.1797506590664; Thu, 17 Dec 2026
 03:23:10 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAPPqa9=kRy7uJhAeMC+3G23nPgEfaf1+Fr4xEip=fh0bQffhUA@mail.gmail.com>
 <20261217050948.160703-1-sj@kernel.org>
In-Reply-To: <20261217050948.160703-1-sj@kernel.org>
From: samera liu <liusamera@gmail.com>
Date: Thu, 17 Dec 2026 19:22:59 +0800
X-Gm-Features: Aa3M54ob8qk061WhlzMdiFRdAxLEcRKwKkXS_dDrbgpip83FlyXV5PjH3W-yyGc
Message-ID: <CAPPqa9=dxMs-v82Ywu2aM_HOV6Ji+RH+OB4V69TH5r7BTz+T2w@mail.gmail.com>
Subject: Re: [BUG] sched/numa: GPF in task_numa_group after disabling memory tiering
To: SJ Park <sj@kernel.org>
Cc: david@kernel.org, peterz@infradead.org, mgorman@suse.de, 
	ying.huang@linux.alibaba.com, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, damon@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

  Hi SJ,

  Yes, that's my understanding as well.

  The issue may affect other migration paths that bypass.
should_numa_migrate_memory(), including move_pages().
  The key point is that folio_migrate_flags() only resets the cpupid
on cross-tier migrations when memory tiering  is enabled. A stale
access timestamp could therefore be carried over to a top-    tier
folio after memory tiering has been disabled.

  Thanks for the suggestion. I'll try to reproduce this using
move_pages() on an unmodified upstream kernel and report back with the
results.

  Best regards,
  Samera Liu

On Thu, Dec 17, 2026 at 1:10=E2=80=AFPM SJ Park <sj@kernel.org> wrote:
>
> On Thu, 17 Dec 2026 11:15:52 +0800 samera liu <liusamera@gmail.com> wrote=
:
>
> > Hi,
> >
> > We hit a general protection fault in task_numa_group() on an x86-64 KVM
> > host running a vendor kernel based on Linux 6.6. We had changed
> > kernel.numa_balancing from 3 to 1 while two DAMOS migrate_hot schemes
> > targeting DRAM nodes 0 and 1 from CXL node 2 remained enabled. This
> > kernel includes a downstream implementation of DAMOS migration.
> [...]
> >   - DAMOS can call migrate_pages() independently of
> >     should_numa_migrate_memory(). A slow-tier folio could therefore mov=
e
> >     before normal NUMA balancing replaces its timestamp.
>
> I'm not sure how the downstream implementation of DAMOS migration is made=
.
> But, it sounds like according to the theory, the issue can happen with no=
t only
> DAMOS but also any should_numa_migrate_memory()-independent migrate_pages=
()
> callers.  For example, move_pages() syscall.  Am I correctly understandin=
g the
> theory?
>
> [...]
> > We have no per-folio trace linking the faulting page to DAMOS and have
> > not confirmed mem_node at the fault. The migration sequence above is a
> > hypothesis. We have not reproduced the crash on an unmodified upstream
> > kernel or tested an upstream fix.
>
> If my above guess is not incorrect, I think trying to reproduce the issue=
 with
> otheer migrate_pages() callers such as move_pages() syscall could help pr=
oving
> the theory.
>
>
> Thanks,
> SJ
>
> [...]
