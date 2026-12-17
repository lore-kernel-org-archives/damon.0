Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797474263;
	b=sy5KT2RSfwF/3yFJ/6f6YoECRldzzBD3z+zWAdM2juCZ7B2tXO9tHkdNYlPqFRsOZ2lN
	 KSvwMNRjSEPNPinUJ86xCDuv+ChASE0DleTJbacEcpaytLlzMPjD73CanuPk2JjNDqsdz
	 JNWovFMW9y7eitgF/F8kvYzTy1viecHsycm1YF7FnoKAG8XAUfabeHw94ngFkG2m1StLr
	 1Fu5b97GDAw0zEGBKn61q0I4Q0OaZnrvkou8OMB4+xGWBcQDAfqoohMdjeZtvJ5sMk96Z
	 a3KpDJRGVyxIRUfZWI3dhlweEqZt1hho4doMd32Ac9DOOXWvL8CGsWH16D+FGudgkyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=UwU59UFUcChy1VVvlhESvAwpITQdsD4TW40IOeXdwbQ=;
	b=h/eQIPxLpO5MzjHSMg4yg6qLCtcRphaI1AUfWVlfoFNC13I5wya2WVtNLI/hsWSCUXlA
	 I7654QymxAu8ckFVm1GutiRv/4IfH3uuwyTdNUKDSSGlgnBCOiZkZO4pSnjJgkwM6tkss
	 f+w7w70CaDOYjK4msswmWY8EAcKV3WLQQRBhXsRcXLEvuKelInfltwnejEgMJRp9VxSzC
	 WC+eYEjVx3epQI/VwvCZrOdsxjm9HWC7IM8K9sJKx8WF1iElP2mVW3b+G5tm34m77JRIJ
	 3wti26nHB/AufYsD8KzKb7nMIUdF1qK82VG93U9B7bz+Efy5Xg/hojPwoee1qjOi/6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkdwnNYI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461CF606A320
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 02:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 461CF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkdwnNYI
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-680a563013bso33113d50.3
        for <damon@lists.linux.dev>; Wed, 16 Dec 2026 18:24:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797474262; cv=none;
        d=google.com; s=arc-20260327;
        b=djWjTlVtbcNdVN1U0w7eG7O6BQR5rOSRWNiJpRJWNUlf1bwlG9oQeu0J2eeu00Y7eB
         OPSaoPPVvt/9i3thglbmgFREb5NGGuipPb8Gv13BSUj1FaM+Gw8esCTmEplYFbgOqM44
         aMPvhIz2bZysgVvC3C2b4EmEkiFm6PB3K00+iuA+X3tYjfTBSIV1RraSa7bhv/PyGPZ3
         JXMEKpkAvlFf75i2HGv8oIAOfVirauPGw6RcFHtvDhbsZB34ZC3bMJz0KAI0t1APjcxE
         O374hvDnRlhgBYU9ecglq7N8gIn4IpMv9C5WMIdICmPujPHpTlsB2M0aKKEl4V+1e7R/
         G4Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=UwU59UFUcChy1VVvlhESvAwpITQdsD4TW40IOeXdwbQ=;
        fh=dShWKJRSsn6t2ChmYc1UrLefWeHtrMeOjWdih5u3Mks=;
        b=DK+qXS2tZC5Kr/gnIH6poEg5aRs07FZo2SN/P3/D94Tl5k+Ut4C2/nxGjpQ6jxyTp4
         XFuVDPF+dehoj3C0FO+EcDbyBK9pQgSJRM46MoIOJJToF8vC1cmk9jo4HTUqUnd2db7C
         s50zFhRmcHZ0wW4E4LHNUBumO5OwP82EC94NA6GoGgKEkLimvm75HzYPrqkFdhSoD8Sw
         QqneU3mtGYd3XtIU8sRZovYMNSSyHpS72o0WgMF8ANHyAVzxM82J2lii1RXxGn9OR82z
         NRQ4OoL3J9rposLOsK8bPR66XA0nb2Vv/DrXt+oK6BH5/8mIyKoTIdyCTUt/3UKI0Vbx
         mhHg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474262; x=1798079062; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UwU59UFUcChy1VVvlhESvAwpITQdsD4TW40IOeXdwbQ=;
        b=HkdwnNYI064zd91CDASr6fP3MPr9WCjwjJ8fjeKB8Og12qtTcXMbRWV1Bk+xFtqPed
         18YHF5x0zh0pCGzagcY3UFtQR7jb8r7xp5s5BhdtqKxzJm3eK3tD6NW2LxF/YEW3Qkvr
         /AYUIVcuElxh30N4nFFJJd+OfmbBwdyAnOyThrLKLr1Bh4Oi/bXfzQLx9rY3Wo97ACqY
         H1zGcFqYM1pDCk6nWV1Grg+dSZZkk34q9yn2ajtIE8AxOanXM2nb3DONVXyH7ZJZAtMj
         XsbHzDdsVwHdT8QJUOZvvYhssNS9PGtADbF3Ny+WESPLrG5fr8u2OaXzA40OkUd455AC
         PFXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474262; x=1798079062;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UwU59UFUcChy1VVvlhESvAwpITQdsD4TW40IOeXdwbQ=;
        b=ZVEwjpuE+4Wdew3q4WPyeczN4GWEUENTxRSwQm5TcjlUCq4Si951SEWa2CBZzeQWcB
         Ed9L5PoobYvTrn4Lrsc2Wn8nUQyHWDvflerUDi3J3y5p8XBfxPTzbBVEwGNwur5endqd
         XyzcxEg9omIDcyg7TT7iVHUtUCcUt7y4V9YQkKBL9foF7BJaB6Fpgs30Di6z1fHWRM6S
         UF51C7rF24EWPGMnkog/46pj4Tp/zDCIcMKODBvSKBkp+t01XbuzPK8BmEztxF+0ocfo
         PxjSz1GsSXCpuavY+WkfRYceKtT0lK3scv+KbdFKBn+wZqs4BPQ6p6nwfAkH6i/0BWrC
         5wzg==
X-Forwarded-Encrypted: i=1; AL+hErHTnvgTuQYPYN5fohHSTon9W6aatDD2DA+Rp+xE5Is6Oh/YE9qtuBW50IekYQci/rgA81WAXg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEEM5yh6p1kiwHDqp5fCydfLNYGRop7eJmaUKrPLPenErpgDb5r
	S1QRUvZvcg24YYaT4rq0YukGtLxHpyqDP72mOfUHn3YYfTn+B6XQV+vPEl5FuBUWBzCXH52dbmF
	IMItuzvZ2DNTCm0gnC1uFDgTbVRmANpo=
X-Gm-Gg: AZFdTZeTuHKg9uedLobalE2d6uz2mnUPTogwZG/KcjUfukQfRrBsd4efh6tUdRnl9Sp
	YLEs0We4oyB1VvLVviGHWxdre+eglGip75F4a/TJfExQik2LpN6MGlbrqSGzdlcwBycr/DjcyJS
	HIoCHdluscfqluTSE2H8T5GJDLaoXo7Es6F4l3rkKNshwO6okdIleAJfo/SnPDc31q9XMK4F71S
	cJ0yGVnAK8aYWwcR+IJrUiXYeyOOi8+OV8SkX9HqHIcPAeEFYbBC5bA/1f/+CCRvvHlRCaHmALc
	hvjfbz+NvvhxVQDHNs/W3Tx69h7V4MuLlgslCUr00rHTqLFM8tTTi7XKvvEcdWR/Ig7fyo9L3Ve
	A6wTf9iFs3R2llik6w6HD60izR8OMTCcyzA+C50rvXYCK6SUbgNQ0WyOa
X-Received: by 2002:a05:690e:b82:b0:680:6dd1:5fe6 with SMTP id
 956f58d0204a3-680bd62b465mr305062d50.4.1797474262047; Wed, 16 Dec 2026
 18:24:22 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 18:24:21 -0800
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: cecwxf@gmail.com
Date: Wed, 16 Dec 2026 18:24:21 -0800
X-Gm-Features: Aa3M54qUETb6d_4_dp32m3LykVCHfq-Ew-1nA9OkVmzZl9co6UaMMWcWLoGTdzs
Message-ID: <CALp19vetRnyis9hqRE-Mw0FXjYPn-0zDZXoc0xiuJ6z-V0uUXA@mail.gmail.com>
Subject: [PATCH] selftests/damon/damos_quota_goal: fix false passes
To: sj@kernel.org
Cc: shuah@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev, 
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: saiph.wang <cecwxf@gmail.com>

If access_memory exits early, the test can pass without checking
all quota goal scores.  Fail the test if access_memory exits with
an error or any scores remain untested.

Fixes: f1c07c0a1662 ("selftests/damon: add a test for DAMOS quota goal")
Signed-off-by: saiph.wang <cecwxf@gmail.com>
---
Testing (arm64 QEMU, TCG)

On damon/for-next 40075f344d27 with DAMON_VADDR and DAMON_SYSFS,
all 51 DAMON KUnit cases passed. The real workload passed before and
after the fix. Replacing access_memory with a script that immediately
exits with status 0 or 1 reproduced the false pass in both cases.
With the fix, the test returned 1 in both cases.

For the full DAMON configuration, mm-new 4e808629daee provided
folio_clear_lru_refs(), which paddr.c needs but the for-next snapshot
lacks. The same 12 of 15 selftests passed before and after the fix.
Two tests (sysfs.py and sysfs_no_op_commit_break.py) lacked drgn in
the guest. The working set estimation test exceeded its error limit.

On sj/linux damon/next 8b95c5243756 the checks need to go after
kdamonds.stop(). With that adjustment, the three workload cases
gave the same results using that branch's selftests on the for-next
kernel. The monitor was off after each run.

 tools/testing/selftests/damon/damos_quota_goal.py | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tools/testing/selftests/damon/damos_quota_goal.py
b/tools/testing/selftests/damon/damos_quota_goal.py
index fed033a0afdf..2c5e4a825edb 100755
--- a/tools/testing/selftests/damon/damos_quota_goal.py
+++ b/tools/testing/selftests/damon/damos_quota_goal.py
@@ -79,5 +79,12 @@ def main():
             exit(1)
         last_effective_bytes = goal.effective_bytes

+    if proc.returncode != 0:
+        print('access_memory exited with status %d' % proc.returncode)
+        exit(1)
+    if score_values_to_test:
+        print('untested quota goal scores: %s' % score_values_to_test)
+        exit(1)
+
 if __name__ == '__main__':
     main()

base-commit: 40075f344d27515e6d6b9ed54e22d6b0de0d0b66
-- 
2.43.0
