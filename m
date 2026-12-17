Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519305;
	b=G/kSHE55FY+Jq+ac9hOXXNRfGe6+acdOmBF6fdu6MP4rE/FHa8bxE8nUio8uDE8fBsmg
	 XWe2GlBFKPdKkF5MVxaq+IVkjGsCCalQjVKz8J4arkIP3Tpn4r+Z3V0K9hdsT+W4PsWUU
	 9o9GwF0yKXk+gXhXwIZCNczKSUh7Ew9V1lgSFEtxXgktf3L4GD4Av6k4DyinB0EbIfbxw
	 tI7oa+GnBKcUzIBFIHNJt2IPndWyap8WNxh6ag7eeug7wtwFep7fJlrza72LqczWiQDM/
	 KlfSrPj0mhuM2HhVEV9EhpVeAjgrcUd73cFafFLfv5Yl2nAfewIHcc76nLUQ3RhY3WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519305;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CeAWjrzomQF1tXfQXr1+Lgs4S6Ei0PK1pwOJWzwF5dk=;
	b=RJGmtrJra7MWtx0AMHC/2ApZeC+BrgbfEYTwVnWtDispGbiwYYCihQoGYzvp8G1zXoP9
	 k7COPbhMPAXXEnaOLe1KqX6D1XNZh1LT0DkXmY8Q3PmbF3IG6WFIn1GOUleKoL0Q4It3d
	 xEh+cBPycRH7C5sgpw9CYaR/93cVUMamb85yb5AC1i0oBos4NZhetcRUmcHigXocQ6I00
	 LBMIvPWedATBziGc7COAiM8ydvOeXxUwSiGQdPchFngJfSyVoKLMATRX3qQv1fw96MT7Q
	 4RLSOZLJ45ZGxRsLEbA6MubVuu8iHGai5XDubTSdeKPU/fLo1pkgcD+XLy/9NV3J3lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jurkLIK+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57286606A31D;
	Thu, 17 Dec 2026 14:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jurkLIK+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6F071F00936;
	Thu, 17 Dec 2026 14:55:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519305;
	bh=CeAWjrzomQF1tXfQXr1+Lgs4S6Ei0PK1pwOJWzwF5dk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jurkLIK+nWl3uangmvnZGIuwy5Q1v3JD6tktJQuvPx384FndmhrE9jMtcoWN7MOn0
	 ca08hyTUzBYrXMVW+XSQcqISaaqzb5ZDOr02bv+72gKAWtiC9fN2jPStELIjIyOHfH
	 tSTHEgSC6k4A2E9ZZ3CHyEHKoLnbXB4es0JayocX2xWijObYPnwvpQ6y9VxqfLBUm/
	 wiSXkgXR4XTYedws3I5yQEsOEXJWLAacGdatS9kY0MsT7htqK9QsXlHFd8akGpSGKt
	 SAKl0ECWVfokzT6Tc9S0pVxDByrWkEfmeH77QhfWDtWOG0ltKjamW9Oeh1OPC6YE5t
	 I/02Ey6/Lz4wQ==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] selftests/damon: skip drgn-dependent tests when drgn is missing
Date: Thu, 17 Dec 2026 06:54:57 -0800
Message-ID: <20261217145457.170728-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <4f8eb47e-e019-49aa-a707-f5954dc86481@kylinos.cn>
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

On Thu, 17 Dec 2026 21:33:03 +0800 Enze Li <lienze@kylinos.cn> wrote:

> Hi SJ,
> 
> On Tue, Dec 15 2026 at 6:58:20 AM -0800, SJ Park wrote:
> > On Tue, 15 Dec 2026 17:02:46 +0800 Enze Li <lienze@kylinos.cn> wrote:
> > 
> [...]
> > 
> > Why move the code?  It seems an unnecessary big change to me.  Can't we just
> > skip instead of failing for any drgn execution failures?
> 
> It's a long story.  My initial local version did what you suggest:
> used the status return value to signal the ksft_skip, and stopped the
> kdamonds at the call site, like this,
> 
> 8<------------------------------------------------------
> --- a/tools/testing/selftests/damon/sysfs.py
> +++ b/tools/testing/selftests/damon/sysfs.py
> @@ -11,7 +11,7 @@ def dump_damon_status_dict(pid):
>      try:
>          subprocess.check_output(['which', 'drgn'], stderr=subprocess.DEVNULL)
>      except:
> -        return None, 'drgn not found'
> +        return _damon_sysfs.ksft_skip, 'drgn not found'
>      file_dir = os.path.dirname(os.path.abspath(__file__))
>      dump_script = os.path.join(file_dir, 'drgn_dump_damon_status.py')
>      rc = subprocess.call(['drgn', dump_script, pid, 'damon_dump_output'],
> @@ -238,6 +238,11 @@ def assert_ctxs_committed(kdamonds):
>                  exit(1)
> 
>      status, err = dump_damon_status_dict(kdamonds.kdamonds[0].pid)
> +    if status == _damon_sysfs.ksft_skip:
> +        print(err)
> +        kdamonds.stop()
> +        exit(status)
> +
>      if err is not None:
>          print(err)
>          kdamonds.stop()
> ------------------------------------------------------>8
> 
> There's also an almost identical block in sysfs_no_op_commit_break.py.
> So I factored that block out so both could use it, and put it in
> _damon_sysfs.py, like this,
> 
> 8<------------------------------------------------------
> --- a/tools/testing/selftests/damon/_damon_sysfs.py
> +++ b/tools/testing/selftests/damon/_damon_sysfs.py
> @@ -19,6 +19,14 @@ if not os.path.exists(sysfs_root):
>      print('Seems DAMON disabled?')
>      exit(ksft_skip)
> 
> +def drgn_available():
> +    try:
> +        subprocess.check_output(['which', 'drgn'], stderr=subprocess.DEVNULL)
> +    except:
> +        print('drgn not found')
> +        kdamonds.stop()
> +        exit(ksft_skip)
> +
>  def write_file(path, string):
>      "Returns error string if failed, or None otherwise"
>      string = '%s' % string
> 
> --- a/tools/testing/selftests/damon/sysfs.py
> +++ b/tools/testing/selftests/damon/sysfs.py
> @@ -8,10 +8,6 @@ import subprocess
>  import _damon_sysfs
> 
>  def dump_damon_status_dict(pid):
> -    try:
> -        subprocess.check_output(['which', 'drgn'], stderr=subprocess.DEVNULL)
> -    except:
> -        return None, 'drgn not found'
>      file_dir = os.path.dirname(os.path.abspath(__file__))
>      dump_script = os.path.join(file_dir, 'drgn_dump_damon_status.py')
>      rc = subprocess.call(['drgn', dump_script, pid, 'damon_dump_output'],
> @@ -237,6 +233,8 @@ def assert_ctxs_committed(kdamonds):
>                  kdamonds.stop()
>                  exit(1)
> 
> +    _damon_sysfs.drgn_available()
> +
>      status, err = dump_damon_status_dict(kdamonds.kdamonds[0].pid)
>      if err is not None:
>          print(err)
> ------------------------------------------------------>8
> 
> But, there's still a problem you see.  drgn_available() can't stop the
> kdamonds, so I had to call kdamonds.stop() outside it anyway.  That's
> how the patch ended up the way I sent it.
> 
> So if we exit(_damon_sysfs.ksft_skip) on any drgn execution failure,
> the kdamonds.stop() has to happen inside dump_damon_status_dict(),
> which feels a bit out of its scope.  I'm okay with either way, though
> -- happy to go with yours.

Thank you for clarifying, Enze.  But what I am suggesting is changing the drgn
error handlings.  E.g.,

'''
--- a/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
+++ b/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
@@ -51,7 +51,7 @@ def main():
             dump_damon_status_dict(kdamonds.kdamonds[0].pid)
         if err is not None:
             print('before-commit status dump failed: %s' % err)
-            exit(1)
+            exit(_damon_sysfs.ksft_skip)

         kdamonds.kdamonds[0].commit()

@@ -59,7 +59,7 @@ def main():
             dump_damon_status_dict(kdamonds.kdamonds[0].pid)
         if err is not None:
             print('after-commit status dump failed: %s' % err)
-            exit(1)
+            exit(_damon_sysfs.ksft_skip)

         if before_commit_status != after_commit_status:
             print(f'before: {json.dumps(before_commit_status, indent=2)}')
'''


Thanks,
SJ

[...]
