Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798219499;
	b=z74SiJMt3gpe2wmhfEfuyGV0X+ur1KllhpxVCbU0T+iC4fDXxZ+THqOwWPK4oRoL9e4g
	 Bj0Xxt7NI1U+7sXkNMW/+9ZBRmf2V4q4w52RI6nx5CeH0q7u3W9o+xwXOTqoqtTuEqAwR
	 0CBNXEwYEvpQ+M76ZEIGnLJAq6xjQjS9pKXcwEo/g5ot3JjS5lQViPF67nJOHCFL4e7Mo
	 6OkjZH/nuDEqFbN874Mggbo41v7UjJjrP/dpYgSsbx/Tk2kgW2jbRiOLz37t88EaBSoo4
	 qSnFZqh6PHzDR0kjPol7zrA/3GC2wgAmed28D5eHK9JUoQ4JBcEzsKVkaDdZ1RDkxJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798219499;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6OwTuUNUVv0JECVGpKEPuFcLt/ovEdHLMx81Ox2dogY=;
	b=5WnIwA0fY4mRgwmhgguga3zIeze5OaNme5vVQZEjB5R56OHKPVQ3SvIJxV2eKqJGZIUM
	 hZxOyze7EoDTGQ0DGk9WG4/f7YK1EZMldGIsmigc8VVkNQbbKrueRYApmJwkWe8uYHiXC
	 +GPla70c2bW7eUygsREYdn0/3moLXCtG3jvXc6ztu7gUnM7JD0syGtkiDNthYgg7YRciX
	 BrcqKkdCohUhKWknCHUCTnz/ube4Gw5GsUDZ5237a/k0udsf7McVaRzxI7wsoIpzy5t7F
	 lYyZw+yKlUiVK6kWgtIGuE6e0cKzK6lfXPEhnjSJbAsWAmbwXPY3D0xBskaGRth/VOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eU4jZdgi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C63606A31A;
	Fri, 25 Dec 2026 17:24:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eU4jZdgi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7839B1F000D9;
	Fri, 25 Dec 2026 17:24:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798219498;
	bh=6OwTuUNUVv0JECVGpKEPuFcLt/ovEdHLMx81Ox2dogY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eU4jZdgiHPT+VxqXmC1ESaooxFwx95XrlEVrCbs6ZqKXbtxFFZniIeiBNKoERSPND
	 H+cWzAgRwcYzSSJEF0YeHvFTiywyVkYm28z2x2Zqg5xZS95kla5JUj2noPZ9ashw3x
	 1QD6+0CVKkmmX6KSdDUVgEyLwp/x7Pe9MYECrUSwAr52Zb0MKarhHhAVbVGfw8Y54Z
	 UspoVqdJWdRwg+sq28Owq5ub0DNvh8N2f3fux5kTbGyiw2oPzu7hXoQhTQX1UPYZSR
	 d6shEms6KehEvQOzcXROcUlRkM/UKDuyEVow0VHnII41+faZBtWkYMajn8crN2etNT
	 gJ3iXMHL8u1Sg==
From: SJ Park <sj@kernel.org>
To: Cong Nguyen <congnt264@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC] mm/damon/sysfs: multiple contexts per kdamond, still wanted?
Date: Fri, 25 Dec 2026 09:24:50 -0800
Message-ID: <20261225172451.130483-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225090511.468301-1-congnt264@gmail.com>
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

Hi Nguyen,

On Fri, 25 Dec 2026 16:05:11 +0700 Cong Nguyen <congnt264@gmail.com> wrote:

> Hi SeongJae,

Please use the name on the latest MAINTAINERS file.

> 
> mm/damon/sysfs.c still has "TODO: support multiple contexts per kdamond"
> and usage.rst says only one context per kdamond is supported.
> 
> As far as I can see in the code, every damon_ctx now has its own kdamond
> thread (ctx->kdamond), and damon_start() starts one thread per ctx.
> Multiple kdamond directories already allow parallel monitoring with
> different parameters, so I am not sure what N contexts under one kdamond
> would add over N kdamonds.
> 
> Is this TODO still something you want?

No, not for now.  I want to do that only if we find a real use case of that.

> If so, I can first refactor
> sysfs.c to be index-based instead of hardcoding contexts_arr[0] (no ABI
> change), and then lift the nr_contexts limit in a follow-up series with
> selftests.

If the TODO was confusing you, maybe you could update the comment to clarify
the context: This TODO is only for a case that we find real use case of
multiple contexts per kdamond.

If you'd like to, please feel free to post such a patch.  Note that I am
holding review [1] of all unurgent patches until the end of the holidays
season, though.

[1] https://lore.kernel.org/20261223072347.65676-1-sj@kernel.org


Thanks,
SJ

[...]
