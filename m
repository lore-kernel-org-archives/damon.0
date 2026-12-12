Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039179;
	b=ftj5v0gcgiTLsOgxQB0Tuuh8JpCrATj7uf1hl1tzutGVn3S3uMsVLj7Iu5Tb7jfyLAjk
	 1BDv2evNEPh5rtP7aYjzE+pLwMdoSzVEve3mWMT+a0jFVCcn2Fu+G4ToVT/hBezSDvnak
	 1EJA9ucSYJGE5pIkmbS7PQ+evY1CV50EwG0fpm+vaLF989oecAdYgOwQ3TnYhxFi36q9x
	 GBzIniRv6GtozdMPokDt5WtbWPEQ6jN2ZrQzYhRVAQBS5umyRHY30UymzFirUPxoQDGNm
	 xULmnDAVWTk7pUndUPz9N8Jha0WPIyXKx6pT5xRrcd9onFxqDn407kvivXFZZz8uBxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039179;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WV1w+mvcdWJh/Cu6owDIUrFJhuOuwl/+NrN+R+hG6Fk=;
	b=X9ti1I2kbbJpcGLnPFZ91/nbQPuUmpWsu117iyqUP/oHDAq4G/0qhOuqrWOPmMONOhSl
	 76Ixq+jFbqjY278dNwVDW6U2tavLlpniRfoLUR/uCTDFbxAE2G3kYS1hUCkQRSLNu1KV8
	 3tbV6UEZM15OWbf3FaIYs978aieS4gJbc762TvAu9hP5aMsu/EaOz4F5f6Qbr3i/BHEoc
	 0c0zDbNXm1ThZ5XT1kGNXF4PBLTMgjJkOUvbVk/t31lfu8HibIjM93Qv8DdOddLX7/8S8
	 wwYNVnmkceP6uPO1hz3iFIQmLrFo6OyNY3Viabso46LIj2d6sC4p4+CmgXNvbwRba7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kR30iXdD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 825E7606A329
	for <damon@lists.linux.dev>; Sat, 12 Dec 2026 01:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kR30iXdD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E62DC1F00936;
	Sat, 12 Dec 2026 01:32:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039179;
	bh=WV1w+mvcdWJh/Cu6owDIUrFJhuOuwl/+NrN+R+hG6Fk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kR30iXdDturXCKe8IMkjvxao9J7L79V0OdSXUT6zPF6LgO7RKsBtAgr+2CZ7zlHxR
	 jrRGyFu5VSfcZkkYVfXhlFSLI4Bjla6MB8xqG76XSlTpwCpa8jCzRZ/JzvN2PH9VTm
	 mtgGRjJpLPcVukGXNk0ZAbU46kDT/uKArE5q4FRcgYn7kqQiYN3DuPewLc4GedexGn
	 okUpY+kYLCzjlFYciIwCBGGGARgQIwC9/yKt+7fzBoe1LnYBBolbfNfzTQxmk5Gg3Q
	 44uKyPFcaZtchLdcBg6/u5nE+4pbEBlcucqTftvYwp7KvqHy1bIV4skb5YLbnFAH5E
	 Ez+yuCI0GQ3Mg==
From: SJ Park <sj@kernel.org>
To: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Krishna Iyer <kiyer@crusoe.ai>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: mm/damon: CPU TLB hides THP accesses (damon-tests THP 'always' case)
Date: Fri, 11 Dec 2026 17:32:46 -0800
Message-ID: <20261212013246.100430-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211185137.142553-1-bxrrosbusiness@gmail.com>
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

On Fri, 11 Dec 2026 18:51:36 +0000 Guilherme Pinto Barros <bxrrosbusiness@gmail.com> wrote:

> On Fri, 11 Dec 2026 08:15:48 -0800 SJ Park <sj@kernel.org> wrote:
> 
> [...]
> > What is the real problem that you want to fix?  Just DAMON selftest reliance?
> > Or, do you have some real issues?
> 
> Honestly, the selftest led me here.
> 
> But the blind spot also hits actions that need to find hot memory.
> With vaddr migrate_hot (256b0c7faa84) in a 2-node VM, 512 MiB of hot
> THP was never migrated in 40 s (DAMON saw 0/20).  With
> set_flush_pgidle, all 512 MiB moved within 8 s.  paddr is likely
> affected too, but I have not tested it.

Well, in real production systems that runs long time, 32 seconds might not be a
big deal.  Rather, they would dislike too quick responses.  In production,
sometimes stability matters more than spiky performance.

> 
> Since it is a prep, only users who enable it pay the flush cost.

This is true.  I believe having new prep action that flushes the TLB entry is
not adding a problem to existing users.

But I still worry about if we are adding a new ABI that must be supported long
term, but ain't be used by real users.

Krishna showed the problem could be real, in real systems having 1 GiB hugetlb
pages for nearly all of the system memory.  But still didn't show real impact.

So I'm still not quite sure if having the new prep is the right way.  I hope I
could have more clue about if the new feature will really be used.  But at the
same time I feel like I'm worrying too much.

So, if others don't object, please go ahead.  I was particularly wondering if
Krishna is already doing a similar work.  Apparently not, since he didn't
respond yet.  Please chime in if not or you have any comment, Krishna.

Guilherme, nevertheless, please try to find and add good justifications when
you post a patch for the new prep action.  I appreciate you taking a look here
and volunteering to contribute your time.


Thanks,
SJ

[...]
