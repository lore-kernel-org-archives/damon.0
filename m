Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.199
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797872835;
	b=Q9UVrdcoZN8hd+0uQAc6n0CQlHwI2o55tzL7GEepWfHhZQSlVt5CmBwuzT1Z69fD0kFu
	 N1oUBYKU+o0K4Ud8EKU2BhN3I/EcXsP9YVhYvRvC1YHGkKyuecAsVyt8N70hbgeHI7zJ9
	 aCDAkvaFv5RYG0hv4oM1TK8bGSH3V5yMLJwGoqs+zNbdOgcsCrc3aijL6PYBJn3jJhQ1h
	 9d+v+YYIQU3cTsWOg8ub8et1Tsc0e/alYlkPRwSemE/tF2eg3KagLK1+7SZ5K68mvzJyG
	 1L3jWi+GkC0Dzgu6q5eyyVnonf7C/34zOz/TqUO4vx75/yYQiOgrOhBy/Xe8hI+vfHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vUEH5pxxCdD4hPhjemcstJBlI/6X/VDgce5RNTx7B1k=;
	b=17dK0bnrJF3JwxItz2TRATXUsl1A4v3vthVCN1FHbNGfRcKFdiek+llFNKJB6GBkdL19
	 oJdhin7HKM4VNa+hSJA1Rs63sksTR/fh3AewAoS5/G/t9DimedgXv05OgEjfeKw8OWE5g
	 R7n5BWyfvC/WUr7t30PC/j2oySbaK/twnHC64fr+cOfp1lZ0Cfu4EwVHo1T81dPbT5sR3
	 aYuGkb4QCaIxlWfAxlhOm1nShGoYL1DeGAbqLceX3MnARublvizUNfdjHOCKVGbB8OOHU
	 Bto+mcxACBuBYO99DHXRp0aBEI4huGgAUG+Ea+Cy6vcCF+drYUZN3BzLGyonEafVrEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LX7h9qUD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.199
Received: from mail-oi2-f7.google.com (mail-oi2-f7.google.com [74.125.231.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC9F8606A33B
	for <damon@lists.linux.dev>; Mon, 21 Dec 2026 17:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC9F8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LX7h9qUD
Received: by mail-oi2-f7.google.com with SMTP id 5614622812f47-4b39374fab5so1862867b6e.1
        for <damon@lists.linux.dev>; Mon, 21 Dec 2026 09:07:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797872834; cv=none;
        d=google.com; s=arc-20260327;
        b=Jj4IzAa8q37w2cq631iLnCN8Ud6wRiFHEc7QSDfxKhqfoad/vpx9sw62hAvLP+PiSj
         7sUiUf3C93QTtilO4QiApNZhoMpLTSzlkEMRgTEmksrUeXGwWCRmHbvQ+5xqRZZ521Kz
         gKNKWH/716RPB+JwrN/c9J+vIQmD1C5vnVZgDgkSdoDRCOuRaHlDjw2lCy/Kk8OLsakw
         78M4NPFonqK+J9SDZ3+C894TZUlHB1D/A21Ysa0lhZS40yYA9IHIbtENlrgt0mNgGqfw
         55ZtLWmA3bEKPHritEM2acLIHJgFs6tu0dUHG7gYM5Id0ZJ4hgU/jg2Hex8+THf5Q9UX
         3voA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vUEH5pxxCdD4hPhjemcstJBlI/6X/VDgce5RNTx7B1k=;
        fh=k+xyu9GwIOL2pCKRGZ9zasrFnGQlctUn3R16uAwjoCA=;
        b=aJ3d9vTPIFhskCrUxstZVOT/02Mwnlwuzgl07k/e05ApeombqzR7L6hLW+UmQi0v9z
         eFo+UOJgejeCk0FzvMvJYL5AupJXrRSjIkhmzata+uUMCtrCM6LRSmKXwA4jgZyXENkf
         WThZXF06gc+veQSCOniB79JJY1M21l9GDGnelHH4uvhva4b1/up3sxVlbRQCJx9QQg8U
         g+CRSiu3HQSGSamy6t57aCN4nAsZw15atmTWvWiOfwGUtD2yZOeRTV92SmbbhfpkrwP9
         Ghd/H8J5htZaGSbiXurCnoJevp41rQAMkVUJpeRtsZpmmkzTVPt4IDfhahQdQxKhx69z
         JNWA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797872834; x=1798477634; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vUEH5pxxCdD4hPhjemcstJBlI/6X/VDgce5RNTx7B1k=;
        b=LX7h9qUD6Y5hXP3H1fpRJLykTaSPy27DACY+SE8ezebiORbQNzkHxPZqKPf00HSsjJ
         3Se6KOL332t+g4kWC0RWli1qvSjKBObZ1X1L4OeNFyvz1TZERXWGBTjJCizJxb+L8CTD
         VEJOFtHW09gK9XxekZTTaIGrjuZ7NV0vhaTwh98gVgnTBHhFlRvJ0fkCVmdyzEb3xlDU
         NPI/bRu1PtTfiKky765w2LXGkWlC6HGkKvE+nCIKqzv9KhK3k+U3RL8XiwZLxuGoe9D6
         XbDzQDr2QIWtA09ZZXIiYKHXG3Nhlxkp9K6K63ziI1WoMJhkR97mPCTwuPjTESMP3cX0
         ESTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797872834; x=1798477634;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vUEH5pxxCdD4hPhjemcstJBlI/6X/VDgce5RNTx7B1k=;
        b=OgB4WTlnGW5gtiyWcxAKPEEbKYZrj0Vadt3zcpfzJPw2juX3dG6ZD1Jg77yjyewyFY
         8KGrLN4Gfm/+fCDJT4FkdGCSpY/OtMpKoFpMsb/zfVjyYpPrytJftrHTLqu8T/kd78/o
         iaYnYyvXqRIHrognVgRS1ksBgIvL0RNu1J/XUzdAX3KzOlQU/HtT/WlFGGGwPxe9DYqb
         AUpzcZTMOTk/jOPy47hfJs/sM2CPPnEXmrHr0c3avLgeSakUoyFmOU+YWLu/gVxGTmdc
         Y4BdxsPqEDVabHBLGenU7ftjN+mPUNbQ+rbesk9zKAl2IStv7B/LnzV5n+G9HPr8DOE+
         ikhQ==
X-Forwarded-Encrypted: i=1; AL+hErE2YY/gpkCn6Eqs5ojFWa3u/q4y+OJXTrBp+WXaVJPsvpUcDEGbihR5RKXhOQmf5C3wto9xKA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGpr8sNb+KipQk2eiZWhv4wqmFrWVU1aQq0mdbWPe3UBwr3lyaZ
	RVeY5u5V1LxwUhi5d/Vh+LCauh3bT0/y7kS39TCVrRIHPEx1qUjhNk1tswSPR9E3Bqic5o1GWpt
	GpBTz/2onamAYhr+1hxzv/NfTzDpF1wHvOA0uxrc=
X-Gm-Gg: AZFdTZeFSBsyFch4c7JnTLKF9V7aROO77kTmeaq+yltbHY6XRlHbxILqcOb1rf2NDMs
	+3bieGQoF2T1+kl9dtRnPJuWTR/VeEs17tTaFKS/r/RtatBK6G1zsJJ1N/JZICwdAyzxrJRmA5T
	lL+3qjTxqmFb6nqQ56cSVEMOKvpcJlQWScAsmMMPs+XLHiX04x80ilRTZTgEBGJqe7xWUt0VU8g
	UAAA/2TvI+9WSmxnQ8S1tnOWr25Sk12tfJywg7v33lQQUzgIUlT3xcTVn7bFc7DUvWUk89qqhaL
	cCRu+je7CgbuuA1wwZ4Jsmy7v9x5faxWhLtxyQk+wIs9cvFE4bFaXToN0AzfTJdaPwzsoLTFVIP
	GHVF60JVlNQTclJgM0iWeQu7OhKHQDOFoAfZa5U3lsEiP+WIRwfLJ0pJNCmmOxEDlcA+LpXNU3N
	V3HKDb9e9WmyPWtxxSXAOuVBgW6ZFuu3FQ3ccmJCDl1t9AOldXEQ==
X-Received: by 2002:a05:6808:1514:b0:588:fc5:bbbb with SMTP id
 5614622812f47-5880fc5c33dmr2562501b6e.26.1797872833583; Mon, 21 Dec 2026
 09:07:13 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221163007.25084-1-maksym.shcherba@lnu.edu.ua>
In-Reply-To: <20261221163007.25084-1-maksym.shcherba@lnu.edu.ua>
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 22 Dec 2026 04:07:01 +1100
X-Gm-Features: Aa3M54pfykbCg68tMbyhZlDjZkuLla1FpqS8dycWmTjkrSFq4805ryUe1kdwduo
Message-ID: <CANOyQmHLrss1wPhX2t1uhRNroJDt4b5W0GvCL6DHeG_fZM89zg@mail.gmail.com>
Subject: Re: [PATCH damo] damo_report_trace: disallow using --input and
 --output together
To: Maksym Shcherba <maksym.shcherba@lnu.edu.ua>
Cc: sj@kernel.org, damon@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 3:30=E2=80=AFAM Maksym Shcherba
<maksym.shcherba@lnu.edu.ua> wrote:
>
> The '--output' option of 'damo report trace' is meant for saving
> realtime trace streams so they can be inspected later with '--input'.
> When both '--input' and '--output' are passed together, however,
> report_recorded_trace() silently ignores '--output' and exits without
> creating the requested output file.
>
> Explicitly reject passing '--input' and '--output' together with an
> error message and a non-zero exit code.
LGTM

Reviewed-by: Aveline Noir <jm5905938@gmail.com>
