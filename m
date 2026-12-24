Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107341;
	b=Zi826EeC8wP1PYNW01cptq3WlNFkjTfle3WDdNeofgAKi4wGFzXYZCLlwYrq1ps/CIkK
	 RujrRAmsZwqrhxKPHKLZbEQzqx0zRQLqg0U+aoF56lUbhjOHfOunnOZeyGbWYEeMno8aX
	 2s94U4O5EL793+gG3WFkJXxrafLbKyrZc8r0Eb6fIrCQ/P1EFdq4RqGDnWOTUsrV12sv/
	 oGnE2JkfyDERsQiZQglK6+4rp3Ql3AFKiwey7vEZRWPkLAZDsP4/V45+WjpLR3HAP/LXW
	 wZJ4DB2MEd0a7cPxrESeP/N7oys2O1jK1BJ0evUS+PDTCChtQp/amSVJT+m12Txcirw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107341;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7b+5DAw35Ke8owTITZST+8g2SwzPIXgkEwq0YT4Jl28=;
	b=J0GQw9DdzsgDNP688e8yGNXA6GCn//nr7k7EK7h7t4tz3CcbOrWJDvuJWJi5zrHTvm7U
	 pfQSgS2C9GxRvAM8qh7IFz5Vu5oPpZg5j884hGDS6anMuIcvWo4nz9V6Z3QVfT6gr1ZKK
	 a9geMqHFAOlASK8hkZqp04tQQvVdcE1lN+LX37jck9zrBqbfTy/l+ttT5MrCEKxcGX9t+
	 E+x6lmTNHntjiXdf7n+zlaMdMY1oK1R3wPYGtfNG5d/FtEkI5d7lrdFhDFjVM4tISKP5z
	 dPz9ApPuuSpfpovYFDAn75rsFw/bFxBmkKc0jvIijENgaScsxkO1nV9s9I0YOKv67xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="po/Ttlo+";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WqbgFRQE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42ACE606A31F
	for <arm-scmi@vger.kernel.org>; Thu, 24 Dec 2026 10:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42ACE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=po/Ttlo+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WqbgFRQE
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93WxZ007742
	for <arm-scmi@vger.kernel.org>; Thu, 24 Dec 2026 10:15:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=7b+5DAw35Ke
	8owTITZST+8g2SwzPIXgkEwq0YT4Jl28=; b=po/Ttlo+dRRO1ijd/rf/PsiO/FU
	vrVE/sVU5aVcmvOc2915TPFAz1jLF86lnqnUvOkIvl3n+JyUTlj785Bbc912KT9Y
	nFIV46OmO6owpG2Px8SY5wrvH8H0L5VUvazd0s3CNqIcLNo2XIDrVnZjEdfsAwoS
	5505a7TSu5F57c9+R7pCm2wMJR/4xWc2MzE8uZB/QzcbUe3Gx0EhZwMvMGH0lFaz
	6eB1vtiJn1pwvRkzk7z76ORNPoYLdb9VcpKq6SXd1AaJABLAqjLjvrbco6SmkmX8
	20dKRCy/6G4l9pNCxx+hYtyr1Wzz1daQQJvoOb9vrn1Qls5zvEpou1xpH7Q==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbcudhj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <arm-scmi@vger.kernel.org>; Thu, 24 Dec 2026 10:15:39 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f7720c6979so36089915ad.3
        for <arm-scmi@vger.kernel.org>; Thu, 24 Dec 2026 02:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798107338; x=1798712138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7b+5DAw35Ke8owTITZST+8g2SwzPIXgkEwq0YT4Jl28=;
        b=WqbgFRQEs7HGtJ3n/N5hvwOyM9TY6k9/yO+gRQ3QkOD+6MCptM+UsY8b6eRGu0TGMb
         IOf8/NdXjR/HkYBnEyMedSN5vrKR13bhZa5oltdf4H5vnhNhloEzaZHx+wR+Bd3EuAT6
         c+BwBuQVfVe8rh6Lk48ns0ppNz+oycTyujXid6nnc+9/YTLzK+CybtANHAzC9C5yEScB
         b1YeDlI2WprRLtnphirSEMqiCj8DzieCkb/fKLz2QwhjIve/JVTDp3hxR9klbB10//cm
         sXg8tzxLE1GGZ+vDmFz03e0oWCe4PveLSIQVGHgRQRnaYRS67TmLWqK0GCRYMZKauB7Z
         qDtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107338; x=1798712138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7b+5DAw35Ke8owTITZST+8g2SwzPIXgkEwq0YT4Jl28=;
        b=YtNjfN/ln9Coa7JFVxKsPMb8ZTw8heym8BeOZYgvMDWQ2IgE3lHUZqsUpBngJPQ0kk
         JHXizk64cSMbU5C8A8q09NILI6dUOOtIbZxlJvQjDHtBVnHnSKGhz/xEUnbNH4fYsNZJ
         0cgS2ke/xN4MXlIhJyO3U1/iADQh06KVrBdkSRwdor8JZaVrXLAucPNUUgm0sLvDFZmf
         i3u1Oaj4d2lCDJsJ7gigZPGG/W5PWvHTH5bLrR7F1tnnf/77A0SelYncBQkCqrElFnjl
         84nXGchM2u1v8HKlVRC6yzPmK8uwjFEXWClVAO/aGyz8jwG6OsapUFhwXOna9xpQF/BH
         wnZg==
X-Gm-Message-State: AB4q+uGbsJuY63DvEtQY5PdWOEagYFNvns1jDp7KkNPT2NZlidw7IYMc
	4QuuQeZvwNM0Yqlk/8pd3uoLkJl/2Im10M7ayRAvp/gSKPxqCXR+5KYDwCNgUy3DsBawc7mveAZ
	CMEfqSJW7V0ddymbUWCY1fpFParrKK2lUXEIP1e4pcOsRtOng76EQJjNlpHwmEQ==
X-Gm-Gg: AZFdTZdQ7EEeNKrQfbfQwkvlk6zTJWcK9Ig1kbVxFSQDBNojJENVYlG+WwARe71FXmW
	PYia9rGvosETBmRpC1aXzCR61LPmi6BBw4ZrhusMy/YaviBgvqFYihJUqs36nlIdt7pzBybJ2lj
	qMKu1pOMBo41X9HFlYekvLTI++KEgqvVaYn9Cm3qcDYvD4OduWSFzKDA6hwyADk7wFHqmC+JDpE
	ChUKVgAixYoXGHmID8mE1geUsYj3iqhUTr88nLEDlFZSLyc7IlMu7dOiNClGxS5nHdqnlBrHQS8
	3piN3o+2Q2OnTEntH3wZut7PJbtKswU31tdrgFKZSjex4KkekggFVN5rSvv0SrKZsjxjIUMN2hN
	OffKuSvzqQGZTZYSHygycy4DR07VLgK7eyXy9i34KvD5N2311UohUagcOkEM3Vpuc/Bc5NHX3ap
	Uk1t4=
X-Received: by 2002:a17:903:181:b0:2ee:1fab:158f with SMTP id d9443c01a7336-2f772149c1emr77110495ad.43.1798107338111;
        Thu, 24 Dec 2026 02:15:38 -0800 (PST)
X-Received: by 2002:a17:903:181:b0:2ee:1fab:158f with SMTP id d9443c01a7336-2f772149c1emr77110205ad.43.1798107337635;
        Thu, 24 Dec 2026 02:15:37 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0f80c0asm105993755ad.49.2026.12.24.02.15.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:15:37 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, bigeasy@linutronix.de,
        rostedt@goodmis.org, clrkwllms@kernel.org, jenswi@kernel.org,
        sumit.garg@oss.qualcomm.com, justin.chen@broadcom.com,
        tingwei.zhang@oss.qualcomm.com, jie.gan@oss.qualcomm.com,
        linux-kernel@vger.kernel.org
Subject: [RFC PATCH 3/3] firmware: arm: scmi: smc: Use a semaphore for shmem_lock
Date: Thu, 24 Dec 2026 18:15:08 +0800
Message-ID: <20261224101510.787235-4-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224101510.787235-1-xin.liu@oss.qualcomm.com>
References: <20261224101510.787235-1-xin.liu@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfXzvbjMm3J2qOY
 R5LmBYxTP2QgFa6h37XVFCtOzYJaKcMPSCTERG9a9Ve5qBI8lFliDz5/TglWiXz4RBGOGQF4kfs
 wViT21dZS/n+A8wUmvnA4UlGXb0FiPo=
X-Proofpoint-ORIG-GUID: EGb5GnJzj_7vGOWRjscmjSM-ObF58d_y
X-Proofpoint-GUID: EGb5GnJzj_7vGOWRjscmjSM-ObF58d_y
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2cf0cb cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=qAnhzKNIWrbGaMYBKhMA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfXyBRTKPQRrgME
 r0Ecjh8NGBCO+AlD/lyAj8Y4dusZVHnMrierU37qkYaxJTuR+uiNY+jKwiz2v4hfszh8elBJDQK
 OM6/eEB8CvitiFV4qyAGz9K0maX3MUmGsR3KS2u+5scLbXYBSRf+MKALUWdS8eEzP7Epy3phV3o
 F34jQZhm4jh7vcmYV12DY8urvPwM7/bmXWK9ng27dgArQwMlLg0phM9HVyx5QL9OLiMHHMmSIYp
 3zk8x62U00yXYj9ybWlBaX2fcRcxajMEaqaNAw4AtKFootp1vNCGUsjPXCS7+iXvzFf7NufHB1n
 gvPAyaM6XsSGSOBLcqbrNwxZzetEak9I18FRPpsSXEc1oy04lFRYWVrdYYVIW3ThOu3XtczWrVq
 f/Y5cqg6vJUkuPil8Et9Ohx4Du5biu4TlKCrXER64zH8o2x/XHuXkKbP2j8VEjtNDJrCPK3bh5I
 zb8ePZJVcYtT4xFbLkg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240040

When the SMC transport is not built for atomic mode, shmem_lock is taken
in smc_send_message() and released in smc_mark_txdone(). SCMI Raw mode
calls .mark_txdone() from its deferred worker, scmi_xfer_raw_worker(),
so the mutex is released by a task that does not own it. On PREEMPT_RT
a second Raw message written by the same task before the worker has
released the lock then blocks on that rtmutex for good, as shown for the
mailbox transport in the first patch of this series.

The lock cannot be dropped earlier: the reply has not been read from
the shared memory when .send_message() returns. In Raw mode it is read
by that same worker when completion is signalled by the return of the
SMC/HVC call, or by the a2p interrupt handler when that optional
interrupt is used.

Fix this by using a binary semaphore for shmem_lock, as done for the
mailbox transport. The atomic mode, which uses the inflight flag, is not
affected.

Found by code inspection; not tested on SMC hardware.

Fixes: 3c3d818a9317 ("firmware: arm_scmi: Add core raw transmission support")
Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---
 drivers/firmware/arm/scmi/transports/smc.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/arm/scmi/transports/smc.c b/drivers/firmware/arm/scmi/transports/smc.c
index d8cc87e77738..8b9680d28de0 100644
--- a/drivers/firmware/arm/scmi/transports/smc.c
+++ b/drivers/firmware/arm/scmi/transports/smc.c
@@ -11,13 +11,13 @@
 #include <linux/device.h>
 #include <linux/err.h>
 #include <linux/interrupt.h>
-#include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/of_irq.h>
 #include <linux/limits.h>
 #include <linux/platform_device.h>
 #include <linux/processor.h>
+#include <linux/semaphore.h>
 #include <linux/slab.h>
 
 #include "../common.h"
@@ -47,7 +47,10 @@
  * @shmem: Transmit/Receive shared memory area
  * @io_ops: Transport specific I/O operations
  * @shmem_lock: Lock to protect access to Tx/Rx shared memory area.
- *		Used when NOT operating in atomic mode.
+ *		Used when NOT operating in atomic mode. A semaphore rather
+ *		than a mutex: it is taken in .send_message() and released in
+ *		.mark_txdone(), which SCMI Raw mode calls from its deferred
+ *		worker, not from the task that sent the message.
  * @inflight: Atomic flag to protect access to Tx/Rx shared memory area.
  *	      Used when operating in atomic mode.
  * @func_id: smc/hvc call function id
@@ -63,7 +66,7 @@ struct scmi_smc {
 	struct scmi_shared_mem __iomem *shmem;
 	struct scmi_shmem_io_ops *io_ops;
 	/* Protect access to shmem area */
-	struct mutex shmem_lock;
+	struct semaphore shmem_lock;
 #define INFLIGHT_NONE	MSG_TOKEN_MAX
 	atomic_t inflight;
 	unsigned long func_id;
@@ -105,7 +108,7 @@ static inline void smc_channel_lock_init(struct scmi_smc *scmi_info)
 	if (IS_ENABLED(CONFIG_ARM_SCMI_TRANSPORT_SMC_ATOMIC_ENABLE))
 		atomic_set(&scmi_info->inflight, INFLIGHT_NONE);
 	else
-		mutex_init(&scmi_info->shmem_lock);
+		sema_init(&scmi_info->shmem_lock, 1);
 }
 
 static bool smc_xfer_inflight(struct scmi_xfer *xfer, atomic_t *inflight)
@@ -124,7 +127,7 @@ smc_channel_lock_acquire(struct scmi_smc *scmi_info,
 	if (IS_ENABLED(CONFIG_ARM_SCMI_TRANSPORT_SMC_ATOMIC_ENABLE))
 		spin_until_cond(smc_xfer_inflight(xfer, &scmi_info->inflight));
 	else
-		mutex_lock(&scmi_info->shmem_lock);
+		down(&scmi_info->shmem_lock);
 }
 
 static inline void smc_channel_lock_release(struct scmi_smc *scmi_info)
@@ -132,7 +135,7 @@ static inline void smc_channel_lock_release(struct scmi_smc *scmi_info)
 	if (IS_ENABLED(CONFIG_ARM_SCMI_TRANSPORT_SMC_ATOMIC_ENABLE))
 		atomic_set(&scmi_info->inflight, INFLIGHT_NONE);
 	else
-		mutex_unlock(&scmi_info->shmem_lock);
+		up(&scmi_info->shmem_lock);
 }
 
 static int smc_chan_setup(struct scmi_chan_info *cinfo, struct device *dev,
-- 
2.43.0

