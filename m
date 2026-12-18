Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604601;
	b=ErT7t9urGNSUKMnj4k5GCFjooDsbzPoKYRsF/k+kGnNhfYGMb8ChVL6LOHimrQXj/Jep
	 L/O82O6jKnf+yaRN07yeQ0LkW4HE/o6N72O/ee0HDYS5zL31a/YQAI4XjLmi1SVyowAdT
	 1VxwQ0Y5NqQUOlcf6Za1Np0eINonl1/f4ipJSwnt3t9Yw5U60Fr0z7iVSkdcKtWPp0su7
	 +Ur9YKqdcbbgXLH+xTCVpVz2oPybhxVBQxT4WuSb23W7G+If2WcWVp4SFp3Q2tSPZ8xP7
	 2W/uE8qfUYK3MSZjldcREYoYcAGPuZLUywiIl2M0qhgtrxtbnnJiNbaQIzp4VXZn1pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604601;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rU5XiSiRi7DC7mgHrM3eYmdtw10N4vsScuatPNBTApk=;
	b=HiaZ2wGl/c/iIYS+EUag6ujfVcYpYjh6pgQV/lzn6NUQc0Xe2C2MbJzv4Wt0X5q21bSI
	 4qSyAFIiFDTFyr9X09KAqn+9tFVUJjU8Gxg8rbzjNSkM1ksXc6PzjuFUoKUlDJKZjCvGV
	 isuomkhDSWw/u38k+R8iSXDqBenPzc5M3wo6kWfmCQ4BKAOoLinojj102VhiRbTvuGH20
	 r3PzVXpb6wPJ1sCqrPdujy158g7jGxi9ELe++3Qcc33hlETwTIRUpvxPlcUSvn+PUky9H
	 fdCE1+OVGllrD+ufottrgnF17xI43dDX6ADLbx/WbuvSz9Az/rWfCBQNXHE+WtVD+jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzYoRFaL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 527ED606A32D;
	Fri, 18 Dec 2026 14:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzYoRFaL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C12AA1F000DB;
	Fri, 18 Dec 2026 14:36:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797604601;
	bh=rU5XiSiRi7DC7mgHrM3eYmdtw10N4vsScuatPNBTApk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nzYoRFaLRkHiuwnsOrs1FBWBESC0E9wRwsJDUVXVlahE/Fb1Mqxr50jKQCBf/nlNf
	 fw+qEHonusNuaU6iqNlUgbyIaS6lyOt+h5afMPPAhiNF1VgrK9r3lM0OXQNxlwxMTQ
	 u60+QHjzABufl43OJgUiEnDOFIB4xTNAUT35Sa3Rwfy5iqKyivbWfpNh2RHGEPPsG7
	 1ucu7YOI7P26iGLZgLCpLBQ0hqaxeoGOo3IlUqxZUL5krqFDl40odWN5I6ED3hO4YC
	 ntDYdSSWxivJXfh43iLCVG+pbB3Dj5jbTNzmbKOBv626n+hGbUMgZwJh65udjVskIL
	 oi2v9vDYMy3uA==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] selftests/damon: skip drgn-dependent tests when drgn is missing
Date: Fri, 18 Dec 2026 06:36:33 -0800
Message-ID: <20261218143633.187953-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <abd1914a-afc8-4582-8c41-8d2dab62a396@kylinos.cn>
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

On Fri, 18 Dec 2026 16:49:48 +0800 Enze Li <lienze@kylinos.cn> wrote:

> On Thu, Dec 17 2026 at 6:54:57 AM -0800, SJ Park wrote:
> > On Thu, 17 Dec 2026 21:33:03 +0800 Enze Li <lienze@kylinos.cn> wrote:
> > 
> [...]
> > 
> > Thank you for clarifying, Enze.  But what I am suggesting is changing the drgn
> > error handlings.  E.g.,
> > 
> > '''
> > --- a/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
> > +++ b/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
> > @@ -51,7 +51,7 @@ def main():
> >              dump_damon_status_dict(kdamonds.kdamonds[0].pid)
> >          if err is not None:
> >              print('before-commit status dump failed: %s' % err)
> > -            exit(1)
> > +            exit(_damon_sysfs.ksft_skip)
> > 
> >          kdamonds.kdamonds[0].commit()
> > 
> > @@ -59,7 +59,7 @@ def main():
> >              dump_damon_status_dict(kdamonds.kdamonds[0].pid)
> >          if err is not None:
> >              print('after-commit status dump failed: %s' % err)
> > -            exit(1)
> > +            exit(_damon_sysfs.ksft_skip)
> > 
> >          if before_commit_status != after_commit_status:
> >              print(f'before: {json.dumps(before_commit_status, indent=2)}')
> > '''
> > 
> [...]
> 
> You're right, I tried your approach and it behaves the same, with a
> small diff.  I'll use it in v2.

Sounds good, looking forward to.

> 
> Regarding sashiko's point about 'which' being unavailable on minimal
> systems, I'll fix that in a separate patch to keep this one focursed.

I'm not very sure what change you are thinking about.  But if you're gonna just
follow Sashiko's suggestion, I feel like that might be too much.  The current
'which' absence handling looks sufficient to me.  I'd rather concern systems
not having shutil.which().

Feel free to post a patch if you think it still makes sense, though.  We can
further discuss on the patch with the detail.


Thanks,
SJ

[...]
