Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797074366;
	b=1mptFIUsR82SkCDdzizMmpc9/iZyqaCFHCo4sDfymNbT5E/YvI28XQd2W613KvQh/vWq
	 dznkwLJkl45V+hT1ecGM2xoDn1sIGENHTfJdew+BPWpeDYgrHTm3/BV64nbgwNtmbLIg2
	 /MzM9KAiGHpEaw63/Mk3diX22qlH4I+UwnwVBN3bGTXY29McnzPcMLapkqpvGA/XBSa2k
	 sAWtTkwaSFSgVVWaz43GOKfL1uQgQGtroxw/LaBudZ+9gBasuTySeNdpWXUWehTchED2j
	 bHx4rCIpTdm1s4jgNILcJVFHVgGQwj0ZdCo3wfbgomrNdbyapTOLm1z6QiAdWY2nypA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074366;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9FQdRSfG6jlbZOYj1tEEcns2nkyVolAPM7fe3bCq6t4=;
	b=ru+deL18xx2NqN4Sd/byCmtitbD+rCAoG97SC9M8zVY4Keqvs32mMBW0bA5rylvxnopa
	 KARtx+1xIlgzcFp3IT79IRj++1sg9b8/MXReq7uXRdmOz2bQdHPCKpOHqN1fAERJ/xcgK
	 Y0ojW8oLNfalICt5fCl1Lw9GUGjKULwGX4PeAtyIFg9pfN69eyE4DsLv2h/1wRq66Bw7A
	 3I9S3gzPQ2M+aAOUGKlpW8CZnog4r+NHatem3RVuNf90icStM70Z1luXUZcki54WSUYtG
	 vFosWuonqdTwVFxvh0l6sLP1+K6fDIjN6ATqgytK3CU3vst00EFsLb87Cg/ZNJ6iTNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oJiNRgrs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wd+FuNem;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1BC3606A339
	for <arm-scmi@vger.kernel.org>; Sat, 12 Dec 2026 11:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1BC3606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oJiNRgrs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wd+FuNem
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58bJ8190733
	for <arm-scmi@vger.kernel.org>; Sat, 12 Dec 2026 11:19:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9FQdRSfG6jlbZOYj1tEEcns2nkyVolAPM7fe3bCq6t4=; b=oJiNRgrsjwD/hOX1
	KGdI1aqTWguENY5drdlNfcqx8MdQ5HhI0mFoU4xqBz3f05sSzSjjpo5tTmR+Kd39
	OvTWQuPudSiN2sDldzAGsNpXaLY5JIbIEl3+JEr4TWX2nKRmiYtE1k4vm270azsh
	qEpUdxuknEKAxohLCaoMOC7iyp6OhvcVdQeWdMwxk3pnRnSblkg8diE1PkWOUYaj
	2oEo5A22xXE8G1FGgRsCLKsyBbfwKyTydPjSG7IaWCRVqsHVVFkZOH49UMrzR++x
	UzAKK+95NfvXdqSW7QE6tLMUPln3R+sJI0G2qbEvDcIlUR6F0EplJMhQ4oS3mFD3
	R7zNfg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrgk2q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <arm-scmi@vger.kernel.org>; Sat, 12 Dec 2026 11:19:24 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e263eb939aso1855059b3a.0
        for <arm-scmi@vger.kernel.org>; Sat, 12 Dec 2026 03:19:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797074364; cv=none;
        d=google.com; s=arc-20260327;
        b=RmjvsTKNMaXzkBGwlI3/Sk88vzb09U9GpaWH0gDCg5EebOmDus++FtBnzv7brHZM5t
         ZGG24PT1faZwqUuGxFiU/Q27VcjM4dpMAZSUJlk5eQWZhw8rENuMzAMIOQdxX4rYv9f3
         f4j6v53y/ktL2UDRpbUDUSNcazRRKi2RkwHJ6ajvQV+PuBpDuFC6PDHvl4WWVBIq0eZs
         r5Mq7ZrbIG9dkG3BOxV+yMVtzbf/4lHBLW64DF2mC9tvmXr4OeE2d3Q8Z+fqV2XPiy/H
         pdGuSYBZj9V5mpUfOEjiJ6Jz45R101QokIq2cTj3+JGh0fRD5EeyWXbq+Gxeuw+exVT0
         Q+mQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9FQdRSfG6jlbZOYj1tEEcns2nkyVolAPM7fe3bCq6t4=;
        fh=W/whPpHYBvRufDlC6cF75h/FJ3e73o+7g5xvG1v0B2I=;
        b=kg2628zWNTAuVcmfHHqt2A7j97NOVPRHCS0D4gfkU2zalbVN4F7i8+YIVEiesnvQVg
         lCer36Uiv1i2MVtfaUajnhYO24Dq+hvsgVxGxOsvNsuJIJKhVV6wvLZAxXD2aiAtXZQM
         JzqWEJsNlqYWqFikAFGUT4a6fAbIoxoB23GGzvgTWiQ1P9Jge/SbQvCGII6xoR/PvrXS
         Y7BMDnKGbBHsD1fgb7wg0vDMe7K1cgR2iDQ/xLhlIe6TleDXWkZvQKMTAICtDF62u4xh
         Z+/RwJLj2owupCMfKIfm2VCXVZQcBnee+UHBkaioegDpbOEpXb5HzQwwhi8kwq9g4CXa
         Mimg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797074364; x=1797679164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9FQdRSfG6jlbZOYj1tEEcns2nkyVolAPM7fe3bCq6t4=;
        b=Wd+FuNemJKklDJJTSEfwp3fg6ZqW7I1+1K95usRxSfWpk/nEdZ5ondyOmJ+lpp45iW
         MLM/5oSoSKJVxtSvNPpuuCPeADMWP3YBModKD0boGXKql54liJK0HL6tXEZugFGIl4+b
         V6gfIQlD6sAE0xfuocvtRinSYefEXWiAbEmmHFOwCZqkWnU5M3dYmjQdPWHuP25Jt2Kw
         QugYLPeyqnU5eheS8jktzIfMXofrRolqQdsiGg85PVIsSdioj2sUv3Z35Gf8SmxmOga1
         JKOa2zjHMj4xjgem6Jqb1O5I8VKcTI2cWpjUL3pjELlKxM+KU/7wPHQQu+l/5XnIlKlh
         i6CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797074364; x=1797679164;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9FQdRSfG6jlbZOYj1tEEcns2nkyVolAPM7fe3bCq6t4=;
        b=as2YG8m4e8bc56wH2ROjWZU5D5ilUKMTxesdP4tYl2vQpp3+fAgLx030AUIzxU4MVE
         r3abS+zaGWPkEr2KQdnTQdyUOTqhiO33BJG2MWd3wI9F6aoQgrCNlBCPQGJJHbwHw7vO
         tT2g2d+29h0apTUtVqUYnO3UWxpzKsscVXXW/Z857WfBnhr0WpvAbeZYDC5RLP42jnFb
         06o7euOdxctXG8sWRhWQT3uayWLumN/hYZ+HyngHckjsSNQu38heLTfm5xjXZSDuyVxK
         F7eClEYYyzsNlOobU0pi8k963mAvPlTFOeCPE+aOy+uXTIiEBg5OcPq9r4UVdMEkUaqw
         zD3A==
X-Forwarded-Encrypted: i=1; AL+hErETpgWjmVYhe0HeAgSJpKrzAoMk8y1CmLfVCvIYEBcO3yXPHq6CxHY+WAKMdgwGoGGTLC6ePaqb5g==@vger.kernel.org
X-Gm-Message-State: APuU4Z9OMxf15tIW2msII6a+9ZP/XrLJ25PFyHHMu+fhASXJE+2FrffK
	Qvzd7f/kplbOl2+EvCmNmjf0v5hh/QTfZ6peMaOuz+7uLjOhLx5sMsKUsWpx1BHemaAwRoPLQBp
	WQ5eDwbWNVXgBieeWrdjb6KjfTBRDVbkv9DDvK6ey3Kk3LdAx9Bg9lzpAGm2GuOSDKE48BH7pY0
	rI3iW8Y5DK1uN40++1q7MoGPqvN1Q9QgxCpGPb
X-Gm-Gg: AZFdTZeA+qXLrefj39UFK8hCTTVWTlnWGShQCGXqN6u5pyppW4+UDo7Y+mWeBtSnhMg
	/fTtrAfcT/az6qvbjCtda+WDvIIQab+n4TahFo4cp7//6PjyX75Es5NpOVDoNUelaFM1JIneRV7
	Dx9jOE1cllW56TLmxqG8OZs2MFbjdW701dS/fUVR0d6f4DyJxfrWKY2F6gWCny2qx8Iq3X
X-Received: by 2002:a05:6a21:2c03:b0:3e2:5d7f:f630 with SMTP id adf61e73a8af0-422f4776525mr1125447637.54.1797074363458;
        Sat, 12 Dec 2026 03:19:23 -0800 (PST)
X-Received: by 2002:a05:6a21:2c03:b0:3e2:5d7f:f630 with SMTP id
 adf61e73a8af0-422f4776525mr1125429637.54.1797074362915; Sat, 12 Dec 2026
 03:19:22 -0800 (PST)
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211100733.562390-1-geert@kernel.org>
In-Reply-To: <20261211100733.562390-1-geert@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 12:19:10 +0100
X-Gm-Features: Aa3M54qIiyK10BBBR16_z0GJsr07rCuSnykF1fXK5-Nf1y5sNP9cx0Pbf9k7tKM
Message-ID: <CAPx+jO-hsjHejPPQjT=ckn7CNTFNbNukauod31ZWNRbEg_rTdA@mail.gmail.com>
Subject: Re: [PATCH treewide] pmdomain: Pass genpdspec to .attach_dev() callback
To: Geert Uytterhoeven <geert@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, David Lechner <david@lechnology.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Heiko Stuebner <heiko@sntech.de>, Nishanth Menon <nm@ti.com>,
        Santosh Shilimkar <ssantosh@kernel.org>,
        Michal Simek <michal.simek@amd.com>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Dong Aisheng <aisheng.dong@nxp.com>,
        Marek Vasut <marek.vasut+renesas@mailbox.org>,
        Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
        linux-pm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-renesas-soc@vger.kernel.org, arm-scmi@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-rockchip@lists.infradead.org,
        Geert Uytterhoeven <geert+renesas@glider.be>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0NCBTYWx0ZWRfXyUTnR3Qkeb3B
 3NQfc9xGYqSxmXKwoPCJM/i+rrDc3RCqVKJwmLi8aCptd1kx5gR1vz9b7atf1FE7/5ny3q+K7E4
 AN7QGTIC/BGMSXbjws1F/NTMAihT9dk+Hu544clT99SH/lkJQsjllOH5isR4/bOAbFmDE8fmSQw
 vw7qVUfpWIl7CnuLva/dqVyHZJB3eNIyIoCcsOtAAQRC81rHvdmxpEAwiJK7sOZAC3zUq1RdkJn
 EwoFb2lA6xMVsPZOpsLOjKwHgK0lDmgSKvT8rga9OX/HFTRGw3Vw4XAVqoFvKAwByWz1PvuAo6H
 wHsPhCJegiEbLtLDGh1/s5/Kbl44yK7UEA/QZZcqplyFkk23o/9oELxYA3/7sFMmlAAwzEBuJC+
 9lwFdiQOBEKiGigFyUH3z+2ubqnAw4/AODXoLRkIRzvQHHqnmRiokNBOjU9TxjOmYR3ucOVOcPz
 Yz/SEvPg55K7U8wkSVQ==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1d2dbc cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=N64HQ3zn1_DqcqbSE8wA:9
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: eqYzmb5OTsFXHWaF1OopgGqyDZCT-kyC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0NCBTYWx0ZWRfX7TqnObpi0EK4
 qZbUr7W2LuBOdRlVb7SvcqYurStY0hIypIi6FpFgTH549Rgt0yrBHJpFIjuXZgvdpk6tLy3Mt61
 3MoqI3WrZ+H/6JVpWSs88o6BIK+LmD4=
X-Proofpoint-ORIG-GUID: eqYzmb5OTsFXHWaF1OopgGqyDZCT-kyC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120044

On Fri, Dec 11, 2026 at 11:07=E2=80=AFAM Geert Uytterhoeven <geert@kernel.o=
rg> wrote:
>
> From: Geert Uytterhoeven <geert+renesas@glider.be>
>
> R-Car X5H Module Controller (MDLC) power domain specifiers contain both
> domain/provider-specific and module/consumer-specific parts.  The latter
> cause issues when a device is part of multiple power domains:
>   - The genpd_xlate_t callback to look up a PM Domain is passed an
>     of_phandle_args structure, so the translation function has access to
>     the full power domain specifier.
>   - The optional callback to attach a device to a PM Domain is passed
>     only the domain and device, so it has no direct access to the power
>     domain specifier.
>     r8a78000_mdlc_attach_dev() works around this by parsing the
>     "power-domains" property of the device, but that works only when it
>     contains a single item.  When the property contains multiple items,
>     there is no reliable way to find out the relevant one.
>
> Fix this by passing the full power domain specifier to the
> generic_pm_domain.attach_dev() callback, too, and to the intermediate
> genpd_add_device() function.  Adjust its lifetime in
> __genpd_dev_pm_attach() accordingly.
>
> Update all .attach() callbacks to take the new parameter.
> Simplify omap_prm_domain_attach_dev() and r8a78000_mdlc_attach_dev() by
> using the passed genpdspec instead of reparsing "power-domains".
>
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
> ---
> This also seems to match the problem description in the comments at the
> top of drivers/pmdomain/imx/scu-pd.c, mentioning both the need for
> device-specific "resource ids" and supporting multiple domains.
>
> Tested on R-Car X5H Ironhide and BeagleBone Black.
> Changes to other drivers were compile-tested.
>
>         Hi Ulf,
>
> This conflicts with the pmdomain patches in "[PATCH v7 00/14] R-Car X5H
> Ironhide CPG/MDLC SCMI remapping support"[1], which you haven't applied
> yet.  I can rebase and resend this patch or the other series upon
> request.

I have applied [1] by now, so please rebase this and submit a new version.

For the record, I think the patch looks good. Not sure if it's going
to be possible to apply it without hitting conflicts from the other
subsystems, but let's give it a try.

Kind regards
Uffe

>
> Thanks!
>
> [1] https://lore.kernel.org/all/cover.1796043912.git.geert+renesas@glider=
.be
>
>  drivers/clk/davinci/psc.c                    |  3 ++-
>  drivers/clk/renesas/clk-mstp.c               |  3 ++-
>  drivers/clk/renesas/r9a06g032-clocks.c       |  3 ++-
>  drivers/clk/renesas/renesas-cpg-mssr.c       |  3 ++-
>  drivers/clk/renesas/rzg2l-cpg.c              |  4 +++-
>  drivers/clk/renesas/rzv2h-cpg.c              |  4 +++-
>  drivers/pmdomain/arm/scmi_perf_domain.c      |  3 ++-
>  drivers/pmdomain/core.c                      | 14 +++++++-----
>  drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c |  3 ++-
>  drivers/pmdomain/qcom/cpr.c                  |  3 ++-
>  drivers/pmdomain/renesas/r8a78000-mdlc.c     | 24 ++++++++------------
>  drivers/pmdomain/rockchip/pm-domains.c       |  3 ++-
>  drivers/pmdomain/ti/omap_prm.c               | 24 +++++++-------------
>  drivers/pmdomain/xilinx/zynqmp-pm-domains.c  |  3 ++-
>  include/linux/clk/renesas.h                  |  7 ++++--
>  include/linux/pm_domain.h                    |  3 ++-
>  16 files changed, 57 insertions(+), 50 deletions(-)
>
> diff --git a/drivers/clk/davinci/psc.c b/drivers/clk/davinci/psc.c
> index 73dce7ce2be6cc88..58fc22e69c633c06 100644
> --- a/drivers/clk/davinci/psc.c
> +++ b/drivers/clk/davinci/psc.c
> @@ -174,7 +174,8 @@ static const struct clk_ops davinci_lpsc_clk_ops =3D =
{
>  };
>
>  static int davinci_psc_genpd_attach_dev(struct generic_pm_domain *pm_dom=
ain,
> -                                       struct device *dev)
> +                                       struct device *dev,
> +                                       const struct of_phandle_args *gen=
pdspec)
>  {
>         struct davinci_lpsc_clk *lpsc =3D to_davinci_lpsc_clk(pm_domain);
>         struct clk *clk;
> diff --git a/drivers/clk/renesas/clk-mstp.c b/drivers/clk/renesas/clk-mst=
p.c
> index 0ab3b290aa631111..3a27c57a9efe5aec 100644
> --- a/drivers/clk/renesas/clk-mstp.c
> +++ b/drivers/clk/renesas/clk-mstp.c
> @@ -249,7 +249,8 @@ static void __init cpg_mstp_clocks_init(struct device=
_node *np)
>  }
>  CLK_OF_DECLARE(cpg_mstp_clks, "renesas,cpg-mstp-clocks", cpg_mstp_clocks=
_init);
>
> -int cpg_mstp_attach_dev(struct generic_pm_domain *unused, struct device =
*dev)
> +int cpg_mstp_attach_dev(struct generic_pm_domain *unused, struct device =
*dev,
> +                       const struct of_phandle_args *genpdspec)
>  {
>         struct device_node *np =3D dev->of_node;
>         struct of_phandle_args clkspec;
> diff --git a/drivers/clk/renesas/r9a06g032-clocks.c b/drivers/clk/renesas=
/r9a06g032-clocks.c
> index 77c6ac903bbfb8c2..1a130fa874cc4554 100644
> --- a/drivers/clk/renesas/r9a06g032-clocks.c
> +++ b/drivers/clk/renesas/r9a06g032-clocks.c
> @@ -768,7 +768,8 @@ static int create_add_module_clock(struct of_phandle_=
args *clkspec,
>  }
>
>  static int r9a06g032_attach_dev(struct generic_pm_domain *pd,
> -                               struct device *dev)
> +                               struct device *dev,
> +                               const struct of_phandle_args *genpdspec)
>  {
>         struct device_node *np =3D dev->of_node;
>         struct of_phandle_args clkspec;
> diff --git a/drivers/clk/renesas/renesas-cpg-mssr.c b/drivers/clk/renesas=
/renesas-cpg-mssr.c
> index 42236917a830ecce..847e2b586f57aa21 100644
> --- a/drivers/clk/renesas/renesas-cpg-mssr.c
> +++ b/drivers/clk/renesas/renesas-cpg-mssr.c
> @@ -615,7 +615,8 @@ static bool cpg_mssr_is_pm_clk(const struct of_phandl=
e_args *clkspec,
>         }
>  }
>
> -int cpg_mssr_attach_dev(struct generic_pm_domain *unused, struct device =
*dev)
> +int cpg_mssr_attach_dev(struct generic_pm_domain *unused, struct device =
*dev,
> +                       const struct of_phandle_args *genpdspec)
>  {
>         struct cpg_mssr_clk_domain *pd =3D cpg_mssr_clk_domain;
>         struct device_node *np =3D dev->of_node;
> diff --git a/drivers/clk/renesas/rzg2l-cpg.c b/drivers/clk/renesas/rzg2l-=
cpg.c
> index a69e5433d0c74fd8..7b7f96e127a75b00 100644
> --- a/drivers/clk/renesas/rzg2l-cpg.c
> +++ b/drivers/clk/renesas/rzg2l-cpg.c
> @@ -2533,7 +2533,9 @@ static bool rzg2l_cpg_is_pm_clk(struct rzg2l_cpg_pr=
iv *priv,
>         }
>  }
>
> -static int rzg2l_cpg_attach_dev(struct generic_pm_domain *domain, struct=
 device *dev)
> +static int rzg2l_cpg_attach_dev(struct generic_pm_domain *domain,
> +                               struct device *dev,
> +                               const struct of_phandle_args *genpdspec)
>  {
>         struct rzg2l_cpg_priv *priv =3D container_of(domain, struct rzg2l=
_cpg_priv, genpd);
>         struct device_node *np =3D dev->of_node;
> diff --git a/drivers/clk/renesas/rzv2h-cpg.c b/drivers/clk/renesas/rzv2h-=
cpg.c
> index 589c4d56ded06de2..c9067341279bad4a 100644
> --- a/drivers/clk/renesas/rzv2h-cpg.c
> +++ b/drivers/clk/renesas/rzv2h-cpg.c
> @@ -1459,7 +1459,9 @@ static bool rzv2h_cpg_is_pm_clk(struct rzv2h_cpg_pd=
 *pd,
>         }
>  }
>
> -static int rzv2h_cpg_attach_dev(struct generic_pm_domain *domain, struct=
 device *dev)
> +static int rzv2h_cpg_attach_dev(struct generic_pm_domain *domain,
> +                               struct device *dev,
> +                               const struct of_phandle_args *genpdspec)
>  {
>         struct rzv2h_cpg_pd *pd =3D container_of(domain, struct rzv2h_cpg=
_pd, genpd);
>         struct device_node *np =3D dev->of_node;
> diff --git a/drivers/pmdomain/arm/scmi_perf_domain.c b/drivers/pmdomain/a=
rm/scmi_perf_domain.c
> index b1d20fecaf3e43fa..fcd9b896bb0c0f44 100644
> --- a/drivers/pmdomain/arm/scmi_perf_domain.c
> +++ b/drivers/pmdomain/arm/scmi_perf_domain.c
> @@ -44,7 +44,8 @@ scmi_pd_set_perf_state(struct generic_pm_domain *genpd,=
 unsigned int state)
>  }
>
>  static int
> -scmi_pd_attach_dev(struct generic_pm_domain *genpd, struct device *dev)
> +scmi_pd_attach_dev(struct generic_pm_domain *genpd, struct device *dev,
> +                  const struct of_phandle_args *genpdspec)
>  {
>         struct scmi_perf_domain *pd =3D to_scmi_pd(genpd);
>         int ret;
> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index 4e0a76f1f08fc64f..c4e9291140aafd4e 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -2046,7 +2046,8 @@ static int genpd_get_cpu(struct generic_pm_domain *=
genpd, struct device *dev)
>  }
>
>  static int genpd_add_device(struct generic_pm_domain *genpd, struct devi=
ce *dev,
> -                           struct device *base_dev)
> +                           struct device *base_dev,
> +                           const struct of_phandle_args *genpdspec)
>  {
>         struct genpd_governor_data *gd =3D genpd->gd;
>         struct generic_pm_domain_data *gpd_data;
> @@ -2062,7 +2063,7 @@ static int genpd_add_device(struct generic_pm_domai=
n *genpd, struct device *dev,
>
>         gpd_data->hw_mode =3D genpd->get_hwmode_dev ? genpd->get_hwmode_d=
ev(genpd, dev) : false;
>
> -       ret =3D genpd->attach_dev ? genpd->attach_dev(genpd, dev) : 0;
> +       ret =3D genpd->attach_dev ? genpd->attach_dev(genpd, dev, genpdsp=
ec) : 0;
>         if (ret)
>                 goto out;
>
> @@ -2101,7 +2102,7 @@ int pm_genpd_add_device(struct generic_pm_domain *g=
enpd, struct device *dev)
>                 return -EINVAL;
>
>         mutex_lock(&gpd_list_lock);
> -       ret =3D genpd_add_device(genpd, dev, dev);
> +       ret =3D genpd_add_device(genpd, dev, dev, NULL);
>         mutex_unlock(&gpd_list_lock);
>
>         return ret;
> @@ -3249,7 +3250,7 @@ int of_genpd_add_device(const struct of_phandle_arg=
s *genpdspec, struct device *
>                 goto out;
>         }
>
> -       ret =3D genpd_add_device(genpd, dev, dev);
> +       ret =3D genpd_add_device(genpd, dev, dev, genpdspec);
>
>  out:
>         mutex_unlock(&gpd_list_lock);
> @@ -3508,8 +3509,8 @@ static int __genpd_dev_pm_attach(struct device *dev=
, struct device *base_dev,
>
>         mutex_lock(&gpd_list_lock);
>         pd =3D genpd_get_from_provider(&pd_args);
> -       of_node_put(pd_args.np);
>         if (IS_ERR(pd)) {
> +               of_node_put(pd_args.np);
>                 mutex_unlock(&gpd_list_lock);
>                 dev_dbg(dev, "%s() failed to find PM domain: %ld\n",
>                         __func__, PTR_ERR(pd));
> @@ -3518,7 +3519,8 @@ static int __genpd_dev_pm_attach(struct device *dev=
, struct device *base_dev,
>
>         dev_dbg(dev, "adding to PM domain %s\n", pd->name);
>
> -       ret =3D genpd_add_device(pd, dev, base_dev);
> +       ret =3D genpd_add_device(pd, dev, base_dev, &pd_args);
> +       of_node_put(pd_args.np);
>         mutex_unlock(&gpd_list_lock);
>
>         if (ret < 0)
> diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/pmdom=
ain/mediatek/mtk-mfg-pmdomain.c
> index 093f8fac2a2cd708..695eadb9d1761205 100644
> --- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
> +++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
> @@ -633,7 +633,8 @@ static void mtk_mfg_mbox_rx_callback(struct mbox_clie=
nt *cl, void *mssg)
>         complete(&mb->rx_done);
>  }
>
> -static int mtk_mfg_attach_dev(struct generic_pm_domain *pd, struct devic=
e *dev)
> +static int mtk_mfg_attach_dev(struct generic_pm_domain *pd, struct devic=
e *dev,
> +                             const struct of_phandle_args *genpdspec)
>  {
>         struct mtk_mfg *mfg =3D mtk_mfg_from_genpd(pd);
>         struct dev_pm_opp_data *so =3D mfg->stack_opps;
> diff --git a/drivers/pmdomain/qcom/cpr.c b/drivers/pmdomain/qcom/cpr.c
> index 4e86ffc85a5b390d..cf0d5bcde7c84f78 100644
> --- a/drivers/pmdomain/qcom/cpr.c
> +++ b/drivers/pmdomain/qcom/cpr.c
> @@ -1428,7 +1428,8 @@ static int cpr_power_on(struct generic_pm_domain *d=
omain)
>  }
>
>  static int cpr_pd_attach_dev(struct generic_pm_domain *domain,
> -                            struct device *dev)
> +                            struct device *dev,
> +                            const struct of_phandle_args *genpdspec)
>  {
>         struct cpr_drv *drv =3D container_of(domain, struct cpr_drv, pd);
>         const struct acc_desc *acc_desc =3D drv->acc_desc;
> diff --git a/drivers/pmdomain/renesas/r8a78000-mdlc.c b/drivers/pmdomain/=
renesas/r8a78000-mdlc.c
> index 75de869872de9e82..8738ea83194509c2 100644
> --- a/drivers/pmdomain/renesas/r8a78000-mdlc.c
> +++ b/drivers/pmdomain/renesas/r8a78000-mdlc.c
> @@ -136,36 +136,32 @@ static const struct reset_control_ops r8a78000_mdlc=
_reset_ops =3D {
>  };
>
>  static int r8a78000_mdlc_attach_dev(struct generic_pm_domain *domain,
> -                                   struct device *dev)
> +                                   struct device *dev,
> +                                   const struct of_phandle_args *genpdsp=
ec)
>  {
> -       struct device_node *np =3D dev->of_node;
>         struct r8a78000_mdlc_priv *priv;
> -       struct of_phandle_args pd_spec;
>         const struct mod_map *map;
>         unsigned int id;
> -       int ret;
>
> -       ret =3D of_parse_phandle_with_args(np, "power-domains",
> -                                        "#power-domain-cells", 0, &pd_sp=
ec);
> -       if (ret < 0)
> -               return ret;
> +       if (!genpdspec) {
> +               dev_err(dev, "No genpdspec for domain %s\n", domain->name=
);
> +               return -ENODEV;
> +       }
>
>         scoped_guard(mutex, &r8a78000_mdlc_lock) {
>                 hlist_for_each_entry(priv, &r8a78000_mdlc_list, link) {
> -                       if (priv->np =3D=3D pd_spec.np)
> +                       if (priv->np =3D=3D genpdspec->np)
>                                 break;
>                 }
>         }
>
>         if (!priv) {
> -               dev_err(dev, "%s: MDLC %pOF not found\n", __func__, pd_sp=
ec.np);
> -               of_node_put(pd_spec.np);
> +               dev_err(dev, "%s: MDLC %pOF not found\n", __func__,
> +                       genpdspec->np);
>                 return -ENODEV;
>         }
>
> -       id =3D pd_spec.args[1];
> -       of_node_put(pd_spec.np);
> -
> +       id =3D genpdspec->args[1];
>         map =3D mod_map_find(priv->mod_map, id);
>         if (!map) {
>                 dev_err(dev, "Unknown module 0x%x\n", id);
> diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/ro=
ckchip/pm-domains.c
> index 17a6334b0b9fd6f8..6699663719987a95 100644
> --- a/drivers/pmdomain/rockchip/pm-domains.c
> +++ b/drivers/pmdomain/rockchip/pm-domains.c
> @@ -781,7 +781,8 @@ static int rockchip_pd_power_off(struct generic_pm_do=
main *domain)
>  }
>
>  static int rockchip_pd_attach_dev(struct generic_pm_domain *genpd,
> -                                 struct device *dev)
> +                                 struct device *dev,
> +                                 const struct of_phandle_args *genpdspec=
)
>  {
>         struct clk *clk;
>         int i;
> diff --git a/drivers/pmdomain/ti/omap_prm.c b/drivers/pmdomain/ti/omap_pr=
m.c
> index eb4ce7cf9c176936..ca329525af5f701c 100644
> --- a/drivers/pmdomain/ti/omap_prm.c
> +++ b/drivers/pmdomain/ti/omap_prm.c
> @@ -633,25 +633,17 @@ static int omap_prm_domain_attach_clock(struct devi=
ce *dev,
>  }
>
>  static int omap_prm_domain_attach_dev(struct generic_pm_domain *domain,
> -                                     struct device *dev)
> +                                     struct device *dev,
> +                                     const struct of_phandle_args *genpd=
spec)
>  {
> -       struct of_phandle_args pd_args;
> -       struct omap_prm_domain *prmd;
> -       struct device_node *np;
> +       struct omap_prm_domain *prmd =3D genpd_to_prm_domain(domain);
>         int ret;
>
> -       prmd =3D genpd_to_prm_domain(domain);
> -       np =3D dev->of_node;
> -
> -       ret =3D of_parse_phandle_with_args(np, "power-domains",
> -                                        "#power-domain-cells", 0, &pd_ar=
gs);
> -       if (ret < 0)
> -               return ret;
> -
> -       if (pd_args.args_count !=3D 0)
> -               dev_warn(dev, "%s: unusupported #power-domain-cells: %i\n=
",
> -                        prmd->pd.name, pd_args.args_count);
> -       of_node_put(pd_args.np);
> +       if (!genpdspec)
> +               dev_warn(dev, "%s: no genpdspec\n", prmd->pd.name);
> +       else if (genpdspec->args_count !=3D 0)
> +               dev_warn(dev, "%s: unsupported #power-domain-cells: %i\n"=
,
> +                        prmd->pd.name, genpdspec->args_count);
>
>         ret =3D omap_prm_domain_attach_clock(dev, prmd);
>         if (ret)
> diff --git a/drivers/pmdomain/xilinx/zynqmp-pm-domains.c b/drivers/pmdoma=
in/xilinx/zynqmp-pm-domains.c
> index 892c0709334094a9..f31a5bbf02640de5 100644
> --- a/drivers/pmdomain/xilinx/zynqmp-pm-domains.c
> +++ b/drivers/pmdomain/xilinx/zynqmp-pm-domains.c
> @@ -150,7 +150,8 @@ static int zynqmp_gpd_power_off(struct generic_pm_dom=
ain *domain)
>   * Return: 0 on success, error code otherwise
>   */
>  static int zynqmp_gpd_attach_dev(struct generic_pm_domain *domain,
> -                                struct device *dev)
> +                                struct device *dev,
> +                                const struct of_phandle_args *genpdspec)
>  {
>         struct zynqmp_pm_domain *pd =3D to_zynqmp_pm_domain(domain);
>         int ret;
> diff --git a/include/linux/clk/renesas.h b/include/linux/clk/renesas.h
> index c9495558cd5c0b3e..e4f805c77b2fb154 100644
> --- a/include/linux/clk/renesas.h
> +++ b/include/linux/clk/renesas.h
> @@ -17,10 +17,12 @@
>  struct device;
>  struct device_node;
>  struct generic_pm_domain;
> +struct of_phandle_args;
>
>  void cpg_mstp_add_clk_domain(struct device_node *np);
>  #ifdef CONFIG_CLK_RENESAS_CPG_MSTP
> -int cpg_mstp_attach_dev(struct generic_pm_domain *unused, struct device =
*dev);
> +int cpg_mstp_attach_dev(struct generic_pm_domain *unused, struct device =
*dev,
> +                       const struct of_phandle_args *genpdspec);
>  void cpg_mstp_detach_dev(struct generic_pm_domain *unused, struct device=
 *dev);
>  #else
>  #define cpg_mstp_attach_dev    NULL
> @@ -28,7 +30,8 @@ void cpg_mstp_detach_dev(struct generic_pm_domain *unus=
ed, struct device *dev);
>  #endif
>
>  #ifdef CONFIG_CLK_RENESAS_CPG_MSSR
> -int cpg_mssr_attach_dev(struct generic_pm_domain *unused, struct device =
*dev);
> +int cpg_mssr_attach_dev(struct generic_pm_domain *unused, struct device =
*dev,
> +                       const struct of_phandle_args *genpdspec);
>  void cpg_mssr_detach_dev(struct generic_pm_domain *unused, struct device=
 *dev);
>  #else
>  #define cpg_mssr_attach_dev    NULL
> diff --git a/include/linux/pm_domain.h b/include/linux/pm_domain.h
> index a382b88a023221cf..a2f6a745814cf339 100644
> --- a/include/linux/pm_domain.h
> +++ b/include/linux/pm_domain.h
> @@ -237,7 +237,8 @@ struct generic_pm_domain {
>         bool (*get_hwmode_dev)(struct generic_pm_domain *domain,
>                               struct device *dev);
>         int (*attach_dev)(struct generic_pm_domain *domain,
> -                         struct device *dev);
> +                         struct device *dev,
> +                         const struct of_phandle_args *genpdspec);
>         void (*detach_dev)(struct generic_pm_domain *domain,
>                            struct device *dev);
>         unsigned int flags;             /* Bit field of configs for genpd=
 */
> --
> 2.43.0
>
