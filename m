Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870643;
	b=OrfdHz0FLobSJHip/vvpeJI92+hXi42eIqKf1BbwysYqGpY89UslCxzDmk22/I1TG/hy
	 2Fza7SupssQtz82D7ihEey3U9upQAGcoCiLhh+S1ghMlizVyETDYCg9tYi4jsrK3HY/5H
	 c2cPUoAG2CBfvyEGz9/q2Xb072Hnha74kDUDkb9yqpuDuj3pyKPGaw9kjzCknVBCeVOU+
	 pMLePnya2jft3in+88yQGC1uFvSYW5KRV0+Hde7O+Sr9dFC12HnaUNs6MDUbrxv0AHvgF
	 LvbcTgzN7HNXeoVE7II3rjDJKLMxi0AkN9AnX5dXhtSxuAjZz9tReSzQuddShrsnktg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870643;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wDJZnL8ecYm5JD6SCs1Mmi+NucZcN7qhZQPtUNpRHN4=;
	b=vetQMdR5OekN3im+q5JjtnZhfY5IBk8W7P5eGsPOPzrZk74WYKFlfHvREDRLWIB5f/Hp
	 j7S94D5LSA36S9/dzJQtWJUfWhw0n4rjIs3uAyyuycX0NqzqqIbFIOQTyDqhJxnjk4Czw
	 HX8iipgZgfYF6ZTMHkCZlRGjNCh3ZKlHPuk6BtAAuJzuqtRoTapC5C1xD7ZT+boRr4nuI
	 ksHcs2mWRGtwfHxUdJ0FaR7SU1hTG+yGuSBhhGpWe7eQvhv8mDIEcS+31jwhnH9h7Xzot
	 Zih/uIunzxUQ7EweUKkuePbLA03EnFmO4M7Nn7/S/xCNpw2bHAiYmJ+mTvd0IW+ta+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L1lOe/ur";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B08606A31A
	for <damon@lists.linux.dev>; Thu, 10 Dec 2026 02:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1lOe/ur
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B9121F0092B;
	Thu, 10 Dec 2026 02:44:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796870642;
	bh=wDJZnL8ecYm5JD6SCs1Mmi+NucZcN7qhZQPtUNpRHN4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L1lOe/urCYBkvcPNtdBDFgnKeC21SarcbHS6dtq9g3VtPBaJ6bPr2AgCWqBQfIPx+
	 dM/4Vvj0MawJEAqgKUc/MYZ95nboah6WJLltRbbpNncpYGXNoEKKMI08hzSkv0OLIe
	 dxk90qs+eSI8RIENvVdLZLdcdre4/CqeC/OwgAqmsZCTQg6LghQUAh5nOmzJtE/LGX
	 ISnfvrUwKENhHUfynl79JBMyt3290TGqtmHnyl5U3qt10qxCIhUvq8LYgY3Zp7vHbc
	 DHTByhsNQWdPeYDLv9F8ejZwN8AZXIE39IL6LwMFTP+LJnNtyIDmGZZPVXtunoD0G7
	 qCa4NBxrkF2Mw==
From: SJ Park <sj@kernel.org>
To: Aveline Noir <jm5905938@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Arijit Desai <arijit.desai@crusoe.ai>,
	damon@lists.linux.dev,
	hannes@cmpxchg.org,
	Kairui Song <kasong@tencent.com>,
	linux-mm@kvack.org,
	ryncsn@gmail.com,
	yuzhao@google.com
Subject: Re: MGLRU: memory PSI misses swap-ins of repeatedly paged-out memory
Date: Wed,  9 Dec 2026 18:43:55 -0800
Message-ID: <20261210024355.94712-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179683307705.459353.15076767731974111661.b4-reply@b4>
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

On Thu, 10 Dec 2026 03:17:57 +1100 Aveline Noir <jm5905938@gmail.com> wrote:

> Hi all,
> 
> I looked into this a bit more.
> 
> On Wed, 09 Dec 2026 22:08:28 +1100 Aveline Noir wrote:
> 
> > That matches current mm-new (fb7215802075), which has the MGLRU-FG v8
> > refs rework; PSI still stays at 0 there.
> 
> This also happens without DAMON. On mainline and on mm-unstable with
> FG v9, repeated MADV_PAGEOUT and process_madvise() on MGLRU leave PSI
> at 0 on readback. memory.reclaim doesn't have this problem.
> 
> > I've tried a few approaches, but this seems trickier than it looks...
> 
> Without a scan between two pageouts, a page read back once and a page
> used heavily after readback look the same to the kernel. So I see two
> options:
> 
> 1) Count the next swap-in after one recent refault, like the classic
>    LRU does. This also counts some read-once pages.
> 2) Add a separate access check between the two pageouts.

Because I'm still not familiar to MGLRU, I'd like to first hear what MGLRU
developers think.  I would prefer to have a way that we don't need to change
DAMON code ;) but definitely open and willing to hear any suggestion from MGLRU
folks.


Thanks,
SJ

[...]
