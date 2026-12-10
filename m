Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925650;
	b=y1H1QrHvCjPIpUU5F/Y8pJhsypE0K9X9aNPgqQk6lYFOdQnUiTWRV+LoKr75go9NiIJc
	 JTkKeQZzv79CSWpz14MYHhzoKHlrxo0qLMm3KjdTLjdp9hJU0t72AR0R3Q/tnhToWLNyi
	 yXila79UuIlTR1wRMPSatGNVi/Zs7IYQWdDh/WrWEFUSLNb0ssT/6IHFjAFbdX4RWNq3S
	 XJX2JyMeuFEfmIyEShL9tTavPQx9f6EURIYudhdnPYd1nTKI0Wh4InwEazMqgXscAa9IR
	 ZJBNMC43tZoo4hKJJhaPlMTXfNY9pSo3PUPXujrVWKUWQ9DGPOQJkY/v4Yv+bMcT39g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925650;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tU+tAO2xF3ldJAMAjhpbK2ER1qI7nuiAgwIi0gnN0f8=;
	b=5AYKK31cxeK5VU+9Uo0ndniVbjpzADX9fXl2IWcGkKJX4HyDVKQW51pqB5l7bTgjYkcR
	 nB3nMKYCcDqcFraKN6/HnMakun9XDLjxBaWIOpjJE5hPBeSPsqgWHP+f6QyXONW23JgYa
	 uL5p4RQvAxVmGAF55qQHsPdm1N7cDw3DPt1jQBFBY0JrL1oEi+G5GG7SEx+WRkCV3ry8y
	 JMl/SxIVX5mK9oq3Gv3jZqRlzUjgIPNTo+gEvqso/KIFguhmyXBVUHljHgQBt5154X7tw
	 qQEJGWstQOCoGc6PmIl67QLIRwx7kJWaRfbFH0Rubd+vAAZYzgSvIstwI9/W69l7heg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G8WehJg2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AzoFJ+x1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 950AC606A329
	for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 18:00:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 950AC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G8WehJg2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AzoFJ+x1
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADUDwL1282625
	for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 18:00:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tU+tAO2xF3ldJAMAjhpbK2ER1qI7nuiAgwIi0gnN0f8=; b=G8WehJg2pzGaGzFy
	uocnchfnOWGi4rWRtzapdhocOJyiR11ZQCF6IJlDlHAMtQ1ZFOXpJCQQ0jB7oudA
	YhWpqqiC9FMc5FHnZDJdzPt4lUVS6XFtacZi2S84mLHFSjMMNL4Vu9QH42Zc58oq
	UeKDCZdRirgogwsWCn1q7uQW2R5MgzHCzJXk+DkXy35XOqInhk2QFyRlC4wj4Z2O
	8+qHgQfmpnbUb7tHU2wI+e/GZMpDZUV0zXly0mXl8uI01OX3HKjv5n0mYlI/JXJw
	f3gp24SBvJiMIHuUY+QuUbK4UjltlCXakFaZAMXg581tvnyUqHFwd8Wt1dpamF5e
	KLd9cg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw169gkw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 18:00:48 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5c5797c3eso36159a91.1
        for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 10:00:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925648; cv=none;
        d=google.com; s=arc-20260327;
        b=FAgZWkA/gDgjGAtXV7k+zLSc6zmfrLwprwAqlrWNWx9msSyoQaAm+Vy8DrCkgVYocX
         1gsqI93QxkCB3saCfrqWfs+M24Gytz9ETQVYoDl7oFLHtW/gVYkwkkXaCqN7APDy5d2h
         /6RO+Gf85yN5uqC/YNunvWMjZRvW6OdiZxycwVpjzVOZ9UKYd+rXFoI+Ss92ZMqmS4dS
         nbyHacdNxELx1xodr4HQ+B7hXkY3QxV5fKv6Ttd296cnxMjDEUvmJY4+FJmRsWRY+Kai
         j4KpBji70LSFPIrZeXZu3Hwn/+fkn0cjtCg1kUi0TmTRrnw3VMsa0uiz16VjypQP4gUz
         ZC/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tU+tAO2xF3ldJAMAjhpbK2ER1qI7nuiAgwIi0gnN0f8=;
        fh=nmXHG+uvshNd2ZOVXpqT9OIaUV3uZacZrVWZf2n+qos=;
        b=S5RuQ5ZOTUd5ufl8QKzgi5jsOrJytAevBvTbRRYpp8RHjTsb/aVQTx32J+pbexqe84
         BceOHDqMfDnXIDTJ3d2JyuA0vSQjoHM6NIxeGL3nLsRd2WDhT6xF1vPQdxAaUFid8d9I
         uPKyMzgKZIkEMS4HX+lXIYYnJMiEASKluHhJ3cqGfc7n3WA3mwr5VIzmi+1d0KpylTAj
         hhExGXtlVXCSjf6I3dA8QTRAIAHNv5JBK/XYhGVPXiOAzpnDMhYGe2JoJHk1+fGUE5a9
         mK9ixwFcL17dkkEEbLWA9spYgUZtvC2hkx17Nz+6y9f1tJu7/uAPVcw24lUZC7x1qDXc
         2/LA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925648; x=1797530448; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tU+tAO2xF3ldJAMAjhpbK2ER1qI7nuiAgwIi0gnN0f8=;
        b=AzoFJ+x1XEZbIlQLz1SYDLjCPlxsQzN8Vsq8DbgxqEzJHJ/UPDqCy1H6v1IfRyp7W4
         UxNMOKfIXEyEfK+WMBswGyZueRUATEkCh1GdIqZiY8Xp/XIO4J0QOMCDOKUeSLa+jUJZ
         nE2iV4mVcQzSkXEQ7NTgAKU6OQ3x8WrLJF7BA018I4T9bXYefXT2L3GXpFdS1hvPkzpK
         ze5qDKCC3wGWwaOkyys3OXkmaUqZff6Y+GgIf9+boErA/waQHOBMfRQ4tI1vot9oLjs4
         JV+921u9txTLS4seNxTi3eg7jtGRK3CTWlmThP1Mg7Z/47JNj6Tfip3f5+cznXTKPYDN
         n9Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925648; x=1797530448;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tU+tAO2xF3ldJAMAjhpbK2ER1qI7nuiAgwIi0gnN0f8=;
        b=P6MCDCg2X9n+WWKdopDZz5flaAuvDdmpZ8VTi+JCO2jVfYn9ApdLips730eJYx6cD4
         h75Z5+13tUSbJ+3R8M5MSguVu6hzNt5PH1aGnOIshgFq3orMtWoOspRuPm6h+U7VFoHm
         O45c+YdAENbq5CxGebocCPbvnLwqrwrf5cTekXEmWhIEbIZWo/8SQ4aUtA9LcSNmSWJ4
         Dcpizh+Opg5OD2E8ATw8QOPZDgNmQwAxkAL3E3i83mG+id/iP2WlZjy7xCt+94xCXhyF
         VlZBF/4+rLnNPb14DuPjSoHaDYTIyLbSqCIkupXgYTqgFcJRmhHjZaVf8lGh87yH3Dzg
         4M9Q==
X-Forwarded-Encrypted: i=1; AL+hErG1BJ5IHC37Dpie7+N64v6oQvwjoxfJo33X7ED8Pp1SQteuw5xr8AUeMkJP6lE1VfsF/H9af63Dpg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFRDqfDuB0lXa5O7RQN1sjMykYqTaDo9wEmOVfK3xPsrl7ks14Y
	5z3mtINncc0zr+NTyavcDnSHFJwiQulpA/ATQjrQFbK6yO/uOW2WaR1I7Fk4VcNhbM2COD9Imf+
	5RueV62kkea//QxYotEI6tguVTQXAmZmCVEMlsbY5x+aF2Rh0YsFz/4f4GJ0HZgu3MMciY6NkVI
	3pM4AmEY74+pQ2yn5VaGjRIq+EW8KiGt5+B5qY
X-Gm-Gg: AZFdTZcagyTYeUVggRo0Wzzh2TEOfgc87Znt8MqhMYagNazhwUkrmABsZYucWto2CPS
	hn96dnc6NxkzObKUfwSHb19aQI+tWHXKu3dAobSxmSb/8GWWRBxULaFhwS65pxX06Px6ye97mHS
	d1PdIPdV1fgUFEpKbvsWGQDORsFOvyUpSvc2GIYXXma9J6yHt2pzvdqkjulQ==
X-Received: by 2002:a17:90b:270e:b0:3a4:945e:bc33 with SMTP id 98e67ed59e1d1-3b86f34ad0dmr6987856a91.47.1796925647792;
        Thu, 10 Dec 2026 10:00:47 -0800 (PST)
X-Received: by 2002:a17:90b:270e:b0:3a4:945e:bc33 with SMTP id
 98e67ed59e1d1-3b86f34ad0dmr6987817a91.47.1796925647163; Thu, 10 Dec 2026
 10:00:47 -0800 (PST)
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128110220.875342-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261128110220.875342-1-202300460064@mail.sdu.edu.cn>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:33 +0100
X-Gm-Features: Aa3M54q1uZMQOayedpjaQv4ADtgqbyECY7uEkPv3O62oQscPb-wAK6MFUlA1KhE
Message-ID: <CAPx+jO_uT3=JcjCp4Ys1MtsvU27G4tm2RHCGN4ev1QZzUOU36Q@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: arm: Unregister SCPI domains on removal
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: sudeep.holla@kernel.org, ulfh@kernel.org, khilman@baylibre.com,
        tixy@linaro.org, cristian.marussi@arm.com, arm-scmi@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org,
        liguangshuo@mail.sdu.edu.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX4SKaeVXGxvHV
 /wgDYckaoYhIV0xwGQElUd2f6KO137Rm5aTRWZGibQs8wu1bQbi4/He6fmhjDBHkuvZ2JHb0DI6
 aYvpB/YKK1/IHzsn0MJQhUoVQXpZ8Rs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX16Pk0nH6XaGJ
 7I96QlJlxPBfpPS6BMOOVV+hudn3pxYnK8Nku4Q9a979mt9QdVrktpcL9n1hCqnooWfCyaGHDIi
 RVyC5sERGVzRbCNfmIhmCzqrivq+DPCYbjGKq41/2c1g9MeLJIl/Su6mAA4MEGupRIy7f366aey
 qhyxK1Epihr4ax7Py4ZImH1Jj3sKdOgt9PplkEvq4BJQfvIIm6j/jPa63JwX5+2NRWrE14LX89w
 20E/N2jocQyE4e7gX92OL2QVhrGKcm8Qmk2IYgo+71Tj3Torfl2Kukz4sUcCpOnfRGE+QXUR1aO
 /PJ1bbM2bZqw4ZPG0ojrrtQGF26rrxXEJ820M9coHHyby1tBadZjiZWPLVxCaEnwssQxYTmnzlr
 uVhNh33wFOFeAIRUDyW59Z1b4yiG0/Tt8VEVqbr5wvjd85bFkO/2PczULLIyqwEztYewOXlxjon
 RNBnByfsdX9NLFrajzA==
X-Authority-Analysis: v=2.4 cv=bNqDs/+Z c=1 sm=1 tr=0 ts=6b1ae8d0 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=YZ_AWoMlEqyV6u2cfi8A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: lccCxlAKK_IVY_tu6lYxcycKLVBq1qOP
X-Proofpoint-ORIG-GUID: lccCxlAKK_IVY_tu6lYxcycKLVBq1qOP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 bulkscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071

On Sat, Nov 28, 2026 at 12:02=E2=80=AFPM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:
>
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> The SCPI driver releases its domain storage on removal without
> unregistering the provider or domains. Remove the provider before
> freeing its domains and unwind previously initialized domains if probe
> fails.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: 8bec4337ad40 ("firmware: scpi: add device power domain support usi=
ng genpd")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/arm/scpi_pm_domain.c | 41 +++++++++++++++++++++------
>  1 file changed, 33 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/pmdomain/arm/scpi_pm_domain.c b/drivers/pmdomain/arm=
/scpi_pm_domain.c
> index 1d55a9e548e0..d9fa5ef7c1ec 100644
> --- a/drivers/pmdomain/arm/scpi_pm_domain.c
> +++ b/drivers/pmdomain/arm/scpi_pm_domain.c
> @@ -62,6 +62,21 @@ static int scpi_pd_power_off(struct generic_pm_domain =
*domain)
>         return scpi_pd_power(pd, false);
>  }
>
> +static void scpi_pm_remove_domains(struct genpd_onecell_data *data)
> +{
> +       int i;
> +
> +       for (i =3D data->num_domains - 1; i >=3D 0; i--)
> +               if (data->domains[i])
> +                       pm_genpd_remove(data->domains[i]);
> +}
> +
> +static void scpi_pm_domain_remove(struct platform_device *pdev)
> +{
> +       of_genpd_del_provider(pdev->dev.of_node);
> +       scpi_pm_remove_domains(platform_get_drvdata(pdev));
> +}
> +
>  static int scpi_pm_domain_probe(struct platform_device *pdev)
>  {
>         struct device *dev =3D &pdev->dev;
> @@ -105,9 +120,10 @@ static int scpi_pm_domain_probe(struct platform_devi=
ce *pdev)
>         if (!domains)
>                 return -ENOMEM;
>
> -       for (i =3D 0; i < num_domains; i++, scpi_pd++) {
> -               domains[i] =3D &scpi_pd->genpd;
> +       scpi_pd_data->domains =3D domains;
> +       scpi_pd_data->num_domains =3D num_domains;
>
> +       for (i =3D 0; i < num_domains; i++, scpi_pd++) {
>                 scpi_pd->domain =3D i;
>                 scpi_pd->ops =3D scpi_ops;
>                 scpi_pd->genpd.name =3D devm_kasprintf(dev, GFP_KERNEL,
> @@ -115,7 +131,8 @@ static int scpi_pm_domain_probe(struct platform_devic=
e *pdev)
>                 if (!scpi_pd->genpd.name) {
>                         dev_err(dev, "Failed to allocate genpd name:%pOFn=
.%d\n",
>                                 np, i);
> -                       continue;
> +                       ret =3D -ENOMEM;
> +                       goto err_remove_domains;
>                 }
>                 scpi_pd->genpd.power_off =3D scpi_pd_power_off;
>                 scpi_pd->genpd.power_on =3D scpi_pd_power_on;
> @@ -126,15 +143,22 @@ static int scpi_pm_domain_probe(struct platform_dev=
ice *pdev)
>                  * The SCP firmware itself may have switched on some doma=
ins,
>                  * but for reference counting purpose, keep it this way.
>                  */
> -               pm_genpd_init(&scpi_pd->genpd, NULL, true);
> +               ret =3D pm_genpd_init(&scpi_pd->genpd, NULL, true);
> +               if (ret)
> +                       goto err_remove_domains;
> +               domains[i] =3D &scpi_pd->genpd;
>         }
>
> -       scpi_pd_data->domains =3D domains;
> -       scpi_pd_data->num_domains =3D num_domains;
> -
> -       of_genpd_add_provider_onecell(np, scpi_pd_data);
> +       ret =3D of_genpd_add_provider_onecell(np, scpi_pd_data);
> +       if (ret)
> +               goto err_remove_domains;
>
> +       platform_set_drvdata(pdev, scpi_pd_data);
>         return 0;
> +
> +err_remove_domains:
> +       scpi_pm_remove_domains(scpi_pd_data);
> +       return ret;
>  }
>
>  static const struct of_device_id scpi_power_domain_ids[] =3D {
> @@ -149,6 +173,7 @@ static struct platform_driver scpi_power_domain_drive=
r =3D {
>                 .of_match_table =3D scpi_power_domain_ids,
>         },
>         .probe =3D scpi_pm_domain_probe,
> +       .remove =3D scpi_pm_domain_remove,
>  };
>  module_platform_driver(scpi_power_domain_driver);
>
>
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
> --
> 2.43.0
>
