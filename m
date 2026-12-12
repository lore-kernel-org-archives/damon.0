Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095087;
	b=U81W0TEpvnuTJ3ZvR6EtQsXgNIe/ZBLcMudbNuqZxlkiuYiYcpYFObZ7QRd8h2HJeGcp
	 rLmdyVr6qhc3aM1hCuddss/0QnbjIXvcuUpLU6hCyMhprPql6XenzeannvK1LflSsTNmq
	 4z0nF5UhM9kqtRm52JztUFLi6zeLyN3KQqNmbjeX59IFv9pSnZ8rI4NPVgktLqNFtDVMX
	 dBvmLBPF+SJs4caFtsR0BfmzIhSZR9RhB32+JkkIQW6Tybltej+9aBKnNFfIq570xHcL0
	 SdhN03AilZGFs+4AHPZYXFZbtRh4E7ZzBqhmKiiLpX7uDEgmZ5LkkgfRv2WtBU6td8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095087;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+n7X2VlcZcp0RJuA6b+WAt2EgJVc6hPsTBtCY04BJwo=;
	b=ktG6ufApkQETzUm46yBJE/7fV1pYRdxz4QzKupJvNr5bu2wXKS2izIT4DkDnzY1bSDox
	 nEQgPKqiJAiFoLrjCiTd2BDj03gqMN0uhHI8cXLgIN7mzce8LVf101Gjq1cIxn4/z/fwt
	 AjX936hmfdqumF2GYme8c8IWCu4sYC95megcbbVwvwHLHok3NDe4dWVefUrZJguwv9y22
	 uwfG/R6+IF12TgvegTVq4x2Ojy8+BUqqF/QGdOmdASZFoJXbHaMxi5wvwwCrY4JmMFBf7
	 /Om+j5ZLORQOhL5mTFbAXSG8B17TxyhrPU97xUhpD0qctagC98bGwj3tFwUbF7O5ZGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ni7b8GFy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5569A606A31A
	for <damon@lists.linux.dev>; Sat, 12 Dec 2026 17:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ni7b8GFy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 841591F00936;
	Sat, 12 Dec 2026 17:04:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797095086;
	bh=+n7X2VlcZcp0RJuA6b+WAt2EgJVc6hPsTBtCY04BJwo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ni7b8GFy6dkNhtjRDgoMS42qEr27Q7tb03pnqEEXZcxKEeDztz39RlH2GaBGCkE4U
	 2kkTdJSQ+LWjDNAQrBvhvtOmgTFoYc8hFdg2RajXz2fU852wNo6OBI7soW4pO9a5Me
	 pxnt6l1cCwrYNgQ+nlsgbQ1TGs64At55X6Damgme3m5G23EPP5ub4/6vvGG9k2CCpV
	 V+9lwxWSvWZ5lI6FXIJIF/JQ/GA6OUEjv6JV5F8vss0QHNmquDeMyVzD209l+Uap+9
	 VoO4ZnyOuOzi+ypaxADCmwBU5A8Vwmgz7OjztHNHhyQlpmVP9nUqDBd3Qp9zz6z6KC
	 QQJH5y1ZLYz7w==
From: SJ Park <sj@kernel.org>
To: sashiko-bot@kernel.org
Cc: SJ Park <sj@kernel.org>,
	"Enze Li" <lienze@kylinos.cn>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH 2/2] selftests/damon: support 32-bit systems for access pattern age
Date: Sat, 12 Dec 2026 09:04:38 -0800
Message-ID: <20261212170439.159509-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-265232@kernel.org>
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

On Sat, 12 Dec 2026 08:40:13 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] selftests/damon: missing Fixes trailers for 32-bit age maximum
>   fix
> - [Low] selftests/damon: age max uses native_bit_width instead of 2**32
>   - 1
> --
> 
> commit b5a338ff2c17acd4d85b71b4c1f1bc250760ffff
> Author: Enze Li <lienze@kylinos.cn>
> 
> > selftests/damon: support 32-bit systems for access pattern age
> >
> > sysfs_update_schemes_tried_regions_wss_estimation.py, damos_quota.py
> > and damos_apply_interval.py set the age maximum to 2**64 - 1, which hits
> > the same -ERANGE from kstrtoul() on 32-bit systems.
> >
> > Use _damon_sysfs.native_bit_width for the age maximum, as done for the
> > size maximum.
> >
> > Signed-off-by: Enze Li <lienze@kylinos.cn>
> 
> [Severity: Low]
> This fixes a 32-bit test failure in three existing selftests.  Should
> this include Fixes trailers for the introducing commits?
> 
>   Fixes: b5906f5f7359 ("selftests/damon: add a test for update_schemes_tried_regions sysfs command")
>   Fixes: 51f58c9da14b ("selftests/damon: add a test for DAMOS quota")
>   Fixes: ce7a2834659f ("selftests/damon: add a test for DAMOS apply intervals")

Looks a good suggestion to me.  Enze, could we do this?

> 
> > diff --git a/tools/testing/selftests/damon/damos_apply_interval.py b/tools/testing/selftests/damon/damos_apply_interval.py
> > index 0ad110be0fb94..b8f0c065abb2e 100755
> > --- a/tools/testing/selftests/damon/damos_apply_interval.py
> > +++ b/tools/testing/selftests/damon/damos_apply_interval.py
> > @@ -23,14 +23,16 @@ def main():
> >                      _damon_sysfs.Damos(
> >                          access_pattern=_damon_sysfs.DamosAccessPattern(
> >                              # >= 25% access rate, >= 200ms age
> > -                            nr_accesses=[5, 20], age=[2, 2**64 - 1]),
> > +                            nr_accesses=[5, 20],
> > +                            age=[2, 2**_damon_sysfs.native_bit_width - 1]),
> >                          # aggregation interval (100 ms) is used
> >                          apply_interval_us=0),
> >                      # use 10ms apply interval
> >                      _damon_sysfs.Damos(
> >                          access_pattern=_damon_sysfs.DamosAccessPattern(
> >                              # >= 25% access rate, >= 200ms age
> > -                            nr_accesses=[5, 20], age=[2, 2**64 - 1]),
> > +                            nr_accesses=[5, 20],
> > +                            age=[2, 2**_damon_sysfs.native_bit_width - 1]),
> >                          # explicitly set 10 ms apply interval
> >                          apply_interval_us=10 * 1000)
> >                      ] # schemes
> 
> [Severity: Low]
> Should these age maximums use 2**32 - 1 instead of
> 2**_damon_sysfs.native_bit_width - 1 (here and in damos_quota.py and
> sysfs_update_schemes_tried_regions_wss_estimation.py)?
> 
> Unlike max_sz_region (unsigned long), struct damos_access_pattern defines
> max_age_region as unsigned int, and _damon_sysfs.DamosAccessPattern
> already defaults age to [0, 2**32 - 1] since commit 80d4e381075f
> ("selftests/damon/_damon_sysfs: use 2**32 - 1 as max nr_accesses and
> age").
> 
> Writing 2**64 - 1 on 64-bit systems currently works only because sysfs
> parses age with kstrtoul() and damon_sysfs_mk_scheme() silently narrows it
> to unsigned int, so using 2**32 - 1 avoids relying on that truncation.

The sysfs file does allow 'unsigned long', and cast it to 'unsigned int' when
assign the user input to the damos_access_pattern->max_age_region.  Hence it
automatically becoems UINT_MAX.  I think it is fine to just use ULONG_MAX here.
Using UINT_MAX is also fine, though.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261212083126.596414-1-lienze@kylinos.cn?part=2
> 


Thanks,
SJ
