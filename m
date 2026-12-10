Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930952;
	b=sDkoMwds4WoIk9EVhn6LQrWMS5Gxuj3RnnpeKfkZDr1OgcWrJNqJteOIJ4cjcQNIFzEy
	 Ys/O1CzSo9osvSewCpFZjUWMra6TS1DKv7gODgdFNukLVMlerKYUNtaZqDc1SNk3wTuWF
	 3p01M14suFtpN2h2EBiTpHRBSeBVsHX8Nd/6HQ5nKgDg2Jt4WxK43Yd6M1vO/9k1SPAPw
	 2AvJgH62Lo2RuWETXhqMyyFzL8zC3OhWkkg4iW7NXtAqyNfMQLXlj0zKzHI6zMcgbETV2
	 8OAa8XxyN7RK4cvxga02RAq8mdBc/dEvS1a43XdY1DqcSMiC/HEXt5/P2Qp+CftdjgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930952;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VUXEHHLV5f/ilIXlklRDniv91LoyrDv70/wwAKIwwGU=;
	b=zl6Fq2Tujb3G5epr5WCMRreYkDAyBnR3d7RDnTtWKudKtaNW9lEv7lbCe9WRICo3r6+I
	 SbFOctOrQXIlJ6McSX75ErhUl3AJIe+aZ36MYTY85lYMhH1voql9z1SUwpzaW4csuN4K6
	 ICnseSbmEGWv/X3rFW/Ou+Hs/bHG/aDptD+ExkFC4VGS4zdAZmbQZybbq1XzpRCm7orUM
	 pbdyutYHA6STE1RK1fzQ3fvXy9kie6pbQ5y7jAeYeC8sBKZrd89UFh0C1eRF4HbtLsPaF
	 VaWHSAtn3oTdG+Zv6cEcLFK4aGmK7gNQIY4j38sDb/bZWPWrK6gWlFcgS77L5KgyVgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FNQVg9s6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sxny7YMC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317C0606A325
	for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 19:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 317C0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FNQVg9s6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sxny7YMC
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAGLmxf2397350
	for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 19:29:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VUXEHHLV5f/ilIXlklRDniv91LoyrDv70/wwAKIwwGU=; b=FNQVg9s6p2NLSAKp
	0LwAoKRxh94vh2GeUKWGRk9sal0SNUp/ri6aTLNPkceI3Jc/g6j0HlGpOGNLlV7K
	Y3/OcQT6kJMzH9zAQhZB6+v9EWUCO8oS3Mb85QUwv9NyAtiUnLRj1VC2bzxtIyrI
	wtjRYeMXwpovOl2z3UcgBWxEQai8YtpR21ow/P5m7yJpBvZcXvKaF4OiDZcIJk5H
	uurIf7iXOIL6Pdaufe22ifEzZ3es+9J8zBmVkJNKvX8TgTYnsDRbJQjeQd6THA5x
	jAr2zEd1xHnISsM1LvvQwOivmwFfpzHvvwwE6wTpQ1o8Ix+ZH/qiay0JrKCL9u8D
	wNdjCw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2nbqj2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 19:29:11 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso96359eec.1
        for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 11:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796930950; x=1797535750; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VUXEHHLV5f/ilIXlklRDniv91LoyrDv70/wwAKIwwGU=;
        b=Sxny7YMCGhMtXtWftFkuryWaqckVP8/UHzWlbMrX+k648H66MYZIH+FKtwhsp+OTcm
         1DMN1OaI/Ivfze/e/Pu1QntzvOQg4Xr9rouhjM+H7XeX2/O8PanTScsBHsl/JCBnksmu
         9Q+hS37eEFHsSiUPIHFPl08BgXl92/WySCG3P5ovTkrtXg01c31v+jlnpPaFOgZywXcD
         9a5vkrSLpQoK+v15pJFG7gPPUC8rEc5PASDV89yUJhjfPn9wx353MpkgB/cKWaz4Ri1F
         G5kCDz+b0IvnNu7Zspgw6bIFTpKQIO+jifKlwnKvb1wRWXVBeXNmq1j+i2NV8eKBeUI+
         GTaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930950; x=1797535750;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VUXEHHLV5f/ilIXlklRDniv91LoyrDv70/wwAKIwwGU=;
        b=zzOVmY1GeoevFejTHgWi16Q9mIt+i+6BBx2mb0WAUDmK7kkq7OtLX05mUro2Or2FtO
         8UZHyQd6WJuhB4rcr9vYzcngLewr6Fv/vgdid3QuHFaVw9xsmrOch6jOFHI8hWY6or9W
         Ia2m9RbL28XJ112OFfsYXERekugnjsmcpNP+79dmEvc/vhg0kMkMxJcU3QQGaZDPC1NV
         oFlISyexb4dnmcwrS+BXhwtYLO6PQW0cV5vk5ejVy6klnN9HwTQQjqyuL/R0zjXTQhzG
         iADuYUqjvOAwGPeDoepbrAmrWvbW3FGXj5Ye/oj/yxBRzPBfJiUNotsSMphhRsc+0+mn
         UqOA==
X-Forwarded-Encrypted: i=1; AL+hErE7Wisu90K/mLkBgjek4e0+AlcdZl7uc3XXCvP2mIZ1AtZWrwDnrjZeNvpkjzTKqnTmGwD1nIWu9Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z/cnyB3j2D/AzipYK/tBeM4gKAHnHnURgb7FaDYqRPkxB3Qd0In
	9uf1a48Oh2WyCUwTVeuSaoSTVn8yLmQ9R2jAHqN2eU0V4tu3qU0lG56uWupvhCPWfTAaUWKPDlY
	NNQrh7kLSx4xYcHMHNghWTZK63uTqxr82/iIdbF8UHhOcUqSWzcvFwKkzxjmIdQ==
X-Gm-Gg: AZFdTZcW7tqs8SwQpMQK15ofdegZHeCJi0ySB+9CTUQ6EPpmXNYnw4nObzUVdcB4C5X
	VZl6zezWdFbp4Qfvfq0OurHRVn2UIYpJsZNWRdvGFh/WIh+D6zt8eisAHbnKyyx9gl4qJv9A3wG
	4Wkq+ZD5aKmA5ozSKxsD7K7cXEaN6qmVY1C2Il+RBpiIovDqjy6ldq3I2fvtKkO510Njw3f5g2h
	6jAbpleySqnz40HN1NfMtLKpAY9KCxhw2KJ3Ej2vzAsWa8IkJFaMbtIYvlJNOBCv/oxvykKL00x
	uriirQAU1LtEtr3MffG5LLH6CILxrNVNgaKm/nnceQW++oSQI2h/yHiCKXjSATq12XvNEAwKWqq
	WEK5/YvKMBlVUPzrYGJJf4tquI7KKggF/rh7ZXR4Y1U91/uGp7vImH3JiAfiRT3vJt0fclYCXvA
	==
X-Received: by 2002:a05:7023:c012:b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b614ddf526mr419999c88.20.1796930950562;
        Thu, 10 Dec 2026 11:29:10 -0800 (PST)
X-Received: by 2002:a05:7023:c012:b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b614ddf526mr419967c88.20.1796930950008;
        Thu, 10 Dec 2026 11:29:10 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b615774fcbsm470013c88.14.2026.12.10.11.29.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:29:09 -0800 (PST)
Date: Thu, 10 Dec 2026 11:29:05 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Cc: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, reinette.chatre@intel.com,
        fenghuay@nvidia.com, arm-scmi@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, trilok.soni@oss.qualcomm.com,
        aiqun.yu@oss.qualcomm.com, yin.li@oss.qualcomm.com
Subject: Re: [RFC PATCH 3/4] firmware: arm_scmi: Add SCMI protocol support
 for MPAM-Fb
Message-ID: <20261210112905.000038a7@oss.qualcomm.com>
In-Reply-To: <20261210113420.128-4-huang.yiwei@oss.qualcomm.com>
References: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
	<20261210113420.128-4-huang.yiwei@oss.qualcomm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3NyBTYWx0ZWRfX5NanPU51miai
 appdNrAbz4hnRFR0OsrJVjlDSKSpuwHfggq5yHzpjIepklLW+xbq2hLSOXcrPE7MYj9JvQWevaK
 catqgbcSTRhLsGXRz3u5Q2O7l6RElevvZypjaMVW+Ef8YMJCvFbXuMfuLeliu06qoRgm35cDaSd
 JpL6kLVUl0FnmdIjRxzoqeeiz+QXseFWp+NBh0FpZLTWGy+uCcQbHSewpA2YSXGHg+rt1BTDVYs
 3YMZI/utZ2V5H1Dluot+bMV0xbnyRwEvpxrhJAtMYVpuEgNmYK+KiSypvp+az9U2c+rAX3FF2vI
 cdiWJ85pjPMfeaRoKzudlmlIHbfzpzJRgHsd5lJ0AY89fe87oXUrrRGRN6u3JZBDN+jEzIkxYc7
 hRqkLH0SNUfMmMtN+jB7C8bIUrIXh4RUuPA2TmCoAhvM/BLvefhzZ9Rq13uNGpgiGGZhxQ/ukKN
 ieWjyBMqr9dhGk3opLA==
X-Proofpoint-ORIG-GUID: iFHHPC_nMbq58CKikHYJ3lajZZHB1sWs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3NyBTYWx0ZWRfX0yBpmU9ZHo1q
 iRF5cNy3ah+QDi9tQNh8ioxn0b2j34cbTvVrtm3w8xPKzcDZcPnaG95TTpjVdFKjFiH/bsbH11j
 G+9bNKoII5j7ku1tO+eD0LxqG/GR13U=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1afd87 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=WbP_ZxFIo42xTGbIn0YA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: iFHHPC_nMbq58CKikHYJ3lajZZHB1sWs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100077

On Thu, 10 Dec 2026 19:34:18 +0800
Huang Yiwei <huang.yiwei@oss.qualcomm.com> wrote:

> From: James Morse <james.morse@arm.com>
> 
> The Arm MPAM Firmware-backed (Fb) Profile describes an SCMI based
> protocol to access "Memory System Components" (MSCs) in a "Memory System
> Resource Partitioning And Monitoring" (MPAM) enabled system.
> 
> Add SCMI protocol support for MPAM-Fb MSCs. Implement the
> MPAM_MSC_READ and MPAM_MSC_WRITE commands used by the MPAM driver to
> access MSC registers through the SCMI channel. Only version 1.x of the
> protocol is supported, as the message layout is only defined for that
> version. The version advertised by the platform is checked, as the core
> falls back to the version supported by the driver when it can't
> negotiate a version with a platform advertising a newer one.
> 
> Signed-off-by: Andre Przywara <andre.przywara@arm.com>

This doesn't look like a valid sign off chain to me.  What was
Andre's role in this? Either Andre needs a co-developed or
if they handled the patch on the path to you, the SoB should
come after James' one.


> Signed-off-by: James Morse <james.morse@arm.com>
> Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
> ---
> Huang Yiwei: reworked to provide typed msc_read() and msc_write()
> operations that build the MPAM-Fb payload in the protocol, instead of a
> generic message transfer operation.
Other than that, LGTM
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

