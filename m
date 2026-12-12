Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797094382;
	b=2s7824sCi/K+jnDxjTUPyK0rgrCfnHD849qdANYa6csUOurBgjHJpeHLN0tiD7MLeYZT
	 xh2iefR8VZXXwWPrZbG4kEnKNxkcOOBBEWSECTf/X1xTo0TNHnDXICF3hg2SAph8Q0kCz
	 WikHKlER7NnzQ3LbNrwpoUVpXa2uDnKg9xFNuRQQRYcCYfAsmI9P/I7/LCQxTXJuvY6UP
	 rqGQtOqgJcslgPkt9c7u8gv07b+BTxMxodDhdy9GKo97zwyovtXXh6M7paHPr3+bye4Ih
	 bmQsTH54ib+brn1WGIc0xGR5HgVIvI6Eb5l9i4GsjYBxdycxyTtaWhozS1ywJHD3s4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094382;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eJ4mOAv+tSxOdqFFM+AFDYFktsJrNTUUg0F2WgbtSiY=;
	b=R6VotK93eU7rhE2oZVa4zaSx+74vHda5fV7Lyxls7sMbtdrP3cyUvcxXkAUOhsLVR24F
	 uUHsy9CLy/hDYhBz5wS5tlNio1hiD0ZXlNI5JIpvXkPJyTktiJGOX0d9No1GO94yJEl4Z
	 IvQNSzZbvlY2Ijj+IQYdia2C4ovDM9hGYNY3IpS17j/xSedjOMIc/0PHa0LIZOMQj9/ml
	 z/DzcceBKPsg5gZ1zCfF8PLGD6zM9dkUVyU3L/xA44AclwH1YUX4Zu/4lOSezfWzJE2VE
	 umLcPqFglNuiISDvZyufEdw/qivQvq0yM6zR58DzPY7OjvAiYaMNYNJpP+2y66i+PQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9Mv49Od;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FED606A31A
	for <damon@lists.linux.dev>; Sat, 12 Dec 2026 16:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9Mv49Od
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FA8D1F01562;
	Sat, 12 Dec 2026 16:53:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797094381;
	bh=eJ4mOAv+tSxOdqFFM+AFDYFktsJrNTUUg0F2WgbtSiY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W9Mv49OdhEwxGoH9kphbgostAjCjsVh+Ueeou14UgSd2QCyBcsKu98otTlnNaI4k3
	 Cgb6zvnh8DQnwNxyVsdWFIy91uh6Mt1XFiNHALegjvgBrD2Ftav09u6m4Vl1ZDzXYS
	 Hhf1anecbrfI2OKws4+wksuf7Vm3G7rpCLgGhXUYjF2P/yIMX4NBPx20m0aeVkQHVT
	 v14U5ojBbVmf7+JKeqQt+zsZMg+p+fZwHU2950/nksVpiotqFs+CJYifYeBYHFIcho
	 JTRe5Wan//1giLJsbToSEm4nW4hhjIQMTXj/sUU5xYiMlAilwihSNj73nU3E37ccJo
	 QjqAPZ+ipbFCQ==
From: SJ Park <sj@kernel.org>
To: sashiko-bot@kernel.org
Cc: SJ Park <sj@kernel.org>,
	"Enze Li" <lienze@kylinos.cn>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH 1/2] selftests/damon/_damon_sysfs: support 32-bit systems for size range
Date: Sat, 12 Dec 2026 08:52:48 -0800
Message-ID: <20261212165249.159009-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-265229@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, 12 Dec 2026 08:38:11 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] selftests/damon: missing Fixes tag for 32-bit size range fix
> --
> 
> commit 20c3fbba2e697e781a3e0f282d36b1af9db9c193
> Author: Enze Li <lienze@kylinos.cn>
> 
> > selftests/damon/_damon_sysfs: support 32-bit systems for size range
> >
> > The default maximum size of the DAMOS access pattern is 2**64 - 1.
> > DAMON sysfs stores the value in an unsigned long, so kstrtoul() rejects
> > it with -ERANGE on 32-bit systems and a default Damos() cannot start a
> > kdamond.
> >
> > Set the default to 2**native_bit_width - 1 instead.  This keeps the old
> > behavior on 64-bit systems and lets the tests run on 32-bit systems.
> >
> > Signed-off-by: Enze Li <lienze@kylinos.cn>
> 
> [Severity: Low]
> This fixes a bug where DamosAccessPattern.__init__() defaults self.size
> to [0, 2**64 - 1] on 32-bit systems.  Should this include:
> 
>   Fixes: 306abb63a8ca ("selftests/damon: implement a python module for test-purpose DAMON sysfs controls")

Makes sense to me.  Could we add this, Enze?

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261212083126.596414-1-lienze@kylinos.cn?part=1
> 


Thanks,
SJ
