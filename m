Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931319;
	b=zewzLjpzNI3iR/rhQzoDBfdqmpbJBOmWRjGxaimX5tgmytFF43NrXRuin9OZSb82XSzx
	 43qpb/7NTuq8ETvli6rwX8f9AeUB/f0dE98I0SNrbOUK8r3K6/63V0CD/ijaiETmbuLfR
	 8YCVPS2TPpeFrGLL5ZwE8yPrf2vG/+PnwQ/8TScrdJjT7u59ikuO0SVPcy3oYNjak4bno
	 zz1t+MFHeAssvfFle2IfrFZ6fZFygYydMVsKAJMKJJwA3PrKdZZNl5qFM0IKoCib1AfKc
	 8itx7vDjMieNBiSqaIox6hyK2k7JHvF4sueqTw3BkbOkX6ygzO5yM5cjdW6ISnogxtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931319;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cXgg3rf9HxNaD6dniZQ8V21gXJGh4CUAUi9ECTIM0Mo=;
	b=xhafPs8tBCuHs3yDYcFntVXTdyivdVcFoQWCFspq1KagrPLEqXxk1uzXP131PA9kcpPA
	 Gy0WczI4S7MoRKHkcFu6u1whtDpyGmNxjAsAs8jwtYlkbiypHwRRHyVrmCnoSakwRIYMw
	 ET5kze9lXUAs9VDAEls0BVVRX0tBrIuph7vSf26HUWG6oTC903FubHHpxK5BeHX592wfL
	 CC+Ii+WyebHXuzG2ZoRIoREi0Wuex50PY4xlGlepbu+PNHsEK02zgtUxkKacSLwnqyzX9
	 cFiYGsCfRZB0j2dz6ONhW/BgefcZtk0sTrkJqGVxJ5QffjYWw5xRbkL33KLoVFTzAGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UsIZ0SbV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="TY/hlepZ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 826AE606A31A
	for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 19:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 826AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UsIZ0SbV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TY/hlepZ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAFxdah2669097
	for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 19:35:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cXgg3rf9HxNaD6dniZQ8V21gXJGh4CUAUi9ECTIM0Mo=; b=UsIZ0SbVGGobSHEW
	xfuSdGDBqcWGwxHnt7dqKymkUNvLRa7UdgF/Llid1z6BPIEIkhJvPgCo3fZfXV+l
	Vo/yTt6yUSb4g5mPO/W1bJQcBe67nS4L3NLvRxT37z0c8OM7d/CB51KeKu6+2Zud
	pJl1BvGoNUDLjaJ8BLLMuoA8JKKhxtj2U+YCcpof5yXTgpTTnVABcEuWMwcP7Q+S
	7NyFPJfnuNJQ4QW0vMTwhDn8BOyAQNcbXXS4jl1w3u4K9hzeUBq5vFrTPK0jHQpb
	QJIGwdAATEPzocoeYoaKmEFhhmNrbdGziWrJkJTX6uvGu++V4sIoyv2+dcis9YjF
	lr3qcg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s2j55-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 19:35:17 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b58410c467so155760a91.1
        for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 11:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796931317; x=1797536117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cXgg3rf9HxNaD6dniZQ8V21gXJGh4CUAUi9ECTIM0Mo=;
        b=TY/hlepZo0aK8EEMmDGrIY2GCxL4Bpow2qWnPQwgc8l5DPX+bu+a8vw7XA+slqOetf
         HsizxRlOaDsYn7EfqeDvzoJ0aoUhG9rhjaCXzO+Yx7sbj0jdH7WrOvSiwumAk+7FFFZd
         yllsTXegD4kCqo3UvIVT2Al2VEsAlN1cayk5mm4sO++bfEZXom3yDolBbzAiKmKhqb+y
         I0W5ByTq/FTXe1QimKezDcqWQTJF5w7gozbNDz8dKtAWYCZTenlsz9ix1Yn6uhWmTfbd
         n5rF/gHuaiCHHRTE4N/CIwgjitMrYE4t5F78fvffSOO9zoeapLjbEnDRM7I7Qdke4OF0
         gsVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931317; x=1797536117;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cXgg3rf9HxNaD6dniZQ8V21gXJGh4CUAUi9ECTIM0Mo=;
        b=vFAerS4yKA2adobQ3uY9EswNatEwHMa4pd7ggm0oe9yvW+hFuWn9pSz3ztgaKlK9VW
         Tcqq5oVMNK9n9yfkFSWxrwv+zW2crmRnOXIOUNAPGOL3suv8js+NiknDe73EYencn58h
         qaJ2dQ4uTrx8yvLI/j6sO41yj5vezSDwDQFniOjvMTAjar7X3tzDPbfByDHTlQ45SbjS
         GX0VIJv/SWbI3Yq/SCo5VtpStNSG7F/kdy5YP54PiIM4ALqKZnQViFqcTy6OzihPIhZX
         V5Y8SkKYThvqgo7c2kdWcWL6tyRuUjC75cem0oO7SMwHfTo9TVJCOjwrNqjJhs120Ppm
         RQIg==
X-Forwarded-Encrypted: i=1; AL+hErHC7G+y9ckrBA6PlgfQ8cWzqXSOPuXq6+X1LhyrbawIBDIrpDRMaTpTX838CbWwhwAf0NW4NDdSuQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGo+lrlOH4E+hL8M1Hd8R16tQt6rBmIKwykNfm69vDuibibKJ5e
	Akj0AmDXlmlqOd3xqFBpXCJFZf+zZ7EqfnDsK1CxQSiDE7P76fp9ZnaRjNs1S/qUpejXxogBkFy
	JJ2X077Bf2HyB6l7XtY7hc/zP8eWoeb2MbgzzfnKODo+4FJu3a80J0gWEx6gJ9g==
X-Gm-Gg: AZFdTZfRpqq9jkE9MaFNBIlVTyoC7aEvVkxsz31kcCOI6IMaIlDW1mRdrqurNw+iZSY
	c4m4R0meIfe/dPqWXjgolHODYUPepIkqvDn7AVDjkeGNihpOqvYLcxT8Obtynu8RyDSTtcmExlk
	TnhEq9SFqUAB21a0HDshgqhm+dl92fQsa60Oiqcc8KAQtoEHlNhukqw/lZ2WMSZKzbUltQMpDmR
	KpmroX5JLiptiu48qDME1GKYsiv/vMDvQsrMDGvX8oz7J918r0ZONiB5WHQoB6AOu2oc8wX7k4S
	gu7TUn9cE9fQ+5B9wRL3h8xhKLxR7eTCG1RSdl2T9YvtZ1Fin9kk8NRiFBBnos8ef5QGdbTjWlu
	bW4ThJrT9USR69ZkfiqbFmc4hjbkBAwJwT+p6+PM7031iXhtOgAKFVxZSV3VydrcIoyKituGM9w
	==
X-Received: by 2002:a17:90b:2f8c:b0:3b8:a704:782d with SMTP id 98e67ed59e1d1-3b8ba801ca2mr74585a91.34.1796931316958;
        Thu, 10 Dec 2026 11:35:16 -0800 (PST)
X-Received: by 2002:a17:90b:2f8c:b0:3b8:a704:782d with SMTP id 98e67ed59e1d1-3b8ba801ca2mr74562a91.34.1796931316463;
        Thu, 10 Dec 2026 11:35:16 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bbf3ad9dsm51785a91.1.2026.12.10.11.35.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:35:16 -0800 (PST)
Date: Thu, 10 Dec 2026 11:35:12 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Cc: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, reinette.chatre@intel.com,
        fenghuay@nvidia.com, arm-scmi@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, trilok.soni@oss.qualcomm.com,
        aiqun.yu@oss.qualcomm.com, yin.li@oss.qualcomm.com
Subject: Re: [RFC PATCH 4/4] arm_mpam: Add MPAM-Fb over SCMI transport
Message-ID: <20261210113512.000038bd@oss.qualcomm.com>
In-Reply-To: <20261210113420.128-5-huang.yiwei@oss.qualcomm.com>
References: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
	<20261210113420.128-5-huang.yiwei@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3NyBTYWx0ZWRfX8l3a6dBDTsit
 Mz1iRuUGCeLpnH6shxu9SJOT79j3zFZylp0hhZbcny9Des+wmz8WAI0KmBxUVSUQ9qIKNxZ3QUh
 y3ZwiacBovhtpXx8IApHYBSwD6//Z+jsn2wWoRNBt+uzlhCNPgtIUm2NzEs6DxerLxF3gGhd95l
 n5pbfZg+WkZGefRObUFOkBtQbpqcUJp8rPZ2Ccx1fdgMkSLiFr45lwZmoNn4w1zBe8scptBGGPi
 iLAZE/1DRVwJkeTl3MPDS6vhZLJS8MZskQsjZ/v9l919YvNRmYgbw418R84mRR5u4q71FChBnXH
 BYS8RZOp5cSkjRMoYdUwSuuct9kh7rlsco+9D6z1CIgA/t+aSP8Ygy4WDeFFOCciUM8epMVhhdh
 cLHp/CLYVsz+lS12WZWEIVtU9huvcxlvRp3N6DhpcKVDxsZx48RR+oSTvefxuESTqi4yGdsjJKv
 nul8+A9uzukX7hjX60Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3NyBTYWx0ZWRfX6Xs0rlh+IcAU
 97J7ySAWx78UffECIjT6mVMKhTeqkO9TC+irDmxeA/0e5u6pAii/5t//Cwgu8sXVL2yE4HGw4+c
 OPhETu4JSDmF4EuyrZU8xBpz7w4ai8E=
X-Proofpoint-ORIG-GUID: P9SULjD2TvwSOmvnaGd9n88H-3kTzmqa
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1afef5 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=70Y_GNq2Di-EjvuNyF0A:9 a=CjuIK1q_8ugA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: P9SULjD2TvwSOmvnaGd9n88H-3kTzmqa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100077

On Thu, 10 Dec 2026 19:34:19 +0800
Huang Yiwei <huang.yiwei@oss.qualcomm.com> wrote:

> Add support for MPAM-Fb MSCs whose registers are accessed through an
> SCMI MPAM protocol instance.
> 
> Register an SCMI driver for the MPAM protocol and associate an MSC's
> 'arm,mpam-fb' property with the matching SCMI instance. Defer MSC probing
> until that instance is available, and create a device link to order MSC
> removal before the SCMI device is removed.
> 
> Route register accesses for SCMI-backed MSCs through the SCMI protocol,
> while retaining the existing PCC path for ACPI-described MSCs. Errors
> are handled the same way as for PCC, by disabling MPAM.
> 
> As the MPAM driver is always built-in, MPAM-Fb over SCMI is only
> available when the SCMI core is built-in too.
> 
> Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Just a few trivial things inline.

> diff --git a/drivers/resctrl/mpam_fb.c b/drivers/resctrl/mpam_fb.c
> index 54834052cbde..b7aa64826077 100644
> --- a/drivers/resctrl/mpam_fb.c
> +++ b/drivers/resctrl/mpam_fb.c


> +
> +static int mpam_fb_send_request(struct mpam_msc *msc, u16 reg, u32 *result,
> +				int mpam_fb_command)
> +{
> +	if (msc->iface == MPAM_IFACE_SCMI)

I'd do this as a switch. Maybe we will get more transports in future
and in general there is nothing special about SCMI vs PCC to have
one out of line and one inline.

> +		return mpam_fb_scmi_send_request(msc, reg, result,
> +						 mpam_fb_command);
> +
> +	return mpam_fb_pcc_send_request(msc, msc->fb_id, reg, result,
> +					mpam_fb_command);
> +}
> +
>  int mpam_fb_send_read_request(struct mpam_msc *msc, u16 reg, u32 *result)
>  {
> -	return mpam_fb_send_request(msc, msc->fb_id, reg, result,
> -				    MPAM_MSC_READ_CMD);
> +	return mpam_fb_send_request(msc, reg, result, MPAM_MSC_READ_CMD);
>  }
>  
>  int mpam_fb_send_write_request(struct mpam_msc *msc, u16 reg, u32 value)
>  {
> -	return mpam_fb_send_request(msc, msc->fb_id, reg, &value,
> -				    MPAM_MSC_WRITE_CMD);
> +	return mpam_fb_send_request(msc, reg, &value, MPAM_MSC_WRITE_CMD);
>  }
>  
>  /* We only support MPAM-Fb protocol version 1.x */
> @@ -227,8 +356,8 @@ int mpam_fb_check_protocol_version(struct mpam_msc *msc)
>  	u32 version;
>  	int ret;
>  
> -	ret = mpam_fb_send_request(msc, 0, 0, &version,
> -				   MPAM_PROTOCOL_VERSION_CMD);
> +	ret = mpam_fb_pcc_send_request(msc, 0, 0, &version,
> +				       MPAM_PROTOCOL_VERSION_CMD);

Please break out renames and potentially intrdocution of wrappers as
a precursor patch so we have less noise in here.

>  	if (ret)
>  		return ret;
>  

