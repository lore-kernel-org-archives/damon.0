Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584159;
	b=jdhjq9QgKpIXyCmqj7jApj+WFmeWY7kdSRudzDGrdSnxXYe3Om+f0G4sWR5+0ciaSqB7
	 K0A3rUVYWQEBPJvNVCNGD5pwvC0CG4aR5Nk+8vnf8TjJBYmrOVNmUe+Zfw0w/vTvQ6s8d
	 /oB6XnW9c5v8OU6vK1wrf9ygL043Q1rs3tyi4I8hFqnbpi2ciQYEiAQHkQv+hTan2MGCC
	 rJkNuHsvIpAus8rRkJIV7ZfSY0eyHYDrEP90qKWcRBduNJy1rxnzjqk7QwO8CH2NVZrvY
	 F7uz5YtbPahl/qVrlYrbmAXZj8t5Hh7FbKW7d6FrVlCwbSMO9Qcitx8rgeErqhRGtoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584159;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=A4JRjSHldAXNrjlVOSeTF2ndylWBCROPFBEYvtakEC0=;
	b=E/Z+RZcs6VXKvjOmrY4hHIo9r/kqe09cBbCZk8G4zIgbhHzL88csAAFkSRFv/yLipbws
	 99FxWVJTA6TQOHqHe9dDNTjidlkGYd/BrnvF+JHEOS3RZh95/HXX58KhWt2ZBuv7ttPXY
	 faU/CzoG0KMkbK4rpw8QVZz3D/OJPWHE9NYZiCFBGbomx+Une5NhKqPNfN/neRbop0GVv
	 ufNEvflv26UBrxTkmvGdQdcmDP5MDBiTAqZGCgJTS8fmHCoHzzd6pigc/n6u26+kepCvt
	 eJXfAT9WKj8k4paG53p2Dy8PJQKc/71Wh9N23vMkzrY564HuSy0xLfT4RnaCXWYCz5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJUG+5eb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03CD7606A31F;
	Sun,  6 Dec 2026 19:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJUG+5eb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F5081F0092B;
	Sun,  6 Dec 2026 19:09:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796584158;
	bh=A4JRjSHldAXNrjlVOSeTF2ndylWBCROPFBEYvtakEC0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IJUG+5ebLUvq2bqk741/ZGyWClRyNM7gImMKn9fENi4ruADLjB5mpYraALXi74aqz
	 vKpRLtkg1jXcXGJQKb0cSEFNscjXXRmhZGfbK+1FohqVA2Ib5CcG8zqeac8w1SHpBV
	 CntGyVJNdYEJNW5xvdvCFHVKHqG1qwmoBCv3p5ky6t0/l36nT46bTDpqU8e0XaXr2w
	 l6wJBM2gtWjSA18xtuEjt5Xd0nHvWjy5HpwIs9ER/Mq6letIRpEiEPRS1XPnJ/DpWP
	 MVUaje8Y6GU8ondK/BFu5dPRnqUkDz7NihDybGER0v4+7o8IilUZPM4wEdJaYoRbTy
	 hMsdp1sQnDIDQ==
From: SJ Park <sj@kernel.org>
To: SJ Park <sj@kernel.org>
Cc: Enze Li <lienze@kylinos.cn>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 2/2] selftests/damon/damos_apply_interval: handle early access_memory exit
Date: Sun,  6 Dec 2026 11:09:11 -0800
Message-ID: <20261206190911.88169-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206190025.87138-1-sj@kernel.org>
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

On Sun,  6 Dec 2026 11:00:24 -0800 SJ Park <sj@kernel.org> wrote:

> Hello Enze,
> 
> On Sun,  6 Dec 2026 17:52:26 +0800 Enze Li <lienze@kylinos.cn> wrote:
> 
> > If access_memory exits before the first update_schemes_stats(), the
> > schemes' stats stay None and reading nr_tried at the end crashes with:
> > 
> >     AttributeError: 'NoneType' object has no attribute 'nr_tried'
> > 
> > Check for that and fail with the child's return code instead.
> 
> It doesn't mean DAMON's functionality is broken.  Let's skip instead.
> 
> > 
> > Signed-off-by: Enze Li <lienze@kylinos.cn>

Also, because this is fixing a crash, I think this may deserve Fixes: and Cc:
stable@.


Thanks,
SJ

> > ---
> >  tools/testing/selftests/damon/damos_apply_interval.py | 6 ++++++
> >  1 file changed, 6 insertions(+)
> > 
> > diff --git a/tools/testing/selftests/damon/damos_apply_interval.py b/tools/testing/selftests/damon/damos_apply_interval.py
> > index 0ad110be0fb9..127253f29c9f 100755
> > --- a/tools/testing/selftests/damon/damos_apply_interval.py
> > +++ b/tools/testing/selftests/damon/damos_apply_interval.py
> > @@ -49,6 +49,12 @@ def main():
> >              print('stats update failed: %s' % err)
> >              exit(1)
> >      schemes = kdamonds.kdamonds[0].contexts[0].schemes
> > +    if schemes[0].stats is None:
> > +        print('access_memory terminated early: %d' % proc.returncode)
> 
> It's unclear if it is due to access_memory is terminated.  Let's just say stats
> are not collected.
> 
> Also, what if the second scheme's stat was collected?  Shouldn't we test both
> schemes's stats fields?
> 
> > +        err = kdamonds.kdamonds[0].stop()
> 
> You can use kdamonds.stop().  Also, because this is 'vaddr' mode, DAMON will
> automatically be stopped after access_memory is terminated.  So this is not
> really needed in my opinion.
> 
> > +        if err is not None:
> > +            print('kdamond stop failed: %s' % err)
> > +        exit(1)
> 
> I think it makes sense to skip instead of fail.
> 
> 
> Thanks,
> SJ
> 
> [...]
> 


Thanks,
SJ
