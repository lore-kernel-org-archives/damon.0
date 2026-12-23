Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988738;
	b=q7UyRKzWIak4tgdkaJp5nFKXpSRA2In5CskWGBNORh2fFB9EwedstNX7hF/Msm/7rT7t
	 6BzZjjEYB/IVXnNXsOkuMANiTb7ddjnscxI70X7NuuRWe4P7amEieyt6peu5V94yoGVq2
	 YEmM4bDtsoCwtZV6UIiJLehdfCOGuNXoyCDgHO+E4kcywDkFz0QTJkr7Of5hMoFg8ng0s
	 pWhHPlqqvHehRmsjkEyHZbuMnFwQg4KC95U0nBBBqMm7VMqa3298TT5d/6TRx6o1Szxk9
	 aUgeBK97tSsWQlPAGZ8/9vR0TR3Mg2BlbrBd8yJZk+DslLHt+CZWFOcZSC5voQCOkWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988738;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vuNzqaLK7L8hfqgAiC8W7skuguTaKyYEswST8AInlbA=;
	b=DuGyaTizRh6xyoaROV2jZu++3Q0lo2ydKJvIrsUUwWb1R+Z0RMYRCmHQCyRBm93sA8NN
	 kqst8GvMnZVWCRsY9datpkuhwXdbfccQQXizCLiH7Qr0rQK2o61jvj9E4H+p/G30RrAtf
	 5mDdah63kmboVsQEtga8E9fGXs4WzFhtganZH9fDDPANjMA1G49S5YI4iFsrGbQgomr0h
	 m0OIeACgSrXUxQ+IMLDCVcotYHTehSJpcBU/bggpDkcrQXHvK21UZ136HT5aOj5Ea7FL9
	 LFS7paDeBJcPI6DO4heO23iOx+TacLgT6SFkQv70fLIdnAw7VqkOpCT10Yb08ZVNNrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIgOhDIM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A607606A31A;
	Wed, 23 Dec 2026 01:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIgOhDIM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C07651F000D9;
	Wed, 23 Dec 2026 01:18:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988738;
	bh=vuNzqaLK7L8hfqgAiC8W7skuguTaKyYEswST8AInlbA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NIgOhDIManVbC1VY9nC5f0GFzbCSPYJUEonxxz6PAzCF1fHK/ZrTWOUo2/NNejzzh
	 LtvcIyR4bcdtlpNMYRr5XBAfIBkHa1/9iVX2Pap9Kqwdf0YicOtHG+piMf39C7hneN
	 SNZyrMrVuVDjgxAnfa+ByEez0Iz31Iy+Pj+bLzX97YQn4RLTZ6Z5xgWQe3V3fHrmHw
	 TpC9lMVR1w1WV9eVXuRlWoQ/VxIHZ5+16fL8fasIgYuVqiiHH319F0YXB1NU729yAm
	 YkhCkdbc4raEHIhxmJ4Ic2GUixTlV0gVM5LWnTzcrViYbaz9J3m0jcIWGnOD8F/6yW
	 REhnyd6rYa0OA==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v3 0/2] mm/damon: factor report queue helpers and tests
Date: Tue, 22 Dec 2026 17:18:35 -0800
Message-ID: <20261223011835.49497-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223002607.99164-1-ravis.opensrc@gmail.com>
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

On Tue, 22 Dec 2026 16:26:07 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> On Sun, 20 Dec 2026, SJ Park <sj@kernel.org> wrote:
> 
> > From the next time, please don't bump version number based on something that
> > not posted.  Also don't mention unposted things at all.
> >
> > From the next time, please do following, too.
> >
> > - Post a new version as a new thread, instead of a reply to the previous
> >   version thread.
> > - Add full changelog for whole versions.
> 
> Thanks, SJ. Sorry for the versioning and threading mistakes. I'll
> follow the posting process you outlined and verify both patches on
> mm-new before reposting.

No worries, I understand it can be confusing sometimes, since some subsystems
like DAMON has their own rules.  Thank you for accepting my humble suggestions.
I will also try to make this more clearly documented.


Thanks,
SJ

[...]
