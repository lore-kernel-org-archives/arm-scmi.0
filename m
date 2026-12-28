Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444312;
	b=S9QThDokEvJ/x9VVlOec8gVeocu3Uq4TYoSTGNozjH4O0if4PisFM0uxbNJG48s45/g/
	 cgbOvTXBaZzgIchCIaD5JpPHxDZ8Rbc2eJrPll0Ijix2abL6Dj3/OaWI5XOGnsRmMh9E/
	 H7ZKq81HVhM2BcqXEmr5cn8ZuMzy62Lar79gYsSfHVNSsURIxLFxapk7P6AwFA1dj45Px
	 8p3cbGSKwZzluos/4svyyaV3tXcy0n8NLH0eWxgwEuCqEx0OsPwt3S+0B9R11y/zn3y7+
	 vrQA//+muUWkqiB3PEKoQ6iaZ4A0tcPt59GgqrMzovZwhoQIhryYMAQ7iIc5We95sHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LptXrACdB4xzdPsCm606qsreSaYWVLUP9SD6h5c0SPo=;
	b=pmTOuGjRnDsOwUEMGe0fUMV2KHVDsCi/XifqokTJS491XGAS/bxdBXLfm+sC+jSrZVss
	 ow/e3QXEq5/SiVcUDmBxKW/YS4WVa2ZKSPff439CpkWIdqXKTxlSNYtPuADK/fLarK0P5
	 cQRAG/+bOmCiJZmDakBMFDJ94Y1E49wThcX7+a/otVjz8t6cjK+llRPr/X4w0B45aSYWI
	 e+62oRdMMezASS5z4RYSUK8erEcvFBE/9t0FrEf1Z9n/4blxqoEw/1Lozhg0o3Ewnm7Zp
	 FeJpfc7kBquVz/9zBssFObdsysUZWTs4p/265HGMkF6Ftcv2S7iB9UrvYKKTkmggfRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aXkfQ0Sq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D4wXZqtk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E082606A682
	for <arm-scmi@vger.kernel.org>; Mon, 28 Dec 2026 07:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E082606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aXkfQ0Sq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D4wXZqtk
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pXKx3243236
	for <arm-scmi@vger.kernel.org>; Mon, 28 Dec 2026 07:51:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=LptXrACdB4x
	zdPsCm606qsreSaYWVLUP9SD6h5c0SPo=; b=aXkfQ0Sqfd/k1ykqv+QfaaMoZru
	2/V+EvadIMSeIq5NnZs0hE25z9mSUE+W/gM0N2TeWqPi7CWtl6is8/Yhk56U5xbD
	lRWlpoDNmK4170vuG6+eFli/tuFgdJiTo0GiJhnuPnCSErOHMMzqhk+sFWYBiY2d
	5A/Gdc8385wgVPMxpkPoeI9g6WMd61zTGK4LGMahlp/5hWvAw1KIuEaTsRMfGzUK
	uwJ38Do1vrmYeycd3nOApEClQ5aKbhKg+gfTb2aPdYO4H2q14/zfeBZSWKEJ/fKs
	Ln1N3DzseuQrbW0bTDz3eRj4RXfjFImmRqCEU1387/Qda8rcXvGmqOeNomg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrmhub-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <arm-scmi@vger.kernel.org>; Mon, 28 Dec 2026 07:51:51 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bb8581b2f8so4267403a91.0
        for <arm-scmi@vger.kernel.org>; Sun, 27 Dec 2026 23:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798444311; x=1799049111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LptXrACdB4xzdPsCm606qsreSaYWVLUP9SD6h5c0SPo=;
        b=D4wXZqtkpG/ySi8Rhh3QVPCTtdejbs9Hmn9yLz4Jp46ZSSgy4jDD+u2irYS/3hm5R3
         /6J3NiIB6x4BlxBIyrE7H3pNywaCUR/4j21BZToL6OFs5WX8Ed2KkvnCIqhjQm8kMwsj
         Dw9kGKF7iPToIzFpJ/EHv/tXoDeKBG8hZAlUAMk9N3Ea0mh9HQf2tSTZWtLuYLjyQEHA
         h76tqTEZPLDvpwABd3gSfLp+uCE6ovSiD2CGxMFsy9WVVlyad+h5qpE7cfDRLG/IXndN
         05d/9YgfgFI/UiISXABy4D50oT1AWKEL74vfzwD8J0bpNdI75Pa9rRbhOhcPLPxMYP96
         mkWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798444311; x=1799049111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LptXrACdB4xzdPsCm606qsreSaYWVLUP9SD6h5c0SPo=;
        b=PAB3JzktNd6o3FIeP+oQRp6ntBvWW3GAeO8lIgMsbWHolJQIE8WZJ/C5A8SNVKL6iF
         DhBFw+jglOxIev/+c487sLq4x5UI6SwN8t/ak7jZ6lFqXezTDJEUXfXJw+vX5a8jgxso
         APyMHtkJ3sXVFRxDPft6As1aLo7WC8298kASUVxVomrnCRrrEMQbAxxZGBF2L1MzVtC5
         w3b0LSGuOZ2FZIGWIus+0v3fddqDFu+YDk7BdWCel0/kVD3IJYRJSZtFJfwsfKXabtMD
         2J8pgMgMreaHo+Wh9nZN9GEjqCdfaY33o/9OlzfFHElBOaOQLmkAqz4xRcH7HKVg9fbg
         NMVw==
X-Gm-Message-State: AB4q+uGH5hWf05ZtCD0wLr5CNXoyVOlWFA+nc1LorJDFgSdpirhSDMXo
	HtsURwUy0Kg1cHONVJIN5RzTCE8kBiBvjY1PR3LeHol4Vq/MzGLKWyK1CIyR3xQvcrweunxQGoM
	9y39jphGMhfFRllfBHDwWybjENYhA5QVgCb3Vhvb1LfMx2T9Mz0nuEmSPJ/0wBK2KxK6jOQ==
X-Gm-Gg: AZFdTZeSc8iBw5jaL+kvwskChxtmoobdqLgFb732sBsU3l9muoaiiYERpIn1E0LdGdJ
	OO3n633gOC80jZ5L6vJjZsjubDXaREdn6Rs20Ewi8Y+LgWiwkOpZhMsKySPVQ3ECJ5D6ehBhqkN
	wcmLs2L1wxdArgnPQEg7lqWggHa1DjNntaxjRkrLzIsPtI4bLiXOPhlKZGSKYgqNbz7Wm5PEBny
	6Ta+4oDlz0mI3aSXRc/txqXEy2v5sXnNZ7jZlUh5V4oupBhzNAapLbChYCgEXV3XEurm9Vx0HiX
	sGwFEcBdYgv2vHkKixaIV4r0wpKyYGtSLw/YdFdh0pRAEGUFoqGyYbn7Ym72mFG/Y1KcIqCikFF
	2fa9eWkgd5hQrBRjWiT0GYEFAMpDywOZL1LdsDVlPn2VgzW+M5j8yyxUGiC59QUv7QbIhs9c2jo
	0MUX4=
X-Received: by 2002:a17:90b:442c:b0:3b9:c876:eb2a with SMTP id 98e67ed59e1d1-3bbbb4b918amr10369052a91.23.1798444310857;
        Sun, 27 Dec 2026 23:51:50 -0800 (PST)
X-Received: by 2002:a17:90b:442c:b0:3b9:c876:eb2a with SMTP id 98e67ed59e1d1-3bbbb4b918amr10369031a91.23.1798444310289;
        Sun, 27 Dec 2026 23:51:50 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm45426172a91.10.2026.12.27.23.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:51:49 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        bigeasy@linutronix.de, rostedt@goodmis.org, clrkwllms@kernel.org,
        jenswi@kernel.org, sumit.garg@oss.qualcomm.com,
        justin.chen@broadcom.com, tingwei.zhang@oss.qualcomm.com,
        jie.gan@oss.qualcomm.com
Subject: [PATCH v2 4/4] firmware: arm: scmi: smc: Use scmi_chan_lock for shmem_lock
Date: Mon, 28 Dec 2026 15:51:16 +0800
Message-ID: <20261228075119.171128-5-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>
References: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b321517 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=YccdeCJnp0bmUSdYwnAA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: R4390HGG8kXz80RR3I3oBpSoJn6aw7ca
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfX9eWkOVKX9DGt
 CZcMLd8OWuxUf7AjUT1ACxXWe4ygwwcEUBTC4M2p5VU6TqAol/L021B7CpWrhMFHLrZIdS56Z/M
 he512MN6tlglwRhhuqOrXrdkbrSbZwU=
X-Proofpoint-ORIG-GUID: R4390HGG8kXz80RR3I3oBpSoJn6aw7ca
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfXwX4VWWxLtM+W
 dtb7dFQIVZG+WVvCHeeXR+4t/dXNj3j3tvWN3QLmgGFWg1B3NyCb30OEAzv9kJuqcFXcNayZgfw
 /V7ex4uGiM6QaspVAYQvOrwHIzc7h0aqU+/7KUTo6wVl8P4jNYwufTgos2lm8k0GxnwR2ABBLm6
 Ocy1zP+lG9GJH3iSUEI75H9lbLVvgFkskFoTAYaAR5E46ody72zjOP0X5CuWiwsFDm3bDEy2kCe
 AjqJfb0yK1xXkAcpT4tRIo0a1xboiF4q9F8n8ZvFFbsXrVzViXjA82/P9tFZ6Qs++lWagFJIA5G
 RKtMLkihSIIWW/vAY6uNvUUqNXJxWMbcxI4mTEAb2P3Bx/ANYWyWlBB+N+Ijc/YDOg6QliYTjqC
 /GM4UXaXgjmRmZWo5N6MVp7afq2n5vp8P0mUdJ5ZJ/Han5ldtsiYVQqtk88St0s78/ACYV8btYs
 SqkYReOaY8oisv4QTPw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280030

When the SMC transport is not built for atomic mode, shmem_lock is taken
in smc_send_message() and released in smc_mark_txdone(). SCMI Raw mode
calls .mark_txdone() from its deferred worker, scmi_xfer_raw_worker(),
so the mutex is released by a task that does not own it. On PREEMPT_RT
a second Raw message written by the same task before the worker has
released the lock then blocks on that rtmutex for good, as shown for the
mailbox transport earlier in this series.

The lock cannot be dropped earlier: the reply has not been read from
the shared memory when .send_message() returns. In Raw mode it is read
by that same worker when completion is signalled by the return of the
SMC/HVC call, or by the a2p interrupt handler when that optional
interrupt is used.

Fix this by using struct scmi_chan_lock for shmem_lock, as done for the
mailbox transport. The atomic mode, which uses the inflight flag, is not
affected.

Found by code inspection; not tested on SMC hardware.

Fixes: 3c3d818a9317 ("firmware: arm_scmi: Add core raw transmission support")
Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---
 drivers/firmware/arm/scmi/transports/smc.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/firmware/arm/scmi/transports/smc.c b/drivers/firmware/arm/scmi/transports/smc.c
index d8cc87e77738..0c0319fd4d20 100644
--- a/drivers/firmware/arm/scmi/transports/smc.c
+++ b/drivers/firmware/arm/scmi/transports/smc.c
@@ -63,7 +63,7 @@ struct scmi_smc {
 	struct scmi_shared_mem __iomem *shmem;
 	struct scmi_shmem_io_ops *io_ops;
 	/* Protect access to shmem area */
-	struct mutex shmem_lock;
+	struct scmi_chan_lock shmem_lock;
 #define INFLIGHT_NONE	MSG_TOKEN_MAX
 	atomic_t inflight;
 	unsigned long func_id;
@@ -105,7 +105,7 @@ static inline void smc_channel_lock_init(struct scmi_smc *scmi_info)
 	if (IS_ENABLED(CONFIG_ARM_SCMI_TRANSPORT_SMC_ATOMIC_ENABLE))
 		atomic_set(&scmi_info->inflight, INFLIGHT_NONE);
 	else
-		mutex_init(&scmi_info->shmem_lock);
+		scmi_chan_lock_init(&scmi_info->shmem_lock);
 }
 
 static bool smc_xfer_inflight(struct scmi_xfer *xfer, atomic_t *inflight)
@@ -124,7 +124,7 @@ smc_channel_lock_acquire(struct scmi_smc *scmi_info,
 	if (IS_ENABLED(CONFIG_ARM_SCMI_TRANSPORT_SMC_ATOMIC_ENABLE))
 		spin_until_cond(smc_xfer_inflight(xfer, &scmi_info->inflight));
 	else
-		mutex_lock(&scmi_info->shmem_lock);
+		scmi_chan_lock(&scmi_info->shmem_lock);
 }
 
 static inline void smc_channel_lock_release(struct scmi_smc *scmi_info)
@@ -132,7 +132,7 @@ static inline void smc_channel_lock_release(struct scmi_smc *scmi_info)
 	if (IS_ENABLED(CONFIG_ARM_SCMI_TRANSPORT_SMC_ATOMIC_ENABLE))
 		atomic_set(&scmi_info->inflight, INFLIGHT_NONE);
 	else
-		mutex_unlock(&scmi_info->shmem_lock);
+		scmi_chan_unlock(&scmi_info->shmem_lock);
 }
 
 static int smc_chan_setup(struct scmi_chan_info *cinfo, struct device *dev,
-- 
2.43.0

