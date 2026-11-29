Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795918832;
	b=WTnUY/HkAO/spf31AaZQO0jB0t4D+lYoDEaHBKfmNcPILu53Qi/GumOh0PtG3f44PD7e
	 rOMGIpE5lkmfGWOOQUo7zxBj88PnxuwaKMsYsqWBFCjty5f0BrfmEh2mWyqTEnJwHQEgc
	 G04DzpKeMKgZpE+XskPY1GtI6+oWn9hFuUCELLurxeHwU7WxzMsZonUiZQ8/tp+MtGr7F
	 2WgUqNlUoTfQnkLCMJmROgAiG+tOYOUHyl30R/Q9F8YlZt/R5SWQUR005JUsz048Gnux+
	 hXprCikJkF3KUd6oOnU0S0yr1Dw8bsv3gvTI9y5VwcwPxUvbMZ7e2jiR6PgWR6a991A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795918832;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZOoAox/aSc1ED3XKHuGW/I7ZjDpWtqDPzuvEWuLfrh4=;
	b=Z/6nXhWgneuVH/F0RbPeFxqa3wshQ1KMlZSTpnKFvsYlJUvWDkHEXDqdxvwbQcMxqreT
	 /b4PyrbMSA+yB4cA7g0tgqle4ea7LXMU2TLcHuPTO3qH5AaVdCdHLguK/0iKbnNviBCnm
	 Q+XKDBpkweUj86oxd/5LdMj1EYTDoYf1yzW39YuW5T1AftYsSzey/D6ni+NjCrNi3/BTk
	 PV0JEFTlMyN8eFp/McKFCDUs72JW2uqrNy6y8b8yuhgBqBzUDTJoLLIkivPJHm4c9BsxW
	 MPjjkS9sS7C7ukkI7X+LgQsWKkY4xq3UlVCO+U9FjwcL+fjMQCimfSEk8Y6HaLPQ3qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TljnfJZc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15889606A31C
	for <damon@lists.linux.dev>; Sun, 29 Nov 2026 02:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TljnfJZc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73B621F00897;
	Sun, 29 Nov 2026 02:20:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795918831;
	bh=ZOoAox/aSc1ED3XKHuGW/I7ZjDpWtqDPzuvEWuLfrh4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TljnfJZciUy4z6hBDXxpr5ooBz5WrybFzGH+TwE4ynHAXVpdFC8IyC/VxOH1SYCjh
	 MBEqxt4I+RsAKwqbscbZtyBaXWqpIr22BQxHtpWJ0axf+zU+dJqOADKIj1w0zqhsc+
	 ijJT1+0CFmYww8UlATynG3XsGdQMakA9sA+rY6tzqe5XUj3+O3o05mYFTmZTaxVUEI
	 jqRjJxyMExvVEpzzRWauI5b+eo3u0jrvYjW4Y7VF2JVNmceUfFeDZem0TG5omy39lC
	 WVc5OqdtZI9ht4lTqizg0BqW6ckmk4YW+NHJJvGx6rD+YyfgToA6Lw0jNh+Vz0nm7f
	 YOdx2G2zbQwmw==
From: SJ Park <sj@kernel.org>
To: Enze Li <enze.li@linux.dev>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Lian Wang <lianux.mm@gmail.com>
Subject: Re: [RFC PATCH v2 2/4] mm/damon/sysfs: use damon_sysfs_cmd_names in state_store()
Date: Sat, 28 Nov 2026 18:20:24 -0800
Message-ID: <20261129022024.159271-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <4df1f9a9-be82-4f7b-86a8-e75fcb82a27f@linux.dev>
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

On Sun, 29 Nov 2026 09:05:10 +0800 Enze Li <enze.li@linux.dev> wrote:

> Hi SJ,
> 
> On 2026/11/29 06:29, SJ Park wrote:
> > Update kdamond state file write handling function to use
> > damon_sysfs_cmd_names instead of damon_sysfs_strs.
>                                  ^^^^^^^^^^^^^^^^^^^^
> One nit, the commit message here says "damon_sysfs_strs", but the
> array being replaced is actually "damon_sysfs_cmd_strs".

Good eyes!  I will fix this in the next spin.

> 
> > 
> > Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> > Signed-off-by: SJ Park <sj@kernel.org>
> 
> Reviewed-by: Enze Li <lienze@kylinos.cn>

Thank you for reviews!


Thanks,
SJ

[...]
