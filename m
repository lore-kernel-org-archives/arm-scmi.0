Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341593;
	b=DXYIa/p1/lX63kdMAFBg19dRMaazOhH8M2pgD6wCgDzRRmeov+To25F80K9DMnnPZ5vW
	 0wpbphUtxlg4NrwUFgnAZUn4D/7AObVPkPyTgmi5LZA6lvojHd3fYvvTzCmDNbiVVBBxU
	 wZdlZw/T06J3/CpaUSw20nWRCrtx4KeTGUTkmFro+RIyVKzvumwlxIXlB8UFoDy9NZ3oV
	 bnNYLAx/qRSb1mHrEhCDya4RQbRZkO7NyzPtdw4d/rqyezjCJR2x7N+bI2Ygu+EzxID1R
	 JOJIHWHzAYDjGPkT8wlAIOhAKxyKTjbaFEfpMAjp2WnBqijRhKyf1b2lrct7ipy+FSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341593;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=67ffmkad0KaJQQuUMR1TXz1WYtZ8lj3Qg3hY0SI9zGA=;
	b=awjZcvjm8vaWTAQWgcccJ3C11Dn4exA/tmf/QnA99VBEcmOSql8w839Z8+yEBVDLL32H
	 99bLHdtD036wF9V3y6MPUvE12dmZ8CuX9gORr6Qqq2wZSegqLYGP5/l5ARjWHVIHKcziF
	 zW/MKuAKpyIA3PtNmtCIrS54/yOKBp4/wRP7iRF2/W0wfFOtXuEayM1MUYtzOCLW5n+m1
	 EzD8vtdBQp0Na2yfJOLtQr7Gelv9OMtvn7ceZlh9IAMy43Yz48IEsKJ+g0DOFTgeb//na
	 Ta9HjgLTVIaT9YPt170Or3V+pCgZW4TAB3eP4FqIh/phfb8dZKecxCFvhbwUCoULCJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.52
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com [209.85.217.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 966AE606A681
	for <arm-scmi@vger.kernel.org>; Tue, 15 Dec 2026 13:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 966AE606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7dad1e3e649so204423137.1
        for <arm-scmi@vger.kernel.org>; Tue, 15 Dec 2026 05:33:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341591; x=1797946391;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=67ffmkad0KaJQQuUMR1TXz1WYtZ8lj3Qg3hY0SI9zGA=;
        b=srEamcOfLEuwyqvmPdUqKs7DcLs3AoaxKUvh4gOfXibka3w7b/Xujs79H9FackXk4y
         ILbclCG79BanPTSvHY90i9aZIG9sDQ/pFQljY0I05KiC7PB+Plbe/RF51Myw9ECVtTUD
         1BRiA89TYwyMJ3+eHFGsUbsJTYDprOZxdkrICKhvBUzj7fCz/0lluPfBjwbpafn/GkzA
         pRRLuCxlJZhKTc/KbUjzNUn0LevnwBMjoxzTNYj6rwdwvpbMUFZb/SBbYV6jnO3Xvzht
         gQxGpitPWwgyHZPlnBiG95cA2QPvHnxXAW7SGrVSGZoaxyXBywBLR+AjSqeLerfwww31
         1YnQ==
X-Forwarded-Encrypted: i=1; AL+hErEErahBg7fGoFSOyuC/A4s8DMo1/HJGWQMyr7eSoy9BOBjN+mHwh8a35hlP7jFN5ZUhU+eF+bLVqA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGddxgoSsWWbPR8fzojQF0RZw+lBXscfqSbyTyVu80mqSSxpipy
	CmEfH3zwiawR+NPbKcBcR5kYxIT4/Y0bpSK+0Ona0lXkOdMiIbTRkJFPEoGqxESr
X-Gm-Gg: AZFdTZfr9N3sZabk7vVcxCrG9eJWid67xcOOyDzILgDx2+YbcbG6Zxxe/A67XbzRbS1
	rvH3unmgmGOpwoEECfUhDDmJM4j4tX0rJRrV9QsivkJzUs89/Xq1FbfwpUU6aexKVhIJPFYb22B
	km4pkO3qZMUsV2pgXh9Y+Pb43Irne5qLX3PsTJUYhuqCXgpZ2TQkx2dqM4iZ4fHNL5aZb+JVj+L
	kWENeFoo25AOV+DKlzQGuSluGIaImI5H2svnjpW91HjcNv1WBK32/qq1MrHxMh07jPwGXTz6OmG
	ghHmruiheOKCAv0MI1drpARWSlifk+MXncAb+Lc3FbZdC99YgGsZ8lbqdNRxlRCsVJh63cwwrEA
	XhsSYK+RPfeQwgTNfQtVBzxHYmJJEtn9iP39gcBw4Du3wqd6fIdvL2zCfJ7WqqtJ2goe//MQ9iy
	3qVpZYySbNZqiInt0edNRpAwU2u8x3iG/PMquaqVuZCkS98dROnjicAO9NWWLgOmELe7ieqYT5/
	atMtHbRKZylIMHSIEqC6EmaPFmL0jbkqc0zVfmWHGR8JdhIrOCO9KnRXe5vz2JbuGEaZzEyGAdM
	Z0Qk42aeUuUk2tTLX47LX7X+dv/oi6QJ7oFFXTQf9CxZKV8hcVQwAK8o0jMBuQnc7eGx/NViUo0
	zNExzmynpSSUB
X-Received: by 2002:a05:6102:580a:b0:7cc:118e:7bfe with SMTP id ada2fe7eead31-7db8e1a43c0mr4390285137.19.1797341591611;
        Tue, 15 Dec 2026 05:33:11 -0800 (PST)
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com. [209.85.217.48])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a170204b17sm591364241.12.2026.12.15.05.33.10
        for <arm-scmi@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:33:11 -0800 (PST)
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7d2d1b4a83aso150113137.3
        for <arm-scmi@vger.kernel.org>; Tue, 15 Dec 2026 05:33:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFKtH6q2xUJyHcCu9N6GcTsFabZhw4umW1rDhA1XWoiBiY1WxLDZTwe6tl7alZA3Fo7IaFy9qc39g==@vger.kernel.org
X-Received: by 2002:a05:6102:3746:b0:7db:75dc:714c with SMTP id
 ada2fe7eead31-7db8e1c3c59mr3883705137.23.1797341590687; Tue, 15 Dec 2026
 05:33:10 -0800 (PST)
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129193702.3730319-1-cristian.marussi@arm.com>
In-Reply-To: <20261129193702.3730319-1-cristian.marussi@arm.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Tue, 15 Dec 2026 14:32:59 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXhDwE+SA6g5PLpb_CJT=g_0vLPiYGES0TZcMGTqnCkeQ@mail.gmail.com>
X-Gm-Features: Aa3M54pAjlbmXppDry-2_SKWfMHg48czYlQUjlGFxsywedBPinR-NcD4VQyF-C0
Message-ID: <CAMuHMdXhDwE+SA6g5PLpb_CJT=g_0vLPiYGES0TZcMGTqnCkeQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2] firmware: arm_scmi: quirk: Allow CLOCK_ATTRIBUTES
 with missing latency
To: Cristian Marussi <cristian.marussi@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	arm-scmi@vger.kernel.org, sudeep.holla@kernel.org, philip.radford@arm.com, 
	tanure@linux.com
Content-Type: text/plain; charset="UTF-8"

Hi Cristian,

On Sun, 29 Nov 2026 at 20:38, Cristian Marussi <cristian.marussi@arm.com> wrote:
> Allow for out-of-spec CLOCK_ATTRIBUTES replies with missing latency field.
>
> Reported-by: Lucas Tanure <tanure@linux.com>
> Closes: https://lore.kernel.org/arm-scmi/CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com/
> Signed-off-by: Cristian Marussi <cristian.marussi@arm.com>

Thanks for your patch, which is now commit 37032253839ac81f ("firmware:
arm: scmi: quirk: Allow CLOCK_ATTRIBUTES with missing latency")
in scmi/for-linux-next.

> --- a/drivers/firmware/arm/scmi/quirks.c
> +++ b/drivers/firmware/arm/scmi/quirks.c
> @@ -172,6 +172,7 @@ struct scmi_quirk {
>  /* Global Quirks Definitions */
>  DEFINE_SCMI_QUIRK(clock_rates_triplet_out_of_spec, NULL, NULL, NULL);
>  DEFINE_SCMI_QUIRK(perf_level_get_fc_force, "Qualcomm", NULL, "0x20000-");
> +DEFINE_SCMI_QUIRK(clock_attributes_latency_missing, "AMLOGIC", NULL, "0x0");
>
>  /*
>   * Quirks Pointers Array
> @@ -182,6 +183,7 @@ DEFINE_SCMI_QUIRK(perf_level_get_fc_force, "Qualcomm", NULL, "0x20000-");
>  static struct scmi_quirk *scmi_quirks_table[] = {
>         __DECLARE_SCMI_QUIRK_ENTRY(clock_rates_triplet_out_of_spec),
>         __DECLARE_SCMI_QUIRK_ENTRY(perf_level_get_fc_force),
> +       __DECLARE_SCMI_QUIRK_ENTRY(clock_attributes_latency_missing),
>         NULL
>  };
>
> diff --git a/drivers/firmware/arm/scmi/quirks.h b/drivers/firmware/arm/scmi/quirks.h
> index d8ba60b95652..11b57ffb2d4d 100644
> --- a/drivers/firmware/arm/scmi/quirks.h
> +++ b/drivers/firmware/arm/scmi/quirks.h
> @@ -48,5 +48,6 @@ static inline void scmi_quirks_enable(struct device *dev, const char *vend,
>  /* Quirk delarations */
>  DECLARE_SCMI_QUIRK(clock_rates_triplet_out_of_spec);
>  DECLARE_SCMI_QUIRK(perf_level_get_fc_force);
> +DECLARE_SCMI_QUIRK(clock_attributes_latency_missing);
>
>  #endif /* _SCMI_QUIRKS_H */

Is there any sorting policy w.r.t. adding new entries?
E.g. imposing alphabetical sort order can avoid the typical conflicts
arising from always appending at the end.

Thanks!

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
