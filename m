Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192300;
	b=ESKYEv7tFKbLwohL0/Tn+anLDxskwpwl3uauOzVaVyGpTInC+XAFWDtKAKfy9BQhngtk
	 1nW27TTcgWYIyu4Dd1sxsZ6fF+Pc+DNpERdrlxPpcpKjtxR2YtRScnCL8J5+tIPTVSJ5C
	 Ljuon3GF4DA+WrJGmjsMo3pNOIhGhXbKX/KodNMvgZh2KJbOAHB0L7miWyWaTtWky0Fu7
	 Y0HbbokCxpTs2V1rt0Eik7TsVsE237xGDJaYaFuGJfkSLNhsLRtK2UJ1I5ycdIOzUYmVn
	 VELCB661NUQNLjTKhu3Ph1k8lRHP5txJgCAOOjFujk8HvMEocODZBnM8jCTxIogb1IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192300;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+O68hRsUbKvaKqaGE5NaIzsnBT+JUQy0bGbpTl0BwI4=;
	b=LJA7H7cYXCaMFEB7RyLsS1PmcjXzitjq3Y14Ujz9RicqEjKbhNrs9/e3lnn1C5RFoaPP
	 H8VerCvGHKtsCmv/uV6aY+J2oUeDxrGFo4RL+9khrxhszOgJLDoCPR9luopbpge9VqhN8
	 hcsEsFNkpiTc1tdZZIsEfFTW6rr7V5f7JUKKjNgsQNNt9pOm0mMTS7ffl9cV+axAj5Lhi
	 7AK5k+ejS0D3oXHZ7/s42rXsG/HeKG68kIhnYz2cDgMM1z6yWvGAM+qRNMksPcLvbPIDd
	 KMOkT2kj7WgxWjIL+7tXMtmi5Ugtv9V6GZuDDSjV6ReN233PHHc6I29fpf4VYwQOOMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=agQz7Gzj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XLhXz2Bz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E05BC606A31A
	for <arm-scmi@vger.kernel.org>; Fri, 25 Dec 2026 09:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E05BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=agQz7Gzj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XLhXz2Bz
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP863Co2015815
	for <arm-scmi@vger.kernel.org>; Fri, 25 Dec 2026 09:51:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=+O68hRsUbKv
	aKqaGE5NaIzsnBT+JUQy0bGbpTl0BwI4=; b=agQz7Gzj87NfV3hAo6SZtu1oc7j
	b+Vws4reFMULa+bhlTOO+w8l4v1EFa+7V3DuiM9PHdaN2JMkbF6iOaS3zQzWzgx8
	eAJNVylse1yS/G75PQG16kxUCInOlaczoi7vrIPl9xSNkHZaF6lycVU9hdGT4vcB
	ptucbMc9nk5c5QVGLqoNkgZz1yCK7pSh1kke5Lk5ldNTI7crxcBuO6PoSl6Y3TMx
	iOgMbGTegZPwxEpjKfVG9f9vHX6RhMZQCFXClYwE7Jyd4TWdY6E8sZXFAGUEtbJc
	j0y+HLIXETbt+kaaFKmHVBbsmyRb6hOqBa8saR1p4aEIjsjB2/UIy05YPSQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js992sn65-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <arm-scmi@vger.kernel.org>; Fri, 25 Dec 2026 09:51:38 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bb813188f1so3232795a91.3
        for <arm-scmi@vger.kernel.org>; Fri, 25 Dec 2026 01:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798192298; x=1798797098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+O68hRsUbKvaKqaGE5NaIzsnBT+JUQy0bGbpTl0BwI4=;
        b=XLhXz2BzbJQEFEX8gaOu1l7TCD/aOCBZYobZdg6agz85RcCqMP6bguOFIviMy2Ph96
         I1m/BL+dOuT6/z+r3XiUrm6EkTKzjxcrubA+tkGX83jQWSiQuV92zW+cXY+wZsF9ep/r
         Zi2LYO2objZlVglNlWPVsLZlFikls3meITjnAjnSLjVMI3GBhpLbYE9PrXSUr8hmMauW
         zgal3rnSou7ffs+E55PC0Ul/9vl43LoDg6v1Tc1vK5yrO+tdsJ0Z0WKrPWd8H/dEtks5
         jgN2FTAoLmqg1MyyAx/33SzhJgnoTZNGVFvVWVVPigZ4psKIcuqT1nDadKkAeLRhxxkO
         HLww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798192298; x=1798797098;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+O68hRsUbKvaKqaGE5NaIzsnBT+JUQy0bGbpTl0BwI4=;
        b=b4UHEGEfn9trAeN79Gf2uu/Js/gIC1R/75RtOxnm0XqnXdxvXPtYzjmlDnoSAqF1hy
         ag/OuglzIk3ACL+tiEKW5peIJoJuIGLnNINzsXjy6V7toSFjGStLcKeIIjooPH3sBHqq
         RCjiGu7+ntFz7tLREeoDW72k9lcHbZSYrkofowsZZci7GAyP+cMp27T4nQWbUufNqc/A
         9cgiEsJiYJZF/NF0hHFWfA0sm62r+dt4hNPuaOSbrZ1FaLpbxy0jTJpye9eL2yw8X9Cj
         uWoZ+r3XLSuFR1lKHDCG2k9tTvPsqoPFLjFb3mXcx12Si718k7pMsqktf6fkfHk5PwOg
         goWA==
X-Forwarded-Encrypted: i=1; AL+hErHaMncTikV3i1amvlhu1h+WdC35oZBShtedBBB6YIPrZdjMte4QwHfbfJ336wQJP9uxwPU+VMlldw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF0VYVpChr6cu71OGcPgr2p/0n/Yy+1W4SOxkew2ma30bYaZzLy
	0hcTSRnVey3KarvE7YFfwbD1PoCgjG6CVasxOWG18GLfeL1NTGGA3wwSAQATyWLyMIEk4RFeL7D
	3MJTOwRWK2MxLcc/vW4jv6bZ0kuXZlRRpEQvuBJTFj99oP1hqbA7b7/0nJyf8bUdEHvyRmw==
X-Gm-Gg: AZFdTZfM2XK/nsqG9PvJdAZC9BRr6VRmYj7UTBJP+UvAfBMU11fN63Px06PjX57AdAU
	7+sgoARiXS6cMAfmLSLe5aAPudWZZil/Fiv7KZg2peKTFiHGuQJO2KF5cWiB1V6UtkXBvPUfORe
	IBKKkbQ8c60q8sWkuCWKDtt91ZeRJcQxr4IZ2dXmJnqDKJzceQyKy0AdV0OmGilpwfbR+o+I3Zi
	XHeBVarSzuU6U74wVxX/NRKH21lbDoKNTU6BvZgN8Vk2l34C1mU8MmhAjPNMQrfQ2XvPJUMKmKg
	LbMmQw02ttsH5P+rHQ8ZyxUTJneTRVRPmipAAht/IsfrNGwKs14dr0tfb4WhYSy9soikTNuwupa
	+Y3eFNCaeLY8RRQCVokRelZgQWhlz7ocdPpFFG4JHmfCoM68M3/5Ph03xW3sa2UEQIDZH3O4x+c
	nqRpI=
X-Received: by 2002:a17:90a:928b:b0:3ac:7c52:faeb with SMTP id 98e67ed59e1d1-3bbbb4961a3mr7770254a91.41.1798192298094;
        Fri, 25 Dec 2026 01:51:38 -0800 (PST)
X-Received: by 2002:a17:90a:928b:b0:3ac:7c52:faeb with SMTP id 98e67ed59e1d1-3bbbb4961a3mr7770235a91.41.1798192297561;
        Fri, 25 Dec 2026 01:51:37 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb79f00fd9sm27132166a91.14.2026.12.25.01.51.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:51:37 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: MyungJoo Ham <myungjoo.ham@samsung.com>,
        Kyungmin Park <kyungmin.park@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>
Cc: Pragnesh Papaniya <pragnesh.papaniya@oss.qualcomm.com>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        arm-scmi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH RFC] PM / devfreq: Do not clamp the frequency tracked from a remote agent
Date: Fri, 25 Dec 2026 17:51:28 +0800
Message-ID: <20261225095128.1699028-1-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260724-rfc_v8_scmi_memlat-v1-5-cb732bcff1f4@oss.qualcomm.com>
References: <20260724-rfc_v8_scmi_memlat-v1-5-cb732bcff1f4@oss.qualcomm.com>
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: ikD_ewLKq7rne2SgAXslJeQwFNzmm50Z
X-Authority-Analysis: v=2.4 cv=cdtHPXDM c=1 sm=1 tr=0 ts=6b2e3caa cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=rEzo1wGqDONahLXpTZsA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzOSBTYWx0ZWRfX0vbNZvt9wOUc
 /14WMCAojJZg0AfHtfz4f9MwuCXErMHaCYeA14kE+FvKRtvPp8yAGPkvMsnDXHAVdHyHAguKi8s
 79tX4kF+SHGrel1+TyWnIqj1A4907L8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzOSBTYWx0ZWRfX6vfYWgp8Mxfr
 i/dfkX8FdOkmnf0rMKqN9kKqhsYwXZR798JByi46N6ZB2TGP9sbVf4ll6JqsYjC5Dpm4u1+9Kdc
 qFEud3vCQ0EN6YLLEnnNFxSYibEZgEuUNx9kp0JrddWlGVZo22bDkL0fyfyosiq1qHMvw30ZLsg
 n080jX5dRhMBRX+ywmbmffEhh5C9M6QCOVW3YVzt6kNUfUbBbnJuwUndNXIE60DXzY8YvRk/JmS
 Qr8JhPTHNTgK6LR/FJptJ7smV2z7O2P52nv+K67ZwvCcLQJ1FTMQXX4wNc8LBAzbBek7wJhNvln
 q7jPfz/Zrq4JP18nKiyLyHnEMihKVJ1JWhCEg22+fJZkfZiFmKF2ZF70IPXg7ApnJ8iM1Q3so+D
 ftAUIUPfPl4tMNRmeM4FUHPxjp3dLdZcIohEnZ5X1NkB8CH8GSwe/OWRvGJahEF5eNk1I8spc2Q
 iXP3cRA+oMwWys5auwA==
X-Proofpoint-GUID: ikD_ewLKq7rne2SgAXslJeQwFNzmm50Z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250039

For a TRACK_REMOTE governor, ->get_target_freq() returns the frequency
the remote agent (e.g. firmware) runs the device at.
devfreq_update_target() still clamps it to the PM QoS min_freq/max_freq,
and devfreq_set_target() then records the result without any ->target()
to round it to an OPP.

As soon as a user limit is not an OPP, or the remote agent does not
honour the limits, the recorded value is a frequency the device never ran
at, often one that is not in freq_table: trans_stat cannot account it and
"Couldn't update frequency transition information" is logged over and
over, and the transition notifiers and the trace event see it too.

On Hamoa (x1e80100) with the QCOM SCMI memlat driver, a min_freq of
2414000000 on ddr (between the 2092 and 2736 MHz OPPs) logs this 22
times in about 2 s.

Record what the remote agent reports, unclamped. Enforcing the limits is
up to the remote agent, i.e. up to the driver to forward them. A limit
that the driver does not forward now shows up as not applied in cur_freq
and trans_stat, instead of being reported as applied.

Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---

Notes:
    On top of v8, patch 05/10. This is the issue sashiko-bot raised as
    "Severity: High" on 05/10 and 06/10 (the clamped, unrounded frequency
    reaching devfreq_update_status()).
    
    It complements "PM / devfreq: qcom-memlat: Forward the min/max frequency
    limits to CPUCP", sent as a reply to 07/10: that one makes CPUCP enforce
    the limits, on OPPs, so the tracked frequency stays within them; this
    one keeps devfreq from recording a frequency the device never ran at,
    in the window before CPUCP applies a new limit or when a driver does not
    forward limits at all.
    
    Tested on a Hamoa IoT EVK (x1e80100), next-20260723 with v8 01-10: the
    ddr case above logs 22 times in about 2 s with v8 alone, 0 times on ddr
    and llcc with this patch and the memlat one, and trans_stat then marks
    the frequency cur_freq reads (20 of 20 reads with a 4224 MHz floor).

 drivers/devfreq/devfreq.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/devfreq/devfreq.c b/drivers/devfreq/devfreq.c
index 71c6ced9e4e1..a8fecc31707f 100644
--- a/drivers/devfreq/devfreq.c
+++ b/drivers/devfreq/devfreq.c
@@ -433,6 +433,17 @@ int devfreq_update_target(struct devfreq *devfreq, unsigned long freq)
 	err = devfreq->governor->get_target_freq(devfreq, &freq);
 	if (err)
 		return err;
+
+	/*
+	 * A TRACK_REMOTE governor reports the frequency the remote agent runs
+	 * at: a measurement, not a request, and no ->target() rounds it to an
+	 * OPP afterwards. Clamping it to min_freq/max_freq would record a
+	 * frequency the device never ran at, and one that may not be in
+	 * freq_table. Enforcing the limits is up to the remote agent.
+	 */
+	if (IS_SUPPORTED_FLAG(devfreq->governor->flags, TRACK_REMOTE))
+		return devfreq_set_target(devfreq, freq, flags);
+
 	devfreq_get_freq_range(devfreq, &min_freq, &max_freq);
 
 	if (freq < min_freq) {
-- 
2.43.0

