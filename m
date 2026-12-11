Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002881;
	b=zqZSAakQFuqusryWM585GqhnvdyDQ+AQsiSD7D4xZO/9RqtJ/rgr/DqxPX4t0nEO1smR
	 t3FTZvcwdzrvRWD8xl3gbZTUGBriuzpir+k4LA4GCJfcMmXwB7/HNd+MR4E82ei3TnjUc
	 /yPy4GjtcXRCJ5dlVOamdg7hlvG7xY2xGngoMnfkXGdrUy8xwMEiPV1SST8ADWBgzu7EH
	 PMcYz+UmhXv2wjtJlmbf6AeNnRD/3YCIEtdwmIyqWHYP415KSJCTA5k31mvHUoFa9hM6t
	 HEvfLRpNgcWVsKjzqY3pLLNcgUw8ujzj3WlCpHiiO4uPFKLjvdNuC/YQKDom723ZuiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002881;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=;
	b=v9ZoI8jOSq6sN6s2x4PRK53b+pxgnkVCUwsCC9Pa6PTsiC9/dvtM7AlP7RmAXn1cVlqS
	 yqMejPth+tUhgHI/bH++9UW46HAde0RqeCW3KeDaMBk0RPBlqMuJRwUaE6XVGgbY/tjVQ
	 T/bQ6J3yiAYAItZjtxL6hWvVhGjZv0mn/PVeRkL6x02vve1Rc8kWNyuWInWEXnygBR+PS
	 9BXgoxVNbzj1lmiB53SxZL3mGKDjHFaK8wOAgfX27t84PneUHzOV7Wp0ZrhgUMoVkRaLG
	 AC3NAFoP+qplqj0hLyjCQIvJ6a2Y56w9+0oBBqxj9/oUASTZBPpgnZRpv3Ecx5o6xwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pRqPBwn4;
	dkim=temperror header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRtJ3xVo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC42606A327
	for <arm-scmi@vger.kernel.org>; Fri, 11 Dec 2026 15:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBC42606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pRqPBwn4;
	dkim=temperror header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRtJ3xVo
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvW8O511407
	for <arm-scmi@vger.kernel.org>; Fri, 11 Dec 2026 15:27:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=; b=pRqPBwn41FzROLwc
	Dm39VuZ6cjd2ev5V7ChsVjrXZYFueUMG2saG1WStC10lz1o1kbWgEbJCSoM8ZE7F
	nYx7TpAIIrQTbh4SzhH+0IYqgaGzG4FdV6p4YfLFoH2IbDmN7paErDugpS9iQYXn
	hBJOgtvnVdywoJNFQA0V+ZaXHMrtLg7XfMfkHqMfjZdUBbdmMyMgQXQUkJGCbd95
	77hCwTWco0t/sWCokOjdNTYAPovnOzTOqRSj6ReO/KRWNwHN0fbF++BuDUp7VLsR
	MKLBc2Sae/dmPsYuYLXEsL6yHwnzNaNt/ZenFP9W/gaqyUElxILMTDaDLEley4i8
	x5U/UQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1w0u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <arm-scmi@vger.kernel.org>; Fri, 11 Dec 2026 15:27:54 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2ecff433dso909552137.2
        for <arm-scmi@vger.kernel.org>; Fri, 11 Dec 2026 07:27:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002874; cv=none;
        d=google.com; s=arc-20260327;
        b=NXQBNPfdLP/oFp1oFQUhMdmKUhLwl+QOTkWv2JFogHOacOszuuEVnA4NaWGDDCbs0K
         M7dh4unfzy1KMsw+3wxUE/inK9Wq/2aBTjolxFuJQcxVptxO16zDodT6YS+K4xt8Geec
         Deve+yCKhRn/K6wsqIqe2cTUaEK1doeRgU9KHzzbBkMhoXbBV3qYfBuWwPOrh9v3YWGr
         An6kIEw9P0RdzUO05ZARcH2vvyJ9mWPzPeeskminrD2xFE0bMiMe2wSCF/2HTbGUugHY
         8Fd5oraXMrf5Bb96SNUuKIbn298ReoBXiRfcC3fE1eJtjTJ6yCZD2W6amhwmp0ZSHxhw
         eK0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=;
        fh=UubulofNRizZmeSYn3DeOnVm4X4kpehHdE4lFMhgxuo=;
        b=aq23140s9dnQIfSRj/1jQbDWBtjzGKps2rSkY22tKg4YRd/RrlMynGY4rZKM/0G4av
         zqm8aiexhzLwraMHgavMadKdaf/wsYN9i+WvrINoQUjlLjmWvDJ6eoaImqpApDxWd7xk
         ALeDUs3V+LRRjOl4n7hd8XnkGAulqPS5dmYvL8VxNO2yY3Yl/9hX7MTvcRrOFHZk/6yy
         fz96RcGi9BIpuIBBPy4q6Yw38r9JLYLPWa1SzJsjOBOQaj5tirYyEUtM9IWhXLCrFpGX
         Y/KGxb3R0tGz6MTN+Pz4g/jB875h3AQoTQMx0I/L0ppBwzSgwI2i9nkLX4Xoms6TGINX
         opuA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002874; x=1797607674; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=;
        b=KRtJ3xVoDVwnZZY2DMV+JZar/ozeKiMPwkpOdtq1uof8Zfl5W06EeoZdaTOkMb3boY
         mJtHwSFpYgshPfR/oG9LeOveUusQyiDapYHbhyE2XMGsKaKIwBpn/5LEqoXxKpmnSlJC
         64O1UIjrtW2K4RYqmQcCdHQijne3k51xqJPxXnJnVPgNZtco3XZVEEhUQ8OEH4VqLurU
         0gwdf2km36HqobDumhoxnol5vv/3gyw7j9XdkSx14BrfhXQygzdkg+PKj2SP+Sp1H0DX
         f0csdqRU2m/MMpVcWLiYZeYp3WYwF6FVh/LMz31FHXFAAYxlhAe0S6phdXpyaHweUZQC
         eKRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002874; x=1797607674;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=;
        b=DuN/qxObRJnxIeVWTCoZ0v0sSepRodSxYI3FQgIQ0pYxusTFrVj38QkFEqmQPVe4UZ
         O2/P13Ljcy597T1Znx1Fu9ESv4D3tsOqvRQ8VQG3yiC4omPnIYQ0TA/DweowoVhIvDXh
         Ew9ijDvPT2PYnpnkowWyvopLE6Mn1PfqoCSTVkOecagQ0MXBAsu2bH4M3Sqbnv0ZMfcm
         1gcV/pE9Ya5LYOZILA+LpoMTYOelg0E8SwNB5Lnmnk+DsThtC2W8eXqd/WAh1EovQySb
         ZdQaJa4FznFfxSeYggDTxjna1XJkxVjWmyBdAVrtgKSvn1fbDgiHxh7Wy+gP4nzZqctl
         Dj8A==
X-Forwarded-Encrypted: i=1; AL+hErEzJ/tvTkVD5q/+Fm2jyLzlUP8VBvKdiKaZk+KAGdkGudTIDJ2CVAPLbNjRGEfppBOuOSFebWBNRw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG5YI6Uz3v2W0LvZgDU9GAQsPW5A2mVTfZ9ZQWzp+pthu7Zdw9y
	kJMNbBLnMBezGJOkkY8O1y6DCPpTsjrlwK5wjHZDz6tapY2f5iWHrFRJQT5GPAwq1x32Q7EMRPv
	AkZC6ECbxT5jgWWz+b1KpW4Gi/MN4Q+E9DpFa3gnYUl4XqmF1pacQvNYNjoYJzJPXqNoK49LvVv
	KGt2gAXti1Z5nIuzTaT1dgbjSlFpLxIWMj9kiz
X-Gm-Gg: AZFdTZdP4ae6Rgkvg/JbnJowBiUySHSrbZmfxxEtU+kjBLhJE9r0RmJt7JejLiTouPM
	YTFEK9QB1dBd7VCMo+0mf443VkZgt/C0hig2ySnOKVY6y2ya2ylFnNY1GhPEhqVuu0WqvcViQLq
	kV1zQVF13g0TiFouFjCePNoPFyCu00a4pvbu5G2ihzozS4dUZqaoVwuAH5g+rbvCWsl/P4
X-Received: by 2002:a05:6102:50a3:b0:7d9:19e4:3878 with SMTP id ada2fe7eead31-7db732f461amr2462174137.20.1797002873943;
        Fri, 11 Dec 2026 07:27:53 -0800 (PST)
X-Received: by 2002:a05:6102:50a3:b0:7d9:19e4:3878 with SMTP id
 ada2fe7eead31-7db732f461amr2462128137.20.1797002873420; Fri, 11 Dec 2026
 07:27:53 -0800 (PST)
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796043912.git.geert+renesas@glider.be> <c4947487-7e17-4ef5-a782-8772b2d090ec@app.fastmail.com>
 <aw_55_fD-XbwhzjA@ninjato> <49bf6352-311b-47ac-bdbe-18785a5e7c8e@app.fastmail.com>
In-Reply-To: <49bf6352-311b-47ac-bdbe-18785a5e7c8e@app.fastmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:27:41 +0100
X-Gm-Features: Aa3M54owLe59LY_V6JwaEudtqdmzTd_R9QaJ0vhTPTfQXhNrkOBg5wmFAhA0nfE
Message-ID: <CAPx+jO_0PDx1muiCncr_t=kQsLmGWmpkbfNR=x37A1HasKqm+g@mail.gmail.com>
Subject: Re: [PATCH v7 00/14] R-Car X5H Ironhide CPG/MDLC SCMI remapping support
To: Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-renesas-soc@vger.kernel.org, arm-scmi@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
        Vinod Koul <vkoul@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Marek Vasut <marek.vasut+renesas@mailbox.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Kevin Hilman <khilman@baylibre.com>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
        Paul Elder <paul.elder+renesas@ideasonboard.com>,
        Cristian Marussi <cristian.marussi@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: LS7EYHNe92jxU5T4qHIQm0G6L6sxjVoL
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c167a cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=3tNNdRPdIHCmiYMDWxEA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX7DNS9p1054Kz
 JsQCnxlg7Ute70kC67/y1KAp1E+2afOFFQ/4VpI8iEBZQTL/PACqxqCNFjBlGRvyGcoWnj8aaqm
 jpd3sYd8064FgILGkTqgrsUg45jr1OGVz+Na2ELziNvJ+mp0CI+N36mS9R/rMgvFSnN5v8VvMco
 aXAMyB9o0itFILXyo1CDZst/orqOWr3NEsAy2bPXSP8aOEk6IbGW663T/TaAcp+ob1DpSReysq7
 byKHvpe2l6IWB8NNqOaA7i2IGcXChcquMiVUXGfmiEB54fomn0WZkIJ9CjTxb6q9Jq4/9ZRDit4
 cb4U6gYf4kPuVQQu/GqTQ13OQVBwBIK7RnZS/lkg/VlBiC5S1hG4l81vrMLTjPEEtBAPW/g4biM
 Q2/qWhZnx8U7dLDG+xsV1FDjfG3YTMXCjmksttJlgT+oMu4AxGlpv3xQmNtmkZ2kWf6R9hVVvGD
 kiEgbHCBk73MZUP/iIQ==
X-Proofpoint-ORIG-GUID: LS7EYHNe92jxU5T4qHIQm0G6L6sxjVoL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfXyh0VGwwyhm+e
 SK9/gqbiO6dSo/0rw+ZtagtsZIF6vVOl4kGKde0PSl2zZHJVVutIMuXQSFTTp64JEYMJ6UnFv+Z
 8w9pgVtzS3pCqyPJ6/Q21d6OwQ27Klo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110061

On Thu, Dec 3, 2026 at 5:52=E2=80=AFPM Geert Uytterhoeven
<geert+renesas@glider.be> wrote:
>
> On Wed, Dec 2, 2026, at 11:58, Wolfram Sang wrote:
> >> > Dependencies and merge strategy:
> >> >   - A targets the renesas-clk tree,
> >> >   - C depends on B, so both target the pmdomain tree,
> >> >   - D depends on A, B, C, and out-of-tree SCMI quirks, so needs to b=
e
> >> >     postponed.
> >>
> >> Are you happy to take patches 6-13 through the pmdomain tree?
> >> Thanks a lot!
> >
> > Agreed, these patches are good-to-go from my side as well!
>
> FTR, I have queued patches 1-5 in renesas-clk for v7.5 (with a few
> more r8a78000_cpg_-prefixes added where it made sense).
>

Patch 6 -> 13 applied for next, thanks!

Kind regards
Uffe
