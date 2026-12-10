Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930457;
	b=lMPrxzl4dJ0Ia46VtQiyDxTuGC8zqTynW2u3euQ4fsyRsfG+M+20tdMiQag5FMEj9sWz
	 M1kFpenNevLIM/L/Ew5kEqK00mwgUk3r/sQ9ua7Z57gBglObiWawI0PVt4mVez70gi+jr
	 ChRm8C4zpjMsjFMNTjUSt4KFNimtSfFzxqzTWJdkSHtrbhLOhjetbgP9sUl/lcSlt4MSZ
	 ENYoZR7V9pA56/qrWivzF+3tJ4lilO4WA8/izFdPwiBlFplxqAYAFdvWkfYqT6NCYD703
	 Ul4v3sgWWjXCFYtT6gpAfk+5Fp526/InclkEuUnlbQA26fhI2rwBPCdFPaiNoIUbAOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930457;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=++FD4xT21pau2Nimsy2wsb79TsH9fIyBq3pozSIXuCs=;
	b=XOCcDW+BJ32Li1PToFkItec5Qq0b+bR1cEIatDXeDPvVKWHJjB7xvS9DJuE30Ea3lOhm
	 39xYk75r/xGlKBfBVlB0jmGZfIr57YHbAG9dFjtGodAaRQlgSPH/APLs1fFklTznD4uq1
	 mqDNtGsjipvHbAzjcoLH5ambZLksbBWc824s7RcvWI10kXIarIV9VbL0pxCK6ntvt7yvt
	 oGHemwcQsY6LBqMw95Jy9xjck+UW+8JBuS8E47L132bWEuzzwPnNwQliRB0AeL4G4hxJD
	 LPIohxR/HrAZygNx8qb6YX/FR0BZrwSN8RTWR12PVLB9mV/qx6ueL/0bHJHiATCYq1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nfIBr8YY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S9llH4Gu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F334606A329
	for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 19:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F334606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nfIBr8YY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S9llH4Gu
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAIT06q097817
	for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 19:20:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	++FD4xT21pau2Nimsy2wsb79TsH9fIyBq3pozSIXuCs=; b=nfIBr8YYqlhRwpRq
	rzdNt2YHtlJCvXBj8FOxB/G65tPubs1YghFC3DqI+IL3addwulnGdgwUFIt8woTY
	RnTIjoJ6E+/+Ri0GGY2NVxTRH9FXuUcvguq4Yo/x75TkLOPyNDcjlLqJlvSbu8SH
	+SpnmsCCKPdQsNL5IFkGThIec5e0O/75SlaZQgdo0Uma93xgZCUMpJRNn9WiH4m6
	dZV12JtDlcJZIZqI4xYSEcLeG1XXCeZ3kT5npndXrd8H/vqrT/f4CtIub8kXmJX/
	qmc6CT7DxzCppcy6zy0ng/58lLZcJonnzjz3Xtq8gqisLjnxreoekLtG953CZF0W
	BYj+Rw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqngk8ym-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 19:20:56 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3875029077eso234883eec.0
        for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 11:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796930455; x=1797535255; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=++FD4xT21pau2Nimsy2wsb79TsH9fIyBq3pozSIXuCs=;
        b=S9llH4Gunw4Ynu8jJocILLysOmtJQBwSBsyV/ah2vzAqhQYUT5aHQOW/KBOW5rouJY
         97GuaipdkTGHm34tvifCVK3GlBPRAPFciF0ZTQJgrJ9X67vzXFHc0zkVd6nTJ9gnW+6F
         I+99CbfdOdepdbD+huO4+vTTJr7wYuPp3JwSY6YovdRdyyMyQUMaHeWGdFx7sF8Fd7uK
         P6QGqp2+tPI+sgubOen200QPJC4C3LM4/p72V3OFxuF+jsFdQkZvPkupmJiPRMmFdCPB
         5AvxAxvWn+7jC+SW9rY82IfKzyrHwFDFHfZHGmxdX3P7eeJ0re+6xKQ7NbjOq6UhBSR3
         aTEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930455; x=1797535255;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=++FD4xT21pau2Nimsy2wsb79TsH9fIyBq3pozSIXuCs=;
        b=2b3AQSM/p8yTmRlWhZDMngikBHzHLDen+rYLtMGgVTQ1A6NG8xHFNmm/XZwfbDRNyk
         Z+pHbS3GB96tMIXSI7tyAKXFASEDGIa72W7imi1L0lASeWVaD3OlAAbsHDw+60xmdzNi
         3jqT66pQarPBHnmz7dPkQ6l+ZNA1eWOkNL6hk09LvFOA9QT1NijbtuU1yz/3hyRwRgPL
         /mfkBHIjCyyt5z1ycEuqov1OrE5Wqkcn0/DSDAs7amuHscBYCT7c1IbHYPN/mj9FSKzv
         zy78N2Zsj9LvJtRxvWp3w04K1Zi1YM7vt1EJ//8Bv+qRmUjqt5dN7mdTHirPTb9Z1IWS
         Zdiw==
X-Forwarded-Encrypted: i=1; AL+hErG1IuNrvAHNzifFe7pK72CinRnvHGxNKkOirq2Wsw6K4mFOKZ5SAR1MAg23Q54urPRwFR9S3OWRag==@vger.kernel.org
X-Gm-Message-State: AB4q+uFpSH8haTat2R4yO3MfRbges7D6eBguay4R4v9LUYMj/zqblbU2
	BUarJ4g3UmjLWfkMnweoy+EHcz/R/2AiFd7gzJ4LSEDFReQiTQIdETqtiIVQtf4O8g1Nbm8QKTP
	1pwzz03E/Rkoja4sl/HJ1eFTLc3JXVRfIMGh3WPmjohvU0+BjB9hIhCdBYnBThQ==
X-Gm-Gg: AZFdTZc7OOY30VBrUNpAl8utaLLBvVk29a9Uq8XLUt0RYOG8XLzRuxe4cOthljwoxyn
	IJY5cD81xALfc+DxEmcOkrUp9bxJ+qOkVzrqBxQoDE5ktzjVKZrf1QGXYuEsabKEhiUetCI8NkF
	Tg0yshrX8UU1XC8mMlCcR8prc6sj/BUIzVFgSF0MUk7d+CwDg+g4WixweQl0Mh9Ll6W0Ru8eCwv
	kt1dB7D7fnkummsMBzRsggNePlJP7hFC1qlXa8hJjsbwFO5+/bQAyLqgdVtQ3b0uwdqkf3JukCS
	0WWjf9bnniynKlDM678BcoOsgXVWHmnXuxa9VvBW4txyeRjqkYbaWNhSxP6RD9g2it2PDpAs7eR
	NZq/lM/Mzew99RVI1ZwYF9wse6DDYmhMMIOKPGjP254vUT81RSfNRB0HL+Rmfaq9I0OoJCpQ6Iw
	==
X-Received: by 2002:a05:7301:580b:b0:387:4c2a:ecf4 with SMTP id 5a478bee46e88-389e368c136mr72629eec.41.1796930454919;
        Thu, 10 Dec 2026 11:20:54 -0800 (PST)
X-Received: by 2002:a05:7301:580b:b0:387:4c2a:ecf4 with SMTP id 5a478bee46e88-389e368c136mr72567eec.41.1796930454267;
        Thu, 10 Dec 2026 11:20:54 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61574bff0sm523314c88.9.2026.12.10.11.20.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:20:54 -0800 (PST)
Date: Thu, 10 Dec 2026 11:20:50 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Cc: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, reinette.chatre@intel.com,
        fenghuay@nvidia.com, arm-scmi@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, trilok.soni@oss.qualcomm.com,
        aiqun.yu@oss.qualcomm.com, yin.li@oss.qualcomm.com
Subject: Re: [RFC PATCH 1/4] dt-bindings: firmware: arm,scmi: Add MPAM
 protocol
Message-ID: <20261210112050.0000515d@oss.qualcomm.com>
In-Reply-To: <20261210113420.128-2-huang.yiwei@oss.qualcomm.com>
References: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
	<20261210113420.128-2-huang.yiwei@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: t1LVQJYwcqr103zSPl4gBf7bOqcOKwFA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3NyBTYWx0ZWRfX8l+au5ESeONj
 1ocMAfUiSDX2nceDsUu1lDrg2wVIvntUBSnZZPGAiGicjSuOd28vkY1FTqR9QGb3chaGwc5vN3P
 DOXn6yOrpyZERz5/i146H1PJpT7mn96j28kawmwthkO6cQmIU1hQ/hie1ty3D0BMbeY21DKeiOq
 Jx6mCgA1U11Rap7zIiwW852Hfnu+ZJsZnDim2v5ycv3VX8jk1N7jBDQG+Gho0rbuFW+s35luc33
 q7xqZSKRrWeNs2b/aT6cTVfmabmoDNDVno3eiFydau4h5pSUv/R8Yf7zvKPZ9IWeIsFF4I2KO/P
 dOXFeYb6WW/6yWBrYfhZDmCBTtw4/XAE+gh/qv//JvEcwCOp2N7rIZp3vfggrG8cSJkyI6IxeOW
 i1bfsxRdCikV147hAlifrtZ90tIDVwscSrQA+6Zo96fvulZ5SVi0AgDcHbvggDGbSpWwML1WQ1t
 1Nj7zu9YOsjz4mtj9Rg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3NyBTYWx0ZWRfX+rjZxpMqUNGy
 02nHeCb+rqvDGcUfsIu/yJr/6yjZot4i6kzmdkaWWWW4LtrN1R7vRrbO0lgr4b7Dg7PasQFY2Ai
 ho7umzaB1jaevjqYX0Ln7IB67ciJThI=
X-Proofpoint-GUID: t1LVQJYwcqr103zSPl4gBf7bOqcOKwFA
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1afb98 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=HheOeTSIJhPMalFq_oIA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100077

On Thu, 10 Dec 2026 19:34:16 +0800
Huang Yiwei <huang.yiwei@oss.qualcomm.com> wrote:

> The Arm MPAM Firmware-backed (Fb) profile (DEN0144) defines SCMI protocol
> 0x1a, which lets the OS access the registers of MPAM Memory System
> Components (MSC) through firmware, for MSCs that are not directly
> accessible from the OS.
> 
> Describe the protocol@1a node, so that MSCs can reference the SCMI
> instance that implements the protocol.
> 
> Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/firmware/arm,scmi.yaml       | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/firmware/arm,scmi.yaml b/Documentation/devicetree/bindings/firmware/arm,scmi.yaml
> index 6fc44105f1c3..098ae3f74d3d 100644
> --- a/Documentation/devicetree/bindings/firmware/arm,scmi.yaml
> +++ b/Documentation/devicetree/bindings/firmware/arm,scmi.yaml
> @@ -324,6 +324,18 @@ properties:
>      required:
>        - reg
>  
> +  protocol@1a:
> +    $ref: '#/$defs/protocol-node'
> +    unevaluatedProperties: false
> +    description:
> +      MPAM Firmware-backed (MPAM-Fb) protocol, used to access the registers
> +      of MPAM MSCs that are not memory mapped. The MSCs reference this node
> +      with their 'arm,mpam-fb' property.

I've no objection to docs being here, but oddly there aren't equivalents
for the other protocols. I guess because they are documented elsewhere?

> +
> +    properties:
> +      reg:
> +        const: 0x1a
> +
>  unevaluatedProperties: false
>  
>  $defs:

