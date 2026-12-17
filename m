Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797486665;
	b=yF5qY5rmVMRnF/WHR+IB0+TpU3pPO8d8RHkMC1bA0COimKcKXjdp53mjWchhFG3AB4CM
	 zcWgoCxVw3MXQLZWg9qbfK539FfXDse0wwfxDT90/UdP3dutazSquGhnu4DjdYAP2gcj2
	 +gLIa7ThZSaVVLWxxo1KGS8GKPxZSEWBXHVpfX03glVHKN9LAuR2ut2iRMhqapXE8Rr1D
	 n7SHGb0WIxHT4JNzBOT84cBi5vKPqs1GbwPrySN9ZxVBtRvfjNKoQht6pUWzItTRiKsEI
	 ln2U49jtH6fib4QvuKu4pQXgWDIY34F+IgAvfgXRqhP/Vtaswal1tmv4GXsxjLDWtAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=IniJEWZsbECSW6bObqrkFBj/fca8J19CosmeX/PChrQ=;
	b=LH+T7e2/GBrhARstR3XeEipChJgyczBMuMFY1FX+d/M6153cTWuL4f4o4YyF861eMQd3
	 zMF3FAoI/PFkogoGdl4URBXuSKWaE9eXvvGC1pmxf7+MfghFjD3faY2SGFwactVuFqthr
	 u55d5NWMaiPWlZ7DDoFQ3CGoG/2iJsITTsjwpF/2XIHkHytREFIMb/3XXSaYDJwM7xRQE
	 KqynzUa2AILsRjtaWkIZuQF6Z/a9XG4IzjnRHCAId2lI2EbchPLu3q2uU69nP/PzAurbn
	 M2YYNc9/a8aO+s5ErRDNHxiCeJKfOV+EvwMJD+1Qhr3qUBO/MPpMtCkPFRfgMpWNulg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pB0SjTeT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1E4606A320
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 05:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E1E4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pB0SjTeT
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-680abd73e24so69992d50.1
        for <damon@lists.linux.dev>; Wed, 16 Dec 2026 21:51:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797486664; cv=none;
        d=google.com; s=arc-20260327;
        b=bx1d2uwDT/HNDkboh96Q/8yLZNLLOeXt9EQf2XKzDh0EoWINyGYV5Q7dO8XJhYbWnj
         YZ5Jc/GlyxHyNyZx7f54C5JXjxusm4kz5EAlc2OnTt03lC5DI2YELPzhR8zSDbZqCb2p
         dFubrdIF1h0Ork+ziOFGpDd2dsp8Yt27P1JscTq1l9Eos1k7zmkQ8QiHq4lI70jcsVcf
         StUPrHSfTDTOI0OKQ97tFUteYcEL1meoohmhOvDLty83RbXSFTRq3vKbpPD5mL0YV4fQ
         DqdHHuxmpNE05n6temYJ1teQs6TqdR3zaP/rWSEg71+nwfUpctOaWbqggOvnqRJm9qRi
         tDAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=IniJEWZsbECSW6bObqrkFBj/fca8J19CosmeX/PChrQ=;
        fh=GVfAab39KLjz6waGQ1pAZjEURhoOKxvtRum539q1k3A=;
        b=JDdJxcdAzznlITwIZxOOlsylY6aoJRAimoOXOdmxVb3O2CwqNyKykCCAOCw5W8joLU
         XwwXBIOwBf4b+CpW7uXzN4/spwboLhoFqseh2wRJkGCEYaawDofgUp5iu9WMaPt91Q4m
         RBpOxxhv7xaWDDUkcNJd608Rfra/aoY0b4+tX4abR5xG6yOW61W9SptnorS3prcZuvSN
         4qje+RE2Pm5pTlNZnEoYj8n+kIJE+6M+GP0Ha2t+6MzkhEI8ph9PVX42bDHcqR/dDlRF
         H9LBRjL7PvbXVOzS77ut1zx/etNvoEaXQMBVcq5g34IOSS+nQ4VMd72m+MIhZfTvvoYY
         6Xtg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797486664; x=1798091464; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IniJEWZsbECSW6bObqrkFBj/fca8J19CosmeX/PChrQ=;
        b=pB0SjTeTWsNOa8rnbkhw/8WqWo1w+p26qpGikwLJUkqa46ePWo4d/XtzBWj5cL8c3z
         EgMPwTwOHgYr57mcBrmTvNy1WqJBGDmQzcpoNbqRaMcXZQZC9iI756tAU8GL0ir5oKR5
         cta5NodmkZHcAqtsCGdJGVt58eBNbUQ0mo3Oa9KRqRLJHH6INGjnfBzI4wNijy1dmbpG
         ecA3Ze/6n2n1+W5zPd6JgElFth+TDFA3titc/5HxssO7O53Tqyl1eDT4a4zyI0gg4Qg1
         dHugM4OBEtuEz/pl2jbBHc5WswPYqRDa0x9rcXkHhz6XRiwbsesvaMJ3gEv2M+fweGV6
         6EVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486664; x=1798091464;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IniJEWZsbECSW6bObqrkFBj/fca8J19CosmeX/PChrQ=;
        b=hAytKA6kAkS6K0IuPpGQUatfwNwt9qZynhFVNuIVBUGmGP9JqDdtKK8gCXnzOksk/q
         zciKhGpxpQhiFEU57Ew+3ljF3VGTN+M0b+qVg1TVMPXoUoW5NQvNi5pIRszJuLdCihiN
         JcOns8OETPEHN68FltxpirjjsCcuFn10l2S+DmPwU5iGaaPB7x7MBOurFOR8zn/URAZI
         4WoADj7ttM9LpgLBruAWPL0RLlN2HrZ09EOTwKs1qUM5ErgXcPNChcvYRlHL8pvCRW/e
         tzpIhP5eoJmJRKAqvy4sUO3EIfzmSWaO9K3za3hnXhtRDPH+kT9zAr4LqUXC2JK2PaUf
         QCYQ==
X-Forwarded-Encrypted: i=1; AL+hErFXRgOpkFfPg6f2GL5VsOAbqW9U04ZsQbIpydtkxedU3Nm4N7D2elhnSxCF4nj/JSyZ8MKCvA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEVnbMBPfnx1Ia0OhfaaRVkJpFkCovw/4NQRUgoL/6RyP1VcU8B
	CRfWDrejCSp19XIbRQK2FzL9oV36ws15BHZmYWSFpNzNdlpdaeXL3KvODVc02vokRC7d0jn5txJ
	t+OBDLGSJVVCGdwdm6h1Pk3mr9FDk4Rk=
X-Gm-Gg: AZFdTZcce0rKipJmeCyRXkf/b/MhRdQdWQq9e1UZuRch4S5K7sHeLHzrrS0biUAGxpW
	Y6JFAGFkcuWiolYphEzee0qYR1gBPI/sBK8rO+G3QgaM5YXz6O5qN8gUIP37LrOtaq415nP4+9M
	Hw71CKcdDSGwH403NK26INYA8MgymlANdmuUE32z2hRo+wKVa0sx26c7i3AxGpAu4gpyN/73iZo
	ANqGhmCFKArOhPtxzqdnErnF8WxPWecE96y/sfapbYOX1/m2dZOEWlfck2A5oP1t30Z3+QSKMow
	qJ9/khshTYLsGuuXnK1NSp4cv1tXPIUrGVZkzR1V4nWcYotzmRV93uwTrciZYCiXmKs/WTkcLw6
	mLM7iF4o3+4JPZSn2QAKXJaOqRfTmx5lH0teU3weLPRhUO8Q6yRbxPP/T
X-Received: by 2002:a05:690e:1202:b0:680:c374:8ea0 with SMTP id
 956f58d0204a3-680c37491damr16324d50.1.1797486664583; Wed, 16 Dec 2026
 21:51:04 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 21:51:04 -0800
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
Date: Wed, 16 Dec 2026 21:51:04 -0800
X-Gm-Features: Aa3M54r88dWou5DMv8-61JdOGBA-7rJLOm3obQrWKUHu0GoqOpnee7BRfTCrocA
Message-ID: <CALp19vf6zng32xdyXhDMGQWjuUd=KSNQ1bWXOyYHBX_xZTciHg@mail.gmail.com>
Subject: [PATCH v2] selftests/damon/damos_quota_goal: warn about untested scores
To: sj@kernel.org
Cc: shuah@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev, 
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: saiph.wang <cecwxf@gmail.com>

If access_memory exits early, the test prints results only for the
scores it checked.  Warn about the remaining scores so that incomplete
coverage is visible without treating it as a quota goal failure.

Signed-off-by: saiph.wang <cecwxf@gmail.com>
---
Changes since v1:
- Warn about remaining scores instead of failing the test, as
  suggested by SJ Park. Drop the workload exit status check and
  the Fixes tag.
- v1: https://lore.kernel.org/r/CALp19vetRnyis9hqRE-Mw0FXjYPn-0zDZXoc0xiuJ6z-V0uUXA@mail.gmail.com/

On arm64 QEMU, the normal workload checked all four scores without
a warning. Replacing access_memory with a script that immediately
exits with status 0 or 1 produced a warning in both cases. The test
still returned 0. Injecting unchanged quota readings still triggered
the existing failure. All 51 DAMON KUnit cases passed.

On mm-new 4e808629daee the same 12 of 15 DAMON selftests passed
before and after the change. Two tests required drgn, which was
unavailable in the guest, and the WSS estimation test exceeded its
error threshold in both runs.

 tools/testing/selftests/damon/damos_quota_goal.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/testing/selftests/damon/damos_quota_goal.py
b/tools/testing/selftests/damon/damos_quota_goal.py
index fed033a0afdf..c5d3dbf29e94 100755
--- a/tools/testing/selftests/damon/damos_quota_goal.py
+++ b/tools/testing/selftests/damon/damos_quota_goal.py
@@ -79,5 +79,8 @@ def main():
             exit(1)
         last_effective_bytes = goal.effective_bytes

+    if score_values_to_test:
+        print('WARNING: untested quota goal scores: %s' % score_values_to_test)
+
 if __name__ == '__main__':
     main()

base-commit: 40075f344d27515e6d6b9ed54e22d6b0de0d0b66
-- 
2.43.0
