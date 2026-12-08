Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796771809;
	b=XPR3Bxf8l6l444ydGNcc89vrU1Iuohzw1/DH4zVsP3l6/xXPNh6o+VT9TLyEkBdh1de4
	 T7yt0PdK5gNv3Ww/S50RI1Z7uJQjyg4jSVvE0lr/vx1aHC7Ol6WUlfI+C/jIZEvfehLU/
	 ec1y5OYJ3IOdXoPHDAfhgcT67kXAuhRuEfqL1EC9gc5xqMqYha4HzqiahN6TJBnm/8/Wh
	 OAWdO6R51k5s9OP1bMB8BkLdiJp04rgGTKtqiXIm2uCUD84NhOEu6coojv/2fEHIq3wOt
	 lK05YDV4evYtSVOi5HnpF3KhR+25FgYCJR/ESv+ex7Fyc0XOxabak/hjlpd4mtA/xlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=iTqkDmtzWPodczf2SGiQoWmGaTJxfyBDJUgc2vffETc=;
	b=dII4ZgLb3f1yJhdqJbew8xKSCyKONjANx24z/tpkHZZ+TFgAt6c+HF20DV9zhrChcYNC
	 /0OiRW0ZuwEZPoAyWCzjcTN5opY6FaCzph/vC7SZ+ODHb6lPRs8E28ZimmOst1jbPMfbQ
	 1pIyeSI+G2oJlqddYMq02ApqIUZVcPSWQb/vjomDQY70j8pVtRFaevF3hx7G4jI4EYLeH
	 E+elAj3Pgg3kvU8hT+YyCiyiu6NyLItZDfL00IUEFNKVIGAYQr7Ck0/TQt0r/+wLBIXkj
	 iaxnqHq6cLesGaMNU0g087+FzyTpebXwXqIjTfy4lT7rz7lSO/odWthVtqxkgyzP2hA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crusoe.ai;
	spf=pass smtp.mailfrom=crusoe.ai;
	dkim=pass header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=QZIBx7Ul;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71AB9606A31D
	for <damon@lists.linux.dev>; Tue,  8 Dec 2026 23:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71AB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=crusoe.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crusoe.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=QZIBx7Ul
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so2339871fa.3
        for <damon@lists.linux.dev>; Tue, 08 Dec 2026 15:16:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796771807; cv=none;
        d=google.com; s=arc-20260327;
        b=m9ljnWMAAtLQV8TfaZXXhUb0YfN7KOOwS/M4r25zt/nXDcx1AJVHuVsA585h2qDira
         rOifFWGV8UTPFPYhi6hHOzNLUkQdVOtPt43Z8kQgHoynY0TxHbX5HdovtIsdmxxbgUj8
         ZjVdrfK1Ow3XTQeOq/QPXzhq2d+CGE7QY580Qd/G+f2ybg3nVw9uevHJbPJ8RcO+/did
         hkKKsq70/OcfSukS28F52BIJSVdGSc9cq/+Mh84LQT5oBnCF67fi48DOD4cVhvEZWjF5
         ti1hy7OOn7+4Qe7C7HeHUhPyAnJr+KYSHmZThNosXvRfnyScj71cK+FRzzU8vn+ZvxrU
         8GJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=iTqkDmtzWPodczf2SGiQoWmGaTJxfyBDJUgc2vffETc=;
        fh=HkjcrZMOvoFNKKpV1q28Bn5td7GpddIm+6Tpm4qwAhQ=;
        b=P7M7dPBqFxl6uoBsDZcS1t+BSuYuPiYKY3EsxDiq3KMUCMw30PrrLyKbTeKpymhOCQ
         CfjZ8ZhzDn6LP9KghGMiFJ5Y3V1ZBAEiIt6boKdr0MOMHFHuoNQLWL3jWEk9//lPdqPT
         TQWEL+Bvqx0l5NzSZFA2A0jzzxM38S164TGEGFmxUZxgCiNq27co5eIP3+l88wrcU0jh
         QwVmW+xYShlc5nSU63Aa6RS3EeGhaKH8+9CfDleYxN3IRJiokLofopCB3xLh7UNkix4W
         rq1juzrasaQqa8rssqDqWUE8zeNLc4JzSiZNJda/GU/S08cgpBFmP1E68KZfyqEEW+6u
         HHgw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crusoe.ai; s=google; t=1796771807; x=1797376607; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iTqkDmtzWPodczf2SGiQoWmGaTJxfyBDJUgc2vffETc=;
        b=QZIBx7UlQuF7inBGV1xVkD4ese9IggCbaDWdldOWSQi8/HX8qXQqBBRqZKiOO6fKcM
         PcIJSjomShQhhHSOwjIiHEy60Z7pRe9EBrbIuRrYzk5ja+gei6Nfh95FyXsc/GftQuFW
         BtbsonWw+Zd5AyxJgUWeY9iXQ2HJXWl2x0gFr0LOKD52dkrLMVyCTmZdt3AfJtoxuLTz
         Wc/XpCH/oc5vpkaieUb2hJ9ay51CLjHWiNq8yKmEz2iG8wrIpVVWV4jOeLEIRyAclGGb
         4hyUCVO6jlwzSX3Jor4jhYc3Vs1FwKZ7YzvrbFIxlREhRtoSiIbO5z+6bMDwzwNSfu1k
         IhxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771807; x=1797376607;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iTqkDmtzWPodczf2SGiQoWmGaTJxfyBDJUgc2vffETc=;
        b=fjOQhBKiNRtpVVFOpFZGGvq9joyMDXt4x21anYi6M0YwYpAJzgbFkfz8rAr4oF+3wN
         3xDjmseDtlf8bdr4fVEogu8utwXBUI0lIP9GwSqL7KbF1ycBo9se0g0XSwHoObMuOKzI
         nbS1EcV2stU2D0gXXDj/vEbPHR9IytdgZJ2DTnDJVvhADBouwXIV6jTWLrrq+NPRsdOJ
         BG0OqwZmkGy9mohEIDkBNFQCVNbBfwZkbw3D7844Cw0V0ZnUuZV5eqqGOQ+QGr367a1x
         HqCVEPqSX/qGMewuVIZOoZTR4Wezyrmqla/RJzX5eWBlVZxXS8j57SkIHTwP/sF4RRDF
         tm9A==
X-Forwarded-Encrypted: i=1; AL+hErEjoIzPFOkZZpOEcdNvn4tDYsJTDmJ8ytbCOAnrQh3BWVCB3tAMPc986hqWpCvMA4sreKSJmA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGaLyJyfoEr8AJCr8GmZ4/JmXnpe/4q4pKpUKQtWZNaVN1guSfY
	6RZ8nWqyyRPiPmWjbdasEbFumBwSAUszoJltmTrmp5Tw9E6/XXA3NIloCqzwWiLy1FAI5QbiV9F
	l/2my+tAew+Zcaf+4w/292erOirvnMvMGEAl0RC5EtQ==
X-Gm-Gg: AZFdTZdJBK8fdri18r+ia0/veO62stc6yhtMIgOeCwZBWw7gGwa6GjscJza00MTrfZa
	P09CApwkuEldBqLeOO7q8Y9UCpdTfaS2jghtbbG7zyyLzPLB0s3dmdzjU6HpT6lyZoLqYhP8dBh
	JqoSkT+WVKdhJn+ExJa+loGtRVMCeqE3cGR0rsvPpPWUAXZoUSM8Za/xn9C6WFJUFSdnHNpsxph
	oJwrsFYy0P9DC1bkEj8QL763BjaGjKn30hTTbVTUtjsmmC7kqsgXfAy4tQJvIUmj6JqyA5vy/8A
	StLZYq+UcoWbqrwo9iwLTca1YhUaoUJfGB+iDhWe6MMzD2HAhmGPqBCeEMJoQPREEQcsszz0xdR
	jbk8+MqgrTqEPZ1HQ6kcLdHKzLRzII2AzYcGR178HeQ29CrjoJTz5oyowkjE=
X-Received: by 2002:a05:651c:b10:b0:3ae:64bc:8182 with SMTP id
 38308e7fff4ca-3b04461b6f4mr2259071fa.1.1796771807678; Tue, 08 Dec 2026
 15:16:47 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Arijit Desai <arijit.desai@crusoe.ai>
Date: Tue, 8 Dec 2026 15:16:35 -0800
X-Gm-Features: Aa3M54qMgIWPX_med2f2VIWyuH5YaH8xElVT3yYbdwoAf_UBbQb5w5Ohw_7kIus
Message-ID: <CAFb32_CnxpWywxFYmhH5BZqxx1CoYZ9XmJtDWqyyCm5TsN6dUg@mail.gmail.com>
Subject: MGLRU: memory PSI misses swap-ins of repeatedly paged-out memory
To: linux-mm@kvack.org
Cc: hannes@cmpxchg.org, yuzhao@google.com, ryncsn@gmail.com, sj@kernel.org, 
	damon@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Resending as plain text; the first copy had an HTML part and the list
rejected it.

Hi all,

I found that a DAMON memory PSI goal never throttles pageout under
MGLRU, but does with the classic LRU. I'm new to this code, so my
reading may be wrong.

From what I can tell, PSI counts a swap-in only if the folio has
PG_workingset. MADV_PAGEOUT keeps that flag only if folio_test_active(),
which seems never true on MGLRU. The classic LRU activates a folio read
back from swap, so the next pageout keeps the flag. MGLRU doesn't, so
repeated pageout of the same memory is never counted.

Test: keep 4 GiB hot, page out 256 MiB of it and read it back, 3 times.
Value is cgroup PSI / swap-read wait (bpftrace); ~0.45 means all
counted, 0 none. Median of 3 runs, round 1 / 2 / 3, mm-new 7.4-rc4:

  path              classic           MGLRU       MGLRU-FG v8
  MADV_PAGEOUT      0   / .48 / .48   0 / 0 / 0   0 / 0 / 0
  DAMOS vaddr       0   / .41 / .45   0 / 0 / 0   0 / 0 / 0
  DAMOS paddr       .47 / .48 / .48   0 / 0 / 0   0 / 0 / 0
  DAMON_RECLAIM     .27 / .35 / .40   0 / 0 / 0   0 / 0 / 0

Redis: 10.6 GiB, 64k GETs/s, hot 20% of keys moves every 2 min. DAMOS
pages out memory idle for 30 s, with a 128 MiB/s quota, alone or with
a 1 ms/s PSI goal. Steady state, 2 runs:

                               PSI        swap-ins   paged out    worst p99
  no DAMOS                     0          0          0            0.36-0.40 ms
  classic, 128M quota          8.6-9.7 s  489k-518k  103-104 GiB  0.88-0.90 ms
  MGLRU,   128M quota          0          464k       102 GiB      0.86-0.89 ms
  classic, 128M quota + PSI    1.0-1.2 s  81k-83k    4-6 GiB      0.58-0.72 ms
  MGLRU,   128M quota + PSI    0          445k-575k  98-101 GiB   0.86-0.97 ms

Is this known or intended? If not, is there a preferred fix? Happy to
share the test and scripts.

Thanks,
Arijit
