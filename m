Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.74
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796377794;
	b=xxvrMry7Inw0cmeQtnJ4UWJKXHACCkd0WXsaD3q9VlW6SLqQFpYPImD0sjDx66EgrhMZ
	 ROjK84wwYgSnHsZBDg9IzUmi7/RPvpfcTgXZ+g8RgYjexD/0JE4howFPVZP3NMOSd56Qm
	 2EyfcNNo6BryNJRSLn/op1S82AL4iOL3E7F0rOlIU58bhXsOb9ULn3XD4ltnoRASWf0lb
	 c66FgjEs+HeESocCLbSVJzaLyuW2qE7joE++ph3r3IR6kkD3QS3xgMr+4XtWR/cLObQlK
	 9WR4dBqngExiDb7T2Odo6H1Vdt0+n9K+WbgLVRFW15t8PeitZPMMHqXYFJh4M7/5SUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QbDQ9XFtxh587AM8YFsCLb4DApeu+jvS+cH0vt0r6aE=;
	b=nmV3WbhW+6RTfOC52W+vGcihs2FZpC5tSHNmoIZvFMC8ATfUcIyy/SZynsrSyj8TLXEZ
	 HPN17Ui1e5IquZQt5aeUFIEBqIb+LkkphZU56pF2hrjt5IJG591DnSTF2TgLyqlZhwH1V
	 HHxHLjaIFzoG809xSiMpaQdquP/4pDVbnXxtjQ7tUcYFbcVcpobSm8VJq2CFXtqGNMLWk
	 I4MRpKiu+3CByJhvMHUlvOtz+JufUe97F/Syq+zjkNKWMXsLaTfznl7ZdyGBtMwx98Fr1
	 U9+Fbx828fq2cZugKtE9LOiQeBDToSmpeHgSmgucYUK5FqT+M2KL17huC0HdHeq9WyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQCsaOV+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.74
Received: from mail-oa2-f10.google.com (mail-oa2-f10.google.com [74.125.231.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD571606A32C
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 09:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD571606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQCsaOV+
Received: by mail-oa2-f10.google.com with SMTP id 586e51a60fabf-4ae5a7c2df9so538385fac.1
        for <damon@lists.linux.dev>; Fri, 04 Dec 2026 01:49:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796377792; cv=none;
        d=google.com; s=arc-20260327;
        b=RFOVe+wZnkJWvRl3ps1zTzASTen7NhVZVMefFYAesigmQOoI9tgm/4hhrUiwh33w6T
         4IhCXQL9ha5BdFoMugreO3vqC8aVIO4KSpJOQhGh5OSOeGIJZjqi6F7LruuEwaCIdBUL
         mT5/h00Y6AfQV2EVWMETC2JMk6CB9rERAE1dPnqhkAIm9G5xWLpDUKDgKazRMplNEK7C
         8RVR8HLCWztLANX8zo6xcRk55Q85IYMpaht2sTZPL4XkLB0+KNJUG8p5En6A4Ukz43Ti
         P8x8bUD++zqLxJciNHgoJW/4eTJsE303Np3xpq3aDQjjymqSz2FNLvZ9YnesJM8qRbwV
         qDPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=QbDQ9XFtxh587AM8YFsCLb4DApeu+jvS+cH0vt0r6aE=;
        fh=FL6I20Taffy32hdo9Fx0NiTkWI/TnK1wr6dUmZDAoOA=;
        b=owV1gUQFyBb5C5dlM5c5v7XC2soNbA+S8/rzv/dH+r3vcTPQcsaDy1Vx+SZeUd7Ynz
         Xz+aJXaNXn7FmUnK9qtQ1KGB52T0wTtozlFqIG/0LWTDKQt1mkURvZQ+bAeztlopxz0s
         dZpYEU3IZkszihq8ifuxotSSYPKzuV1ChYT/UzawwL+hBeOU1z9clB4vYQPcBoi3rjzU
         shP84Xx4R1w092cf9XmZ16OPZqsrN4dVFJ556uBlFiNGp1tH9+/UdqBWKiUcaHl1UGlb
         On/THBC8K41cv4hYYp5TfCA0jcWgcImBx/nfOXy+8fxTRv8ednMPsSp1NNQCGtdx83id
         5WqA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796377792; x=1796982592; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QbDQ9XFtxh587AM8YFsCLb4DApeu+jvS+cH0vt0r6aE=;
        b=dQCsaOV+3JHKxUjgPm+UTZUeZ4FqEvjzWaZB1+MQ4MgcyK2IPX9V6xSmFkn6kNGSMH
         BA47eOoTNGdxjZxxjQldyD+4YLu0q4kvfnI0U8ZO64I2DnNfb8bv3Cz2ExPQ3I6cgt+j
         gFd8aJAHAAI8t7dx3IdcveU7Iy8EPy4MQ5yhkoRQ54xSTDMO74FKKggISvARbQDguoWD
         SG7gEZ5FO6q5fnx0OEYU7t5cMiySL0GQcwLLs2Ilph0AtvZtwOOmXRW5fbVSItlRQqWC
         4c0SgBdSUZkEw5LVgH1iWxClF5fPrRuw1NqMJ1Llep+eWAQTVX5kdcw8gJAV1AvMM75i
         mqOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796377792; x=1796982592;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QbDQ9XFtxh587AM8YFsCLb4DApeu+jvS+cH0vt0r6aE=;
        b=nKItXd+eavf9HCUn0uUfz1znICWLlseKi9PlnpldM+9YUBHXieNfswHPzsgcKYuANS
         zb5QWpMYpX7OI6H5pdZqDW1LAHjwIX6LvTMZaNWyUFJvSW/Uzb/vmSVZuAOxalrjtFv+
         B3A+7q2bNxSSREVrzYbkvwkR+kjgW4f1vDRtVCn8VNbiXeM+SuhcXALKsoiw7RLbV1qn
         BCxhzXnwXKJaqdAKvEHFfJSt93OsjyxP0/L+W0UrFO/KBXms4pbAcLiJF8LmqZ6sy/V2
         +KrTszHaiQ2ENWX9exKf71xpK2XfWX9kibRp10C0nlk+CBGbgvJ1goTGnt31fkQiCHnj
         ezqA==
X-Forwarded-Encrypted: i=1; AL+hErEksWSluVKJi6eU+IMwZGh9uywE+BQDVUZ0irrJD44Ff9n+QQU2FxTHKUpu5y73j87RDcM+1g==@lists.linux.dev
X-Gm-Message-State: APuU4Z/+3jL7uA0OUfat+CHwXOReVfhv6PP2vttVFhf9ubMvD/oxtf5b
	syMMiUwTFCCMHIT+wjVfRI/mPcuF8NO7phlmt0jVdHHVIFXch5zpyWNxzUY2ju9lgaX02+42gyh
	rEkj5eOtbJx61OpZPa4TWVkO0FbrvX3I=
X-Gm-Gg: AZFdTZcKft6DbmyV0rqgGJPN6Up5txLjXSFxo3JtOqUPlwrQZ9bk3ruBtfqEAtW6zM1
	4rrTC+hDMP6w9AmZvK08jxFGXCRvF67a8b1O5b7O+4f/oBZLWrdD4vaEKyX9GERMSXma0u7Bjzz
	FXczof9gkHoLBSOoKoDkDYHy/gNFop6119RFxbaPfoDJmxmsVQxQj0CKUKntDonO6bImJcDQQxT
	QqKqI9bVk3FLazwBLEfp5vWRSAaOfMay2oAZazvYTf+hFJPUGQUwr34MQ6g1ZbjDUBagRHyZXoY
	rNud71R+XeyFiBEu9teadggZYXkF5Cx5ZwC/2r9jSku6P1Kj+fr2Q5+oNOuGkcLY3iCxuN4Q4ir
	XHrtt/SnNjTiCPTPRgIAzb5Bjuo4j/TqAidmH+FEx9OiWou+65/YK4tK9ZguiaRW0YLtn2+3pBv
	tS0EQNmK44ZF69dqoF4fASKHAAkAA=
X-Received: by 2002:a05:6820:88cf:20b0:6cd:3ffc:acf7 with SMTP id
 006d021491bc7-71bf21b6d9bmr784488eaf.71.1796377792500; Fri, 04 Dec 2026
 01:49:52 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 4 Dec 2026 04:49:51 -0500
From: jm5905938@gmail.com
In-Reply-To: <86DF2C16EB9B70E8+20261204081128.377190-1-zhaozhengzhuo@uniontech.com>
References: <86DF2C16EB9B70E8+20261204081128.377190-1-zhaozhengzhuo@uniontech.com>
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 4 Dec 2026 04:49:51 -0500
X-Gm-Features: Aa3M54oOx5UYSuutbaK1sx-dJWC-OumORSvRl4QEPluFGAws0uwAJGgVR2HA1j4
Message-ID: <CANOyQmH7K562Y25BGjM08KFYsw3Dr_Y41Cw1VOQO2rELvsPB-g@mail.gmail.com>
Subject: [PATCH v2] selftests/damon/sysfs.sh: fix typos in test messages
To: zhaozhengzhuo@uniontech.com
Cc: sj@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev, 
	linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 04, 2026 at 04:11:28PM +0800, zhaozhengzhuo wrote:
> Fix typos in the DAMON sysfs selftest failure messages:
>
> "invlid" -> "invalid"
> "uinvalid" -> "invalid"

Looks good to me. Thanks for the fix!

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

On Fri,  4 Dec 2026 16:11:28 +0800, zhaozhengzhuo
<zhaozhengzhuo@uniontech.com> wrote:
> Fix typos in the DAMON sysfs selftest failure messages:
>
> "invlid" -> "invalid"
> "uinvalid" -> "invalid"
>
> These strings are only printed when a test fails, but they are
> user-visible, and the same function already uses "invalid input"
> for the producer_state test.
>
> No functional change.
>
> Fixes: e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic tests for admin/reports/")
> Signed-off-by: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
> ---
> v2:
> - Quote the full subject of the fixed commit in the Fixes tag, including
> the trailing slash of "admin/reports/".
>
> tools/testing/selftests/damon/sysfs.sh | 10 +++++-----
> 1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/tools/testing/selftests/damon/sysfs.sh b/tools/testing/selftests/damon/sysfs.sh
> index 577953ee4e63..c8e88b6bef54 100755
> --- a/tools/testing/selftests/damon/sysfs.sh
> +++ b/tools/testing/selftests/damon/sysfs.sh
> @@ -516,7 +516,7 @@ test_producer()
> ensure_file "$producer_dir/report_type" "exist" "600"
> ensure_write_succ "$producer_dir/report_type" "user_report" \
> "valid input"
> - ensure_write_fail "$producer_dir/report_type" "foo" "invlid input"
> + ensure_write_fail "$producer_dir/report_type" "foo" "invalid input"
>
> ensure_file "$producer_dir/producer_state" "exist" "600"
> ensure_write_succ "$producer_dir/producer_state" "on" "valid input"
> @@ -526,13 +526,13 @@ test_producer()
>
> ensure_file "$producer_dir/addr_start" "exist" "600"
> ensure_write_succ "$producer_dir/addr_start" 123 "valid input"
> - ensure_write_fail "$producer_dir/addr_start" foo "uinvalid input"
> - ensure_write_fail "$producer_dir/addr_start" "1.23" "uinvalid input"
> + ensure_write_fail "$producer_dir/addr_start" foo "invalid input"
> + ensure_write_fail "$producer_dir/addr_start" "1.23" "invalid input"
>
> ensure_file "$producer_dir/addr_end" "exist" "600"
> ensure_write_succ "$producer_dir/addr_end" 123 "valid input"
> - ensure_write_fail "$producer_dir/addr_end" foo "uinvalid input"
> - ensure_write_fail "$producer_dir/addr_end" "1.23" "uinvalid input"
> + ensure_write_fail "$producer_dir/addr_end" foo "invalid input"
> + ensure_write_fail "$producer_dir/addr_end" "1.23" "invalid input"
> }
>
> test_producers()
> --
> 2.50.1
